local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
}

local JOB_NAME = "灭门任务"
local NPC_ID = "li mochou"
local SOUTH_LAKE = 1271
local COOLDOWN = 62          -- 服务端放弃后 job_fail 为 30+random(30) 秒，取上限 60 + 2 秒余量
local RETRY_COOLDOWN = 60    -- NPC 不在、无任务、广播误触发等通用重试（同保护任务）
local LOW_EXP_COOLDOWN = 1800
local MAX_DEPTH = 50
local MAX_KILL_LOOP = 300   -- 搜索轮次硬上限（防死循环），正常由候选房间耗尽或家属搜索时限结束
local MAX_RETRY = 3
local MAX_SEARCH_RETRY = 3 -- ask/kill 时目标已移走，重新遍历的次数上限
local MAX_DRIVE = 3        -- 禁止战斗时 ask 目标移动一步后重试击杀的次数上限
local MAX_TARGET_FAIL = 2  -- 同一 NPC 连续失败次数上限，避免 69 秒内反复死磕打不了的目标
local MAX_PROGRESS_LINES = 10 -- 放弃前校准最多消费的进度广播条数，避免他人进度挤占后提前退出
local FAMILY_SEARCH_TIMEOUT = 69 -- 仇家死亡后家属搜索时限（秒），覆盖服务端 call_out("dest",50+random(20)) 的 50~69 秒存活上限
local TARGET_RADIUS = 4        -- 任务地点半径 4 步内搜索仇家
-- 服务端 target-gm1.c:107-114 在仇家死亡时于玩家所在房间一次性生成 revenge_num-1 名家属，
-- 各自 random_move() 一次（target-gm2.c:100-132，steps<random(4) 递归，初始散布 <=3 步），
-- 之后 50~69 秒存活期内按 chat_chance=10+random(10) 每心跳随机走动，故按 5→7→10 步逐级扩搜
local FAMILY_RADII = { 5, 7, 10 }
-- 服务端 target-gm2.c:45-50 的 16 组固定称谓与英文 ID，避免把「XX的尸体(Corpse)」等当成家属
local FAMILY_TITLES = "妻子|小妾|儿子|女儿|管家|家丁|佣人|仆人|奴婢|婢女|外甥|儿媳|表哥|表妹|表姐|表弟"
local FAMILY_IDS = "[Qq]i zi|[Xx]iao qie|[Ee]r zi|[Nn]u er|[Gg]uan jia|[Jj]ia ding|[Yy]ong ren|[Pp]u ren|[Nn]u bi|[Bb]i nu|[Ww]ai sheng|[Qq]in qi|[Bb]iao ge|[Bb]iao mei|[Bb]iao jie|[Bb]iao di"
-- 服务端禁战回执：通用 no_fight 与麻将室等房间自定义 kill 拦截
local NO_FIGHT_PATTERN =
    "^这里不准战斗。$|"..
    "^这里不准战斗，也不准打坐。$|"..
    "^这里不能战斗。$|"..
    "^这里不能战斗，认出来也没用。$|"..
    "^这里不能打架。$|"..
    "^这里禁止战斗。$|"..
    "^你来这是来打麻将而不是打架。$"

config.jobs[JOB_NAME] = config.jobs[JOB_NAME] or {}
config.jobs[JOB_NAME].exclude = config.jobs[JOB_NAME].exclude or {}

if automation.timer["miemen_cd"] ~= nil then
    config.jobs[JOB_NAME].active = false
    local seconds = math.max(0.001, automation.timer["miemen_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["miemen_cd"], seconds)
    automation.timer["miemen_cd"] = nil
else
    config.jobs[JOB_NAME].active = true
end

if config.jobs[JOB_NAME].phase and config.jobs[JOB_NAME].phase >= phase["任务执行"] then
    config.jobs[JOB_NAME].phase = phase["任务获取"]
    config.jobs[JOB_NAME].search_rooms = nil
    config.jobs[JOB_NAME].recheck_rooms = nil
    config.jobs[JOB_NAME].search_level = nil
    config.jobs[JOB_NAME].killed = nil
    config.jobs[JOB_NAME].target_killed = nil
    config.jobs[JOB_NAME].target_name = nil
    config.jobs[JOB_NAME].region = nil
    config.jobs[JOB_NAME].room_name = nil
    config.jobs[JOB_NAME].dest_name = nil
    config.jobs[JOB_NAME].family_centers = nil
    config.jobs[JOB_NAME].family_radius_index = nil
    config.jobs[JOB_NAME].search_retry = nil
    config.jobs[JOB_NAME].need = nil
    config.jobs[JOB_NAME].progress = nil
    config.jobs[JOB_NAME].searched = nil
    config.jobs[JOB_NAME].family_start = nil
    config.jobs[JOB_NAME].following = nil
    config.jobs[JOB_NAME].exclude = {}
    config.jobs[JOB_NAME].target_fails = nil
    config.jobs[JOB_NAME].target_name = nil
    config.jobs[JOB_NAME].need = nil
    config.jobs[JOB_NAME].killed = nil
    config.jobs[JOB_NAME].progress = nil
end

function miemen_cleanup()
    trigger.delete_group("miemen_fight")
    -- 仅在实际跟随过目标时解除跟随，避免 miemen_fail 与 miemen_job_return 连续发两次 follow none
    if config.jobs[JOB_NAME].following then
        run("follow none")
        config.jobs[JOB_NAME].following = nil
    end
    var.miemen_enemy_name = nil
    var.miemen_enemy_id = nil
    if var.job ~= nil then
        var.job.enemy_name = nil
    end
    config.jobs[JOB_NAME].search_rooms = nil
    config.jobs[JOB_NAME].recheck_rooms = nil
    config.jobs[JOB_NAME].search_level = nil
    config.jobs[JOB_NAME].family_centers = nil
    config.jobs[JOB_NAME].family_radius_index = nil
    config.jobs[JOB_NAME].family_start = nil
    config.jobs[JOB_NAME].search_retry = nil
    config.jobs[JOB_NAME].searched = nil
    config.jobs[JOB_NAME].target_killed = nil
    config.jobs[JOB_NAME].exclude = {}
    config.jobs[JOB_NAME].target_fails = nil
end

function enable_miemen_job()
    miemen_cleanup()
end

function disable_miemen_job()
    miemen_cleanup()
end

function miemen_go_npc()
    if env.current.id[1] == SOUTH_LAKE then
        return 0
    end
    return go(SOUTH_LAKE)
end

function miemen_fail(cooldown, result)
    config.jobs[JOB_NAME].phase = phase["任务获取"]
    config.jobs[JOB_NAME].cd_time = cooldown or COOLDOWN
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = result or "失败"
    end
    miemen_cleanup()
    config.jobs[JOB_NAME].target_name = nil
    config.jobs[JOB_NAME].region = nil
    config.jobs[JOB_NAME].room_name = nil
    config.jobs[JOB_NAME].dest_name = nil
    config.jobs[JOB_NAME].need = nil
    config.jobs[JOB_NAME].killed = nil
    config.jobs[JOB_NAME].target_killed = nil
    return 1
end

function miemen_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job ］")
    automation.idle = false
    if var.job ~= nil and var.job.name ~= JOB_NAME then
        show("灭门任务状态冲突：var.job = "..tostring(var.job.name), "red")
        config.jobs[JOB_NAME].active = false
        if timer.is_exist("miemen_job_wait") == false then
            timer.add("miemen_job_wait", 180, "miemen_job_active()", "miemen_job", {Enable=true})
        end
        return nil
    end
    var.job = var.job or { name = JOB_NAME }
    var.job.statistics = var.job.statistics or { name = JOB_NAME }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    config.jobs[JOB_NAME].cd_time = nil
    config.jobs[JOB_NAME].skip_statistics = nil
    if config.jobs[JOB_NAME].phase == nil then
        config.jobs[JOB_NAME].phase = phase["任务获取"]
    end
    if config.jobs[JOB_NAME].phase ~= phase["任务执行"] then
        local rc = miemen_job_p1()
        if rc ~= nil then
            return miemen_job_finish(rc)
        end
    end
    return miemen_job_finish(miemen_job_p2())
end

-- 执行期异常中断（-1）时先尝试放弃，避免服务端 gm/revenge 残留挂住下一次接单
function miemen_job_finish(rc)
    if rc == -1 and config.jobs[JOB_NAME].target_name ~= nil then
        local arc = miemen_job_abandon()
        if arc ~= -1 then
            rc = arc
        end
    end
    return miemen_job_return(rc)
end

function miemen_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_return ］参数：rc = "..tostring(rc))
    miemen_cleanup()
    if var.job == nil then
        return rc
    end
    if not config.jobs[JOB_NAME].skip_statistics then
        statistics_append(JOB_NAME)
        local last = set.last(automation.statistics)
        if automation.statistics.processing[JOB_NAME] == nil
            and last ~= nil
            and last.name == JOB_NAME
            and last.result == "成功"
            and last.exp < 10 then
            config.jobs[JOB_NAME].cd_time = LOW_EXP_COOLDOWN
        end
    end
    config.jobs[JOB_NAME].skip_statistics = nil
    if var.job.weapon_ori ~= nil then
        var.job.weapon_ori[1] = var.job.weapon[1]
        var.job.weapon_ori[2] = var.job.weapon[2]
    end
    var.job = nil
    local cd_time = config.jobs[JOB_NAME].cd_time
    if cd_time then
        config.jobs[JOB_NAME].active = false
        timer.delete("miemen_cd")
        timer.add("miemen_cd", cd_time, "config.jobs['灭门任务'].active = true", "miemen_job", {Enable=true, OneShot=true})
        config.jobs[JOB_NAME].cd_time = nil
    end
    return rc
end

function miemen_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_p1 ］")
    local rc = miemen_go_npc()
    if rc ~= 0 then
        return rc
    end
    return miemen_job_refresh(1)
end

function miemen_job_refresh(depth)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_refresh ］参数：depth = "..tostring(depth))
    if depth > MAX_DEPTH then
        return miemen_fail(COOLDOWN)
    end
    local l = wait_line("ask li mochou about job", 30, nil, nil,
                        "^你向李莫愁打听有关「job」的消息。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
                        "^李莫愁说道：这位\\S+非我古墓派弟子，岂敢劳烦。$|"..
                        "^李莫愁说道：这位\\S+是师妹一脉的高徒，何必来问我这些琐事。$|"..
                        "^李莫愁说道：你经验不够，还是先去打好武功根基吧。$|"..
                        "^李莫愁说道：你还在忙着干别的事呢！$|"..
                        "^李莫愁说道：现在没什么要紧的事去作，你去休息吧。$|"..
                        "^李莫愁说道：你刚回来，先下去休息一下吧。$")
    if l == false then
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(l[0], "忙着呢") then
        if string.match(l[0], "^你忙着呢") then
            run("halt")
        end
        wait(0.5)
        return miemen_job_refresh(depth + 1)
    elseif string.match(l[0], "忙着干别的事") then
        run("halt")
        wait(0.5)
        return miemen_job_refresh(depth + 1)
    elseif string.match(l[0], "这里没有") then
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(l[0], "非我古墓派弟子") or string.match(l[0], "师妹一脉的高徒")
        or string.match(l[0], "经验不够") then
        show("\n资格不符，无法接灭门任务，任务已禁用", "red")
        config.jobs[JOB_NAME].active = false
        config.jobs[JOB_NAME].skip_statistics = true
        return 1
    elseif string.match(l[0], "没什么要紧的事") or string.match(l[0], "先下去休息") then
        return miemen_fail(COOLDOWN)
    elseif l[0] ~= "你向李莫愁打听有关「job」的消息。" then
        return miemen_fail(RETRY_COOLDOWN)
    end

    local target_name = config.jobs[JOB_NAME].target_name
    local killed = config.jobs[JOB_NAME].killed
    local need = config.jobs[JOB_NAME].need
    local ready_to_deliver = need ~= nil and killed ~= nil and killed >= need
    -- 不以裸提示符结束等待，避免广播分批输出时被提前打断；
    -- 服务端静默超时统一走 miemen_fail(RETRY_COOLDOWN)，设置重试冷却而非异常返回 -1
    local first = wait_line(nil, 30, nil, nil,
                            "^李莫愁说道：当年为师受辱，(\\S+)也在当场。虽然已经过去多年，但这等耻辱一直铭记在心。$|"..
                            "^李莫愁说道：让你去料理(\\S+)一家(\\S+)口，怎么只杀掉(\\S+)人？$|"..
                            "^李莫愁说道：不是叫你替为师料理(\\S+)一家，你怎么还在这里？$|"..
                            "^李莫愁说道：干的不错！武林中已尽知(\\S+)满门被我赤练仙子门徒所杀！$|"..
                            "^李莫愁说道：.+你去休息吧。$")
    if first == false then
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(first[0], "当年为师受辱") then
        -- 服务端任务提示为房间广播，仅无已有目标或已杀满待确认/待派新任务时，
        -- 接受完整的「受辱→据说→速去」三句连续序列
        if target_name ~= nil and not (need ~= nil and killed ~= nil and killed >= need) then
            return miemen_fail(RETRY_COOLDOWN)
        end
        local target = string.match(first[0], "当年为师受辱，(%S+)也在当场")
        local second = wait_line(nil, 30, nil, nil,
                                 "^李莫愁说道：据说"..target.."正和他的家人一行(\\S+)人在(.*?)的(.+?)。$|"..
                                 "^李莫愁说道：.+你去休息吧。$")
        if second == false then
            return miemen_fail(RETRY_COOLDOWN)
        elseif string.match(second[0], "据说") and string.match(second[0], target) then
            local m = regex.match(second[0], "一行(\\S+)人在(.*?)的(.+?)。$")
            if type(m) ~= "table" or type(m[3]) ~= "string" or m[3] == "" then
                return miemen_fail(RETRY_COOLDOWN)
            end
            local third = wait_line(nil, 10, nil, nil,
                                    "^李莫愁说道：你速去替为师料理了这个仇家，一个不留！$")
            if not third then
                return miemen_fail(RETRY_COOLDOWN)
            end
            local region = type(m[2]) == "string" and m[2] or ""
            local room = m[3]
            -- 上一轮杀满家属后会直接回到任务获取，不经 miemen_job_return 的 cleanup；
            -- 接新任务前清掉上轮 searched / search_retry / exclude / recheck_rooms 等状态
            miemen_cleanup()
            config.jobs[JOB_NAME].target_name = target
            config.jobs[JOB_NAME].region = region
            config.jobs[JOB_NAME].room_name = room
            config.jobs[JOB_NAME].dest_name = region .. room
            config.jobs[JOB_NAME].need = chs2num(m[1])
            config.jobs[JOB_NAME].killed = 0
            config.jobs[JOB_NAME].target_killed = false
            config.jobs[JOB_NAME].progress = 0
            config.jobs[JOB_NAME].search_rooms = nil
            config.jobs[JOB_NAME].phase = phase["任务执行"]
            return miemen_job_p2()
        end
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(first[0], "让你去料理") then
        -- 仅针对自己已记录的仇家接受进度回显，忽略其他玩家的广播
        local target, want, got = string.match(first[0], "让你去料理(%S+)一家(%S+)口，怎么只杀掉(%S+)人")
        if target_name == nil or target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        config.jobs[JOB_NAME].need = chs2num(want)
        config.jobs[JOB_NAME].killed = chs2num(got)
        -- 服务端仅 killed_num>0 才发此回显，即仇敌本人已击杀；不再追搜家属，直接放弃结算
        config.jobs[JOB_NAME].target_killed = config.jobs[JOB_NAME].killed > 0
        config.jobs[JOB_NAME].progress = config.jobs[JOB_NAME].killed
        config.jobs[JOB_NAME].search_rooms = nil
        return miemen_job_abandon()
    elseif string.match(first[0], "不是叫你替为师料理") then
        local target = string.match(first[0], "不是叫你替为师料理(%S+)一家")
        if target_name ~= nil and target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        miemen_cleanup()
        config.jobs[JOB_NAME].target_name = target
        config.jobs[JOB_NAME].need = config.jobs[JOB_NAME].need or 3
        config.jobs[JOB_NAME].killed = 0
        config.jobs[JOB_NAME].target_killed = false
        config.jobs[JOB_NAME].progress = 0
        config.jobs[JOB_NAME].search_rooms = nil
        config.jobs[JOB_NAME].phase = phase["任务执行"]
        return miemen_job_p2()
    elseif string.match(first[0], "干的不错") then
        -- 仅自己已杀满同一仇家时认可交付成功，忽略其他玩家的交付广播
        local target = string.match(first[0], "干的不错！武林中已尽知(%S+)满门被我赤练仙子门徒所杀")
        if not ready_to_deliver or target_name == nil or target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        return miemen_job_success()
    end
    return miemen_fail(RETRY_COOLDOWN)
end

function miemen_job_success()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_success ］")
    wait_line(nil, 5, nil, nil, "^李莫愁说道：你下去休息一下吧！$")
    if recover(config.job_nl) < 0 then
        return -1
    end
    if run_score() < 0 then
        return -1
    end
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = "成功"
    end
    config.jobs[JOB_NAME].target_name = nil
    config.jobs[JOB_NAME].region = nil
    config.jobs[JOB_NAME].room_name = nil
    config.jobs[JOB_NAME].dest_name = nil
    config.jobs[JOB_NAME].need = nil
    config.jobs[JOB_NAME].killed = nil
    config.jobs[JOB_NAME].target_killed = nil
    config.jobs[JOB_NAME].progress = nil
    config.jobs[JOB_NAME].cd_time = nil
    config.jobs[JOB_NAME].phase = phase["任务获取"]
    miemen_cleanup()
    return 0
end

-- 参照斧头帮任务：遍历前禁用门派接引、大圣过河与丐帮密道，避免路径规划走传送捷径
function miemen_map_adjust()
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
end

function miemen_room_candidates()
    local rooms = {}
    local dest_name = config.jobs[JOB_NAME].dest_name
    if type(dest_name) == "string" and dest_name ~= "" then
        for _,id in ipairs(parse(dest_name)) do
            set.append(rooms, id)
        end
    end
    return rooms
end

function miemen_search_rooms()
    local rooms = {}
    for _,id in ipairs(miemen_room_candidates()) do
        rooms = set.union(rooms, get_room_id_by_range(TARGET_RADIUS, id))
    end
    return get_room_id_by_tag("nojob", rooms, "exclude")
end

-- 杀满人数后回到任务获取：清掉搜索/复查/冷却状态，但保留 target_name / need / killed
-- 以便认可服务端随后发来的「干的不错」交付广播；若服务端直接派新任务则在 refresh 中重置
function miemen_job_ready()
    miemen_cleanup()
    config.jobs[JOB_NAME].phase = phase["任务获取"]
    return miemen_job_p1()
end

function miemen_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_p2 ］")
    if config.jobs[JOB_NAME].target_name == nil then
        return miemen_job_ready()
    end
    miemen_map_adjust()
    if #miemen_room_candidates() == 0 then
        local dest_name = config.jobs[JOB_NAME].dest_name
        show("\n灭门任务地点解析失败"..(dest_name and "："..dest_name or "").."，放弃任务", "red")
        return miemen_job_abandon()
    end
    if config.jobs[JOB_NAME].search_rooms == nil then
        config.jobs[JOB_NAME].recheck_rooms = {}
    end
    config.jobs[JOB_NAME].search_rooms = config.jobs[JOB_NAME].search_rooms or miemen_search_rooms()
    config.jobs[JOB_NAME].recheck_rooms = config.jobs[JOB_NAME].recheck_rooms or {}
    return miemen_kill_loop(1)
end

-- 按目标地点重新规划候选房间：仇家按任务地点 4 步，家属按仇家死亡房间当前半径；
-- 同时保留现有候选与抓空待复查房间，供 missed 重试全量复查而非只扫 search() 剩余房间
function miemen_replan_rooms(is_family)
    miemen_map_adjust()
    local rooms = is_family
        and miemen_family_rooms(config.jobs[JOB_NAME].family_radius_index or 1)
        or miemen_search_rooms()
    rooms = set.union(rooms, config.jobs[JOB_NAME].search_rooms or {})
    return set.union(rooms, config.jobs[JOB_NAME].recheck_rooms or {})
end

-- 以仇家死亡房间为中心重建当前半径内的完整家属候选房间（nojob 过滤）
function miemen_family_rooms(radius_index)
    miemen_map_adjust()
    local rooms = {}
    local radius = FAMILY_RADII[radius_index or 1]
    for _,center in ipairs(config.jobs[JOB_NAME].family_centers or {}) do
        local around = get_room_id_by_tag("nojob", get_room_id_by_range(radius, center), "exclude")
        rooms = set.union(rooms, around)
    end
    return rooms
end

-- 仅灭门搜索期间启用：地图事件与途经房间会被 search_locate 写进 var.search.past，
-- 导致这些房间被 search_room 从待搜 area 永久排除。每个房间头行（order 91，晚于
-- search_locate 的 90）把 past 校准为本次 search 真正作为目标搜索过的房间，
-- 途经房间留在 area 中以便地图事件结束后回到被打断前正在搜索的房间复查
function miemen_search_past_guard()
    if var.search == nil or var.search.dest == nil then
        return
    end
    local visited = var.search.visited or {}
    if set.has(visited, var.search.dest) == false then
        set.append(visited, var.search.dest)
    end
    var.search.visited = visited
    local past = {}
    for i, v in ipairs(visited) do
        past[i] = v
    end
    var.search.past = past
end

function miemen_search(pattern, rooms)
    miemen_map_adjust()
    trigger.add("miemen_search_past_guard", "miemen_search_past_guard()", "miemen_search",
                {Enable=true}, 91, "^\\S+\\s+- ")
    local rc, result, remain = search(pattern, rooms)
    trigger.delete_group("miemen_search")
    return rc, result, remain
end

function miemen_kill_loop(depth)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_kill_loop ］参数：depth = "..tostring(depth))
    if depth > MAX_KILL_LOOP then
        return miemen_job_abandon()
    end
    local target_name = config.jobs[JOB_NAME].target_name
    local need = config.jobs[JOB_NAME].need or 3
    local killed = config.jobs[JOB_NAME].killed or 0
    if killed >= need then
        return miemen_job_ready()
    end
    local is_family = killed > 0
    -- time.epoch() 返回毫秒，时限需换算为毫秒比较
    if is_family and config.jobs[JOB_NAME].family_start ~= nil
        and (time.epoch() - config.jobs[JOB_NAME].family_start) >= FAMILY_SEARCH_TIMEOUT * 1000 then
        return miemen_job_abandon()
    end
    -- searched 仅作本轮去重：候选房间耗尽但未到 69 秒时限时逐级扩半径；
    -- 10 步全部搜完后不再重建复查，直接放弃结算
    local searched = config.jobs[JOB_NAME].searched or {}
    local rooms = set.compl(config.jobs[JOB_NAME].search_rooms or {}, searched)
    -- 抓空待复查房间优先：search_room 从列表尾部 pop，故将复查房间排到末尾；
    -- 只注入本轮尚未搜过的复查房间，避免复查无果时被反复重搜
    local recheck = set.compl(config.jobs[JOB_NAME].recheck_rooms or {}, searched)
    rooms = set.union(set.compl(rooms, recheck), recheck)
    if #rooms == 0 then
        if not is_family or config.jobs[JOB_NAME].family_centers == nil then
            return miemen_job_abandon()
        end
        local radius_index = config.jobs[JOB_NAME].family_radius_index or 1
        if radius_index >= #FAMILY_RADII then
            return miemen_job_abandon()
        end
        config.jobs[JOB_NAME].family_radius_index = radius_index + 1
        config.jobs[JOB_NAME].searched = {}
        config.jobs[JOB_NAME].search_rooms = miemen_replan_rooms(true)
        return miemen_kill_loop(depth + 1)
    end
    local pattern = is_family
                    and ("^\\s+("..target_name.."的(?:"..FAMILY_TITLES.."))\\(("..FAMILY_IDS..")\\)$")
                    or  ("^\\s+(?:「.+?」)?("..target_name..")\\((\\w+(?: \\w+)?)\\)$")
    local rc, result, remain = miemen_search(pattern, rooms)
    -- 命中房间不从待搜列表剔除：仍保留在 search_rooms，供抓空复查与重试
    local hit_rooms = {}
    for room, _ in pairs(result or {}) do
        set.append(hit_rooms, room)
    end
    config.jobs[JOB_NAME].search_rooms = set.union(config.jobs[JOB_NAME].search_rooms or {}, hit_rooms)
    config.jobs[JOB_NAME].searched = set.union(searched, set.compl(rooms, remain or {}))
    -- 本轮已实际搜过的复查房间及时移出复查队列：后续 searched 清空（重试/扩半径）时
    -- 不会把已复查无果的房间再次排到队首；若本轮抓空，miemen_requeue_room 会重新加回
    config.jobs[JOB_NAME].recheck_rooms =
        set.compl(config.jobs[JOB_NAME].recheck_rooms or {}, config.jobs[JOB_NAME].searched or {})
    local missed = false
    local exclude = config.jobs[JOB_NAME].exclude or {}
    local fails = config.jobs[JOB_NAME].target_fails or {}
    if rc == -1 then
        return -1
    elseif rc == 0 and type(result) == "table" then
        for room, npcs in pairs(result) do
            for _,npc in ipairs(npcs) do
                local enemy = { room = room, name = npc[1], id = string.lower(npc[2]) }
                -- 房间对象缓存未刷新时已死 NPC 仍会命中，跳过已击杀 ID 避免重复 follow/kill
                if not set.has(exclude, enemy.id) then
                    local was_family = is_family
                    local krc = miemen_kill_npc(enemy, is_family, 1)
                    if krc == -1 then
                        return -1
                    elseif krc == 0 then
                        config.jobs[JOB_NAME].search_retry = 0
                        killed = killed + 1
                        config.jobs[JOB_NAME].killed = killed
                        config.jobs[JOB_NAME].progress = killed
                        set.append(exclude, enemy.id)
                        config.jobs[JOB_NAME].exclude = exclude
                        fails[enemy.id] = nil
                        config.jobs[JOB_NAME].target_fails = fails
                        -- 家属只在仇家死亡时于玩家所在房间生成，中心固定为仇家被击杀的房间
                        if not was_family then
                            is_family = true
                            config.jobs[JOB_NAME].target_killed = true
                            config.jobs[JOB_NAME].family_centers = { room }
                            config.jobs[JOB_NAME].family_radius_index = 1
                            config.jobs[JOB_NAME].family_start = time.epoch()
                            local around = miemen_family_rooms(config.jobs[JOB_NAME].family_radius_index)
                            -- 家属可能移动回找仇家时走过的房间，5 步环全量并入并清空本轮去重标记
                            config.jobs[JOB_NAME].search_rooms = set.union(config.jobs[JOB_NAME].search_rooms or {}, around)
                            config.jobs[JOB_NAME].searched = {}
                        end
                        -- 同房间可能有多个家属，且家属会移动回已搜房间：击杀后放回待搜队列
                        config.jobs[JOB_NAME].search_rooms = set.union(config.jobs[JOB_NAME].search_rooms or {}, { room })
                        set.delete(config.jobs[JOB_NAME].searched, room)
                        set.delete(config.jobs[JOB_NAME].recheck_rooms, room)
                        if killed >= need then
                            return miemen_job_ready()
                        end
                    else
                        missed = true
                        fails[enemy.id] = (fails[enemy.id] or 0) + 1
                        config.jobs[JOB_NAME].target_fails = fails
                        if fails[enemy.id] >= MAX_TARGET_FAIL then
                            set.append(exclude, enemy.id)
                            config.jobs[JOB_NAME].exclude = exclude
                        end
                    end
                end
            end
        end
    end
    if killed >= need then
        return miemen_job_ready()
    end
    local radius_index = config.jobs[JOB_NAME].family_radius_index or 1
    if missed and (config.jobs[JOB_NAME].search_retry or 0) < MAX_SEARCH_RETRY
        and (not is_family or radius_index < #FAMILY_RADII
             or #(config.jobs[JOB_NAME].search_rooms or {}) > 0
             or #(config.jobs[JOB_NAME].recheck_rooms or {}) > 0) then
        config.jobs[JOB_NAME].search_retry = (config.jobs[JOB_NAME].search_retry or 0) + 1
        config.jobs[JOB_NAME].searched = {}
        -- 按目标地点重新规划候选房间，而不是只扫 search() 返回的剩余房间
        config.jobs[JOB_NAME].search_rooms = miemen_replan_rooms(is_family)
        return miemen_kill_loop(depth + 1)
    end
    if is_family and radius_index < #FAMILY_RADII
        and config.jobs[JOB_NAME].family_centers ~= nil then
        config.jobs[JOB_NAME].family_radius_index = radius_index + 1
        config.jobs[JOB_NAME].searched = {}
        config.jobs[JOB_NAME].search_rooms = set.union(
            config.jobs[JOB_NAME].search_rooms or {},
            miemen_family_rooms(config.jobs[JOB_NAME].family_radius_index))
        return miemen_kill_loop(depth + 1)
    end
    return miemen_kill_loop(depth + 1)
end

-- 抓空（这里没有 / 这里没有这个人）后把来源房间放回待搜列表并加入复查队列，
-- 解除本轮去重标记，使重试能优先回到原命中房间复查
function miemen_requeue_room(room)
    if room == nil then
        return
    end
    config.jobs[JOB_NAME].search_rooms = set.union(config.jobs[JOB_NAME].search_rooms or {}, { room })
    set.delete(config.jobs[JOB_NAME].searched, room)
    config.jobs[JOB_NAME].recheck_rooms = set.union(config.jobs[JOB_NAME].recheck_rooms or {}, { room })
end

function miemen_kill_npc(npc, is_family, depth, drive_count)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_kill_npc ］参数：npc = "..table.tostring(npc)..", is_family = "..tostring(is_family))
    if depth > MAX_DEPTH then
        return 1
    end
    drive_count = drive_count or 0
    if env.current.id[1] ~= npc.room then
        if go(npc.room) ~= 0 then
            return 1
        end
    end
    run("follow "..npc.id)
    config.jobs[JOB_NAME].following = true
    if prepare_skills() < 0 then
        return -1
    end
    if wield(config.fight[JOB_NAME].weapon or config.fight["通用"].weapon) < 0 then
        return -1
    end
    if not is_family then
        local l = wait_line("ask "..npc.id.." about 寻仇", 30, nil, nil,
                            "^你向\\S+打听有关「寻仇」的消息。$|"..
                            "^这里没有 .+ 这个人。$|"..
                            "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
                            "^\\S+说道：我和你无怨无仇，.+$")
        if l == false then
            return -1
        elseif string.match(l[0], "这里没有") then
            miemen_requeue_room(npc.room)
            return 1
        elseif string.match(l[0], "无怨无仇") then
            return 1
        elseif string.match(l[0], "忙着呢") then
            local rc = wait_no_busy("halt")
            if rc < 0 then
                return -1
            elseif rc == 1 then
                return 1
            end
            return miemen_kill_npc(npc, is_family, depth + 1)
        end
    end
    trigger.delete_group("miemen_fight")
    trigger.add("miemen_enemy_faint", "miemen_enemy_faint()", "miemen_fight", {Enable=true}, 99,
                "^"..npc.name.."脚下一个不稳，跌在地上昏了过去。$")
    trigger.add("miemen_enemy_die", "miemen_enemy_die()", "miemen_fight", {Enable=true}, 99,
                "^"..npc.name.."倒在地上，挣扎了几下就死了。$")
    local l = wait_line("halt;kill "..npc.id, 30, nil, nil,
                        "^你对著\\S+喝道：「\\S+」$|"..
                        "^这里没有这个人。$|"..
                        "^你现在正忙着呢。$|"..
                        NO_FIGHT_PATTERN)
    if l == false then
        trigger.delete_group("miemen_fight")
        return -1
    elseif string.match(l[0], "你现在正忙着呢") then
        local rc = wait_no_busy("halt")
        trigger.delete_group("miemen_fight")
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1
        end
        return miemen_kill_npc(npc, is_family, depth + 1)
    elseif string.match(l[0], "这里没有这个人") then
        trigger.delete_group("miemen_fight")
        miemen_requeue_room(npc.room)
        return 1
    elseif string.match(l[0], "战斗") or string.match(l[0], "打架") then
        trigger.delete_group("miemen_fight")
        if drive_count >= MAX_DRIVE then
            return 1
        end
        local rc = miemen_drive_npc(npc, depth + 1)
        if rc ~= 0 then
            return rc
        end
        return miemen_kill_npc(npc, is_family, depth + 1, drive_count + 1)
    end
    var.miemen_enemy_name = npc.name
    var.miemen_enemy_id = npc.id
    -- 与公共 fight() 约定一致：限制其等待本目标死亡/离开，避免无关 NPC 消息误判
    if var.job ~= nil then
        var.job.enemy_name = npc.name
    end
    for _ = 1, MAX_RETRY do
        local rc = fight()
        if rc == 0 then
            trigger.delete_group("miemen_fight")
            return miemen_post_kill()
        elseif rc == 2 then
            rc = miemen_one_step()
            if rc ~= nil then
                trigger.delete_group("miemen_fight")
                return rc
            end
        elseif rc == 1 then
            trigger.delete_group("miemen_fight")
            return 1
        end
    end
    trigger.delete_group("miemen_fight")
    return 1
end

function miemen_drive_npc(npc, depth)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_drive_npc ］参数：npc = "..table.tostring(npc))
    if depth > MAX_DEPTH then
        return 1
    end
    local l = wait_line("ask "..npc.id.." about 李莫愁", 30, nil, nil,
                        "^你向\\S+打听有关「李莫愁」的消息。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    elseif string.match(l[0], "这里没有") then
        return 1
    elseif string.match(l[0], "忙着呢") then
        local rc = wait_no_busy("halt")
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1
        end
        return miemen_drive_npc(npc, depth + 1)
    end
    l = wait_line(nil, 10, nil, nil,
                  "^.+说道：早年前我曾亲眼见那女魔头受辱，.+$|"..
                  "^.+说道：杀人啦！救命啊！$|"..
                  "^.+说道：李莫愁外号.+$|"..
                  "^.+往\\S+(?:离开|走了出去)。$|"..
                  "^牌局进行中你跑来跑去会影响他人，等这局完了在走吧。$")
    if l == false then
        -- NPC 未移动（回显超时或出口受限），按驱动失败处理，不中断整个任务
        return 1
    elseif string.match(l[0], "李莫愁外号") or string.match(l[0], "牌局进行中") then
        return 1
    end
    wait(0.5)
    run("follow "..npc.id)
    config.jobs[JOB_NAME].following = true
    return 0
end

-- one_step 成功只代表脱身移步，绝不能当击杀成功返回 0：
-- 统一返回 1（外层按 missed 重试），仅恢复异常时返回 -1
function miemen_one_step()
    local rc = one_step()
    if rc ~= 0 then
        return -1
    end
    if recover(config.job_nl) < 0 then
        return -1
    end
    return 1
end

function miemen_post_kill()
    if wait_no_busy() < 0 then
        return -1
    end
    local rc = yun_jiexue()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        rc = ask_ping()
        if rc < 0 then
            return -1
        end
    end
    rc = yun_bidu()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        rc = ask_ping()
        if rc < 0 then
            return -1
        end
    end
    rc = yun_forceheal()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        rc = ask_ping()
        if rc < 0 then
            return -1
        end
    end
    return 0
end

function miemen_enemy_faint()
    if var.fight ~= nil then
        jia_min()
        var.fight.stop = 3
    end
end

function miemen_enemy_die()
    if var.fight ~= nil then
        jia_min()
        var.fight.stop = 0
    end
end

function miemen_sync_progress()
    local target_name = config.jobs[JOB_NAME].target_name
    if target_name == nil then
        return
    end
    local progress_pattern =
        "^李莫愁说道：让你去料理(\\S+)一家(\\S+)口，怎么只杀掉(\\S+)人？$|"..
        "^李莫愁说道：不是叫你替为师料理(\\S+)一家，你怎么还在这里？$|"..
        "^李莫愁说道：干的不错！武林中已尽知(\\S+)满门被我赤练仙子门徒所杀！$|"..
        "^李莫愁说道：.+你去休息吧。$"
    -- 先只等命令回显，再单独等明确进度回显；裸提示符不能当进度，
    -- 否则 go() 结束时的提示符会让校准提前返回，导致 ask job 与 ask 放弃并发
    local echo = wait_line("ask li mochou about job", 15, nil, nil,
                           "^你向李莫愁打听有关「job」的消息。$")
    if echo == false then
        return
    end
    -- 服务端进度提示为房间广播且不带玩家名，逐条消费并忽略他人进度，
    -- 直到收到自己仇家的进度或超时/达到条数上限
    for _ = 1, MAX_PROGRESS_LINES do
        local l = wait_line(nil, 10, nil, nil, progress_pattern)
        if l == false or l == nil then
            return
        end
        local target, want, got = string.match(l[0], "让你去料理(%S+)一家(%S+)口，怎么只杀掉(%S+)人")
        if target == target_name and want ~= nil and got ~= nil then
            config.jobs[JOB_NAME].need = chs2num(want)
            config.jobs[JOB_NAME].killed = chs2num(got)
            -- 服务端仅 killed_num>0 才发此回显，即仇敌本人已击杀
            config.jobs[JOB_NAME].target_killed = config.jobs[JOB_NAME].killed > 0
            config.jobs[JOB_NAME].progress = config.jobs[JOB_NAME].killed
            return
        elseif string.match(l[0], "干的不错！") then
            local t = string.match(l[0], "干的不错！武林中已尽知(%S+)满门被我赤练仙子门徒所杀")
            if t == target_name then
                config.jobs[JOB_NAME].killed = config.jobs[JOB_NAME].need or config.jobs[JOB_NAME].killed
                config.jobs[JOB_NAME].target_killed = true
                return
            end
        elseif string.match(l[0], "不是叫你替为师料理") then
            local t = string.match(l[0], "不是叫你替为师料理(%S+)一家")
            if t == target_name then
                config.jobs[JOB_NAME].killed = 0
                config.jobs[JOB_NAME].target_killed = false
                config.jobs[JOB_NAME].progress = 0
                return
            end
        end
    end
end

function miemen_job_abandon()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_abandon ］")
    local rc = miemen_go_npc()
    if rc ~= 0 then
        return rc
    end
    -- 放弃前用服务端 killed_num 校准进度；若实际已杀满，直接走完整交付拿全额奖励
    miemen_sync_progress()
    local need = config.jobs[JOB_NAME].need
    local killed = config.jobs[JOB_NAME].killed or 0
    if need ~= nil and killed >= need then
        return miemen_job_success()
    end
    local target_name = config.jobs[JOB_NAME].target_name
    local exp0 = var.job ~= nil and var.job.statistics ~= nil and var.job.statistics.exp or state.exp
    local l = wait_line("ask li mochou about 放弃", 30, nil, nil,
                        "^你向李莫愁打听有关「放弃」的消息。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
    local abandoned = false
    if l == false then
        return -1
    elseif string.match(l[0], "放弃」的消息") then
        local r = wait_line(nil, 15, nil, nil,
                            "^李莫愁皱了皱眉，似乎想说什么。$|"..
                            "^李莫愁说道：连.+这种货色都解决不了，还嫌丢脸丢的不够么！赶快滚开！$|"..
                            "^李莫愁说道：我又没吩咐你去做事，这话从何说起？$")
        -- 服务端 ask_abandon 先 command("hmm") 再报结果，显式消化前置回执避免白等超时
        if r ~= false and r ~= nil and string.match(r[0], "皱了皱眉") then
            r = wait_line(nil, 15, nil, nil,
                          "^李莫愁说道：连.+这种货色都解决不了，还嫌丢脸丢的不够么！赶快滚开！$|"..
                          "^李莫愁说道：我又没吩咐你去做事，这话从何说起？$")
        end
        abandoned = r ~= false and r ~= nil and target_name ~= nil
                    and string.match(r[0], "连"..target_name.."这种货色") ~= nil
    end
    -- 判定口径：只要击杀仇敌本人，且成功交付或成功放弃，均算成功（与家属击杀数量无关）；
    -- 只有没击杀仇敌或没找到仇敌才算失败。服务端家属仅在仇家死亡时生成，故 killed_num>0 即仇敌已杀
    run_score()
    local exp_gain = state.exp - exp0
    local target_killed = config.jobs[JOB_NAME].target_killed == true
    if target_killed and (abandoned or exp_gain > 0) then
        show("\n灭门任务成功：已击杀仇敌"..(target_name or "")
             .."，击杀 "..killed.."/"..tostring(need or killed).." 人，冷却 "
             ..COOLDOWN.." 秒", "chartreuse")
        return miemen_fail(COOLDOWN, "成功")
    end
    local cd = abandoned and COOLDOWN or RETRY_COOLDOWN
    show("\n灭门任务失败：未击杀仇敌"..(target_name and "（"..target_name.."）" or "")
         .."，放弃并冷却 "..cd.." 秒", "yellow")
    return miemen_fail(cd)
end

function miemen_job_active()
    if var.job ~= nil and var.job.name ~= JOB_NAME then
        if timer.is_exist("miemen_job_wait") == false then
            timer.add("miemen_job_wait", 180, "miemen_job_active()", "miemen_job", {Enable=true})
        end
        return
    end
    timer.delete("miemen_job_wait")
    config.jobs[JOB_NAME].active = true
end

config.jobs[JOB_NAME].func  = miemen_job
config.jobs[JOB_NAME].efunc = enable_miemen_job
config.jobs[JOB_NAME].dfunc = disable_miemen_job
show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
