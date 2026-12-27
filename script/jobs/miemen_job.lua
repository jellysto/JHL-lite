local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
}

local JOB_NAME = "灭门任务"
local SOUTH_LAKE = 1271
local COOLDOWN = 62          -- 服务端放弃后 job_fail 为 30+random(30) 秒，取上限 60 + 2 秒余量
local RETRY_COOLDOWN = 60    -- NPC 不在、无任务、广播误触发等通用重试（同保护任务）
local NPC_ABSENT_COOLDOWN = 180 -- ask job 时李莫愁不在/昏迷较长冷却且不计失败；放弃阶段按任务失败计并在下次接取时清理服务端残留任务
local LOW_EXP_COOLDOWN = 1800
local MAX_DEPTH = 50
local MAX_KILL_LOOP = 300   -- 搜索轮次硬上限（防死循环），正常由候选房间耗尽或家属搜索时限结束
local MAX_RETRY = 3
local MAX_SEARCH_RETRY = 3 -- ask/kill 时目标已移走，重新遍历的次数上限
local MAX_DRIVE = 3        -- 禁止战斗时 ask 目标移动一步后重试击杀的次数上限
local MAX_TARGET_FAIL = 2  -- 同一家属连续失败次数上限，避免 69 秒内反复死磕打不了的目标
local MAX_ENEMY_FAIL = 4   -- 仇敌本人连续抓空上限：容忍临时离开后复查重试，仍保留有界收敛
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

function miemen_cleanup(keep_progress)
    local job = config.jobs[JOB_NAME]
    trigger.delete_group("miemen_fight")
    if job.following then
        run("follow none")
        job.following = nil
    end
    if var.job ~= nil then
        var.job.enemy_name = nil
    end
    job.settled = nil
    if keep_progress then
        return
    end
    job.search_rooms = nil
    job.recheck_rooms = nil
    job.family_centers = nil
    job.family_radius_index = nil
    job.family_start = nil
    job.search_retry = nil
    job.searched = nil
    job.target_killed = nil
    job.exclude = {}
    job.target_fails = nil
end

function miemen_reset()
    local job = config.jobs[JOB_NAME]
    miemen_cleanup()
    job.target_name = nil
    job.dest_name = nil
    job.need = nil
    job.killed = nil
    job.target_killed = nil
end

if config.jobs[JOB_NAME].phase and config.jobs[JOB_NAME].phase >= phase["任务执行"] then
    miemen_reset()
    config.jobs[JOB_NAME].phase = phase["任务获取"]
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
    local job = config.jobs[JOB_NAME]
    job.phase = phase["任务获取"]
    job.cd_time = cooldown or COOLDOWN
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = result or "失败"
    end
    miemen_reset()
    return 1
end

function miemen_job()
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job ］")
    automation.idle = false
    if var.job ~= nil and var.job.name ~= JOB_NAME then
        show("灭门任务状态冲突：var.job = "..tostring(var.job.name), "red")
        job.active = false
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
    job.cd_time = nil
    job.skip_statistics = nil
    if job.phase == nil then
        job.phase = phase["任务获取"]
    end
    if job.phase ~= phase["任务执行"] then
        local rc = miemen_job_p1()
        if rc ~= nil then
            return miemen_job_finish(rc)
        end
    end
    return miemen_job_finish(miemen_job_p2())
end

function miemen_job_finish(rc)
    local job = config.jobs[JOB_NAME]
    if rc == -1 and job.target_name ~= nil
        and job.settled ~= true then
        local arc = miemen_job_abandon()
        if arc ~= -1 then
            rc = arc
        end
    end
    return miemen_job_return(rc)
end

function miemen_job_return(rc)
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_return ］参数：rc = "..tostring(rc))
    local keep_progress = rc == -1
        and job.phase == phase["任务执行"]
        and job.target_name ~= nil
    miemen_cleanup(keep_progress)
    if var.job == nil then
        return rc
    end
    if not job.skip_statistics then
        statistics_append(JOB_NAME)
        local last = set.last(automation.statistics)
        if automation.statistics.processing[JOB_NAME] == nil
            and last ~= nil
            and last.name == JOB_NAME
            and last.result == "成功"
            and last.exp < 10 then
            job.cd_time = LOW_EXP_COOLDOWN
        end
    end
    job.skip_statistics = nil
    if var.job.weapon_ori ~= nil then
        var.job.weapon_ori[1] = var.job.weapon[1]
        var.job.weapon_ori[2] = var.job.weapon[2]
    end
    var.job = nil
    local cd_time = job.cd_time
    if cd_time then
        job.active = false
        timer.delete("miemen_cd")
        timer.add("miemen_cd", cd_time, "config.jobs['灭门任务'].active = true", "miemen_job", {Enable=true, OneShot=true})
        job.cd_time = nil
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

-- 发送命令并等待回显（兼容「这里没有」与忙碌回执）：自己忙先脱忙，对方忙稍等后重试
-- 返回状态与回显行："ok" / "absent" / "timeout" / "interrupt" / "error"
local function miemen_ask(cmd, ok_pattern, timeout)
    local pattern = ok_pattern.."|^这里没有 .+ 这个人。$|^\\S+(?:正|)忙着呢，你等会儿在问话吧。$"
    for _ = 1, MAX_RETRY do
        local l = wait_line(cmd, timeout or 30, nil, nil, pattern)
        if l == false then
            return "timeout"
        elseif string.match(l[0], "这里没有") then
            return "absent"
        elseif string.match(l[0], "忙着呢") then
            if string.match(l[0], "^你忙着呢") then
                local rc = wait_no_busy("halt")
                if rc < 0 then
                    return "error"
                elseif rc == 1 then
                    return "interrupt"
                end
            else
                wait(1)
            end
        else
            return "ok", l[0]
        end
    end
    return "timeout"
end

-- 等待李莫愁对「放弃」的实际答覆，返回状态与答覆行："ok" / "absent" / "timeout"
local function miemen_abandon_reply()
    local r = wait_line(nil, 15, nil, nil,
                        "^但是很显然的，李莫愁现在的状况没有办法给你任何答覆。$|"..
                        "^李莫愁皱了皱眉，似乎想说什么。$|"..
                        "^李莫愁说道：连.+这种货色都解决不了，还嫌丢脸丢的不够么！赶快滚开！$|"..
                        "^李莫愁说道：我又没吩咐你去做事，这话从何说起？$")
    if r == false or r == nil then
        return "timeout"
    elseif string.match(r[0], "现在的状况没有办法给你任何答覆") then
        return "absent"
    elseif string.match(r[0], "皱了皱眉") then
        r = wait_line(nil, 15, nil, nil,
                      "^李莫愁说道：连.+这种货色都解决不了，还嫌丢脸丢的不够么！赶快滚开！$|"..
                      "^李莫愁说道：我又没吩咐你去做事，这话从何说起？$")
        if r == false or r == nil then
            return "timeout"
        end
    end
    if string.match(r[0], "这种货色") or string.match(r[0], "我又没吩咐你去做事") then
        return "ok", r[0]
    end
    return "timeout"
end

-- 消化「怎么只杀掉X人？」后服务端紧跟的「若是让仇家逃了」提示，避免下一条命令插到两句之间
local function miemen_take_partial_hint()
    wait_line(nil, 5, nil, nil, "^李莫愁说道：若是让仇家逃了，就跟为师直说!$")
end

-- 结束本次战斗等待：清除目标限位并移除临时触发
local function miemen_fight_end()
    if var.job ~= nil then
        var.job.enemy_name = nil
    end
    trigger.delete_group("miemen_fight")
end

function miemen_job_refresh(depth)
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_refresh ］参数：depth = "..tostring(depth))
    if depth > MAX_DEPTH then
        return miemen_fail(COOLDOWN)
    end
    local st = miemen_ask("ask li mochou about job", "^你向李莫愁打听有关「job」的消息。$")
    if st == "absent" then
        job.skip_statistics = true
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    elseif st ~= "ok" then
        return miemen_fail(RETRY_COOLDOWN)
    end

    local target_name = job.target_name
    local killed = job.killed
    local need = job.need
    local ready_to_deliver = need ~= nil and killed ~= nil and killed >= need
    local first = wait_line(nil, 30, nil, nil,
                            "^但是很显然的，李莫愁现在的状况没有办法给你任何答覆。$|"..
                            "^李莫愁说道：这位\\S+非我古墓派弟子，岂敢劳烦。$|"..
                            "^李莫愁说道：这位\\S+是师妹一脉的高徒，何必来问我这些琐事。$|"..
                            "^李莫愁说道：你经验不够，还是先去打好武功根基吧。$|"..
                            "^李莫愁说道：你还在忙着干别的事呢！$|"..
                            "^李莫愁说道：现在没什么要紧的事去作，你去休息吧。$|"..
                            "^李莫愁说道：你刚回来，先下去休息一下吧。$|"..
                            "^李莫愁说道：当年为师受辱，(\\S+)也在当场。虽然已经过去多年，但这等耻辱一直铭记在心。$|"..
                            "^李莫愁说道：让你去料理(\\S+)一家(\\S+)口，怎么只杀掉(\\S+)人？$|"..
                            "^李莫愁说道：不是叫你替为师料理(\\S+)一家，你怎么还在这里？$|"..
                            "^李莫愁说道：干的不错！武林中已尽知(\\S+)满门被我赤练仙子门徒所杀！$|"..
                            "^李莫愁说道：.+你去休息吧。$")
    if job.leftover then
        if first == false then
            job.skip_statistics = true
            return miemen_fail(RETRY_COOLDOWN)
        elseif string.match(first[0], "干的不错！") then
            job.leftover = nil
            return miemen_job_success()
        elseif string.match(first[0], "让你去料理") then
            miemen_take_partial_hint()
            return miemen_job_clean_leftover()
        elseif string.match(first[0], "不是叫你替为师料理") then
            return miemen_job_clean_leftover()
        elseif string.match(first[0], "当年为师受辱") then
            job.leftover = nil
        elseif string.match(first[0], "没什么要紧的事") or string.match(first[0], "先下去休息")
            or string.match(first[0], "非我古墓派弟子") or string.match(first[0], "师妹一脉的高徒")
            or string.match(first[0], "经验不够") then
            job.leftover = nil
            job.skip_statistics = true
        end
    end
    if first == false then
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(first[0], "现在的状况没有办法给你任何答覆") then
        job.skip_statistics = true
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    elseif string.match(first[0], "忙着干别的事") then
        run("halt")
        wait(0.5)
        return miemen_job_refresh(depth + 1)
    elseif string.match(first[0], "非我古墓派弟子") or string.match(first[0], "师妹一脉的高徒")
        or string.match(first[0], "经验不够") then
        show("\n资格不符，无法接灭门任务，任务已禁用", "red")
        job.active = false
        job.skip_statistics = true
        return 1
    elseif string.match(first[0], "没什么要紧的事") or string.match(first[0], "先下去休息") then
        return miemen_fail(COOLDOWN)
    elseif string.match(first[0], "当年为师受辱") then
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
            miemen_cleanup()
            job.target_name = target
            job.dest_name = region .. room
            job.need = chs2num(m[1])
            job.killed = 0
            job.target_killed = false
            job.search_rooms = nil
            job.phase = phase["任务执行"]
            return miemen_job_p2()
        end
        return miemen_fail(RETRY_COOLDOWN)
    elseif string.match(first[0], "让你去料理") then
        miemen_take_partial_hint()
        local target, want, got = string.match(first[0], "让你去料理(%S+)一家(%S+)口，怎么只杀掉(%S+)人")
        if target_name == nil then
            job.leftover = true
            return miemen_job_clean_leftover()
        elseif target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        job.need = chs2num(want)
        job.killed = chs2num(got)
        job.target_killed = job.killed > 0
        job.search_rooms = nil
        return miemen_job_abandon(true)
    elseif string.match(first[0], "不是叫你替为师料理") then
        local target = string.match(first[0], "不是叫你替为师料理(%S+)一家")
        if target_name ~= nil and target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        miemen_cleanup()
        job.target_name = target
        job.killed = 0
        job.target_killed = false
        job.search_rooms = nil
        job.phase = phase["任务执行"]
        return miemen_job_p2()
    elseif string.match(first[0], "干的不错") then
        local target = string.match(first[0], "干的不错！武林中已尽知(%S+)满门被我赤练仙子门徒所杀")
        if not ready_to_deliver or target_name == nil or target ~= target_name then
            return miemen_fail(RETRY_COOLDOWN)
        end
        return miemen_job_success()
    end
    return miemen_fail(RETRY_COOLDOWN)
end

function miemen_job_clean_leftover()
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_clean_leftover ］")
    job.skip_statistics = true
    local st = miemen_ask("ask li mochou about 放弃", "^你向李莫愁打听有关「放弃」的消息。$")
    if st == "absent" then
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    elseif st == "interrupt" then
        return 1
    elseif st ~= "ok" then
        return miemen_fail(RETRY_COOLDOWN)
    end
    local rst = miemen_abandon_reply()
    if rst == "absent" then
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    elseif rst ~= "ok" then
        return miemen_fail(RETRY_COOLDOWN)
    end
    job.leftover = nil
    return miemen_fail(COOLDOWN)
end

function miemen_job_success()
    local job = config.jobs[JOB_NAME]
    job.settled = true
    job.leftover = nil
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_success ］")
    wait_line(nil, 5, nil, nil, "^李莫愁说道：你下去休息一下吧！$")
    if recover(config.job_nl) < 0 then
        job.skip_statistics = true
        return -1
    end
    if run_score() < 0 then
        job.skip_statistics = true
        return -1
    end
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = "成功"
    end
    job.cd_time = nil
    job.phase = phase["任务获取"]
    miemen_reset()
    return 0
end

function miemen_map_adjust()
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
end

function miemen_room_candidates()
    local job = config.jobs[JOB_NAME]
    local rooms = {}
    local dest_name = job.dest_name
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

function miemen_job_ready()
    local job = config.jobs[JOB_NAME]
    miemen_cleanup()
    job.phase = phase["任务获取"]
    return miemen_job_p1()
end

function miemen_job_p2()
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_p2 ］")
    if job.target_name == nil then
        return miemen_job_ready()
    end
    miemen_map_adjust()
    if #miemen_room_candidates() == 0 then
        local dest_name = job.dest_name
        show("\n灭门任务地点解析失败"..(dest_name and "："..dest_name or "").."，放弃任务", "red")
        return miemen_job_abandon()
    end
    if job.search_rooms == nil then
        job.recheck_rooms = {}
    end
    job.search_rooms = job.search_rooms or miemen_search_rooms()
    job.recheck_rooms = job.recheck_rooms or {}
    return miemen_kill_loop(1)
end

function miemen_replan_rooms(is_family)
    local job = config.jobs[JOB_NAME]
    miemen_map_adjust()
    local rooms = is_family
        and miemen_family_rooms(job.family_radius_index or 1)
        or miemen_search_rooms()
    rooms = set.union(rooms, job.search_rooms or {})
    return set.union(rooms, job.recheck_rooms or {})
end

function miemen_family_rooms(radius_index)
    local job = config.jobs[JOB_NAME]
    miemen_map_adjust()
    local rooms = {}
    local radius = FAMILY_RADII[radius_index or 1]
    for _,center in ipairs(job.family_centers or {}) do
        local around = get_room_id_by_tag("nojob", get_room_id_by_range(radius, center), "exclude")
        rooms = set.union(rooms, around)
    end
    return rooms
end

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
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_kill_loop ］参数：depth = "..tostring(depth))
    if depth > MAX_KILL_LOOP then
        return miemen_job_abandon()
    end
    local target_name = job.target_name
    local need = job.need
    local killed = job.killed or 0
    if need ~= nil and killed >= need then
        return miemen_job_ready()
    end
    local is_family = killed > 0
    if is_family and job.family_start ~= nil
        and (time.epoch() - job.family_start) >= FAMILY_SEARCH_TIMEOUT * 1000 then
        return miemen_job_abandon()
    end
    local searched = job.searched or {}
    local rooms = set.compl(job.search_rooms or {}, searched)
    local recheck = set.compl(job.recheck_rooms or {}, searched)
    rooms = set.union(set.compl(rooms, recheck), recheck)
    if #rooms == 0 then
        if not is_family or job.family_centers == nil then
            return miemen_job_abandon()
        end
        local radius_index = job.family_radius_index or 1
        if radius_index >= #FAMILY_RADII then
            return miemen_job_abandon()
        end
        job.family_radius_index = radius_index + 1
        job.searched = {}
        job.search_rooms = miemen_replan_rooms(true)
        return miemen_kill_loop(depth + 1)
    end
    local pattern = is_family
                    and ("^\\s+("..target_name.."的(?:"..FAMILY_TITLES.."))\\(("..FAMILY_IDS..")\\)$")
                    or  ("^\\s+(?:「.+?」)?("..target_name..")\\((\\w+(?: \\w+)?)\\)$")
    local rc, result, remain = miemen_search(pattern, rooms)
    local hit_rooms = {}
    job.searched = set.union(searched, set.compl(rooms, remain or {}))
    job.recheck_rooms =
        set.compl(job.recheck_rooms or {}, job.searched or {})
    local missed = false
    local exclude = job.exclude or {}
    local fails = job.target_fails or {}
    if rc == -1 then
        return -1
    elseif rc == 0 and type(result) == "table" then
        for room, npcs in pairs(result) do
            set.append(hit_rooms, room)
            for _,npc in ipairs(npcs) do
                local enemy = { room = room, name = npc[1], id = string.lower(npc[2]) }
                if not set.has(exclude, enemy.id) then
                    local was_family = is_family
                    local krc = miemen_kill_npc(enemy, is_family, 1)
                    if krc == -1 then
                        return -1
                    elseif krc == 0 then
                        local kill_room = enemy.room or room
                        job.search_retry = 0
                        killed = killed + 1
                        job.killed = killed
                        set.append(exclude, enemy.id)
                        job.exclude = exclude
                        fails[enemy.id] = nil
                        job.target_fails = fails
                        set.append(hit_rooms, kill_room)
                        if not was_family then
                            is_family = true
                            job.target_killed = true
                            job.family_centers = { kill_room }
                            job.family_radius_index = 1
                            job.family_start = time.epoch()
                            local around = miemen_family_rooms(job.family_radius_index)
                            job.search_rooms = set.union(job.search_rooms or {}, around)
                            job.searched = {}
                        end
                        job.search_rooms = set.union(job.search_rooms or {}, { kill_room })
                        set.delete(job.searched, kill_room)
                        set.delete(job.recheck_rooms, kill_room)
                        if need ~= nil and killed >= need then
                            return miemen_job_ready()
                        end
                    else
                        missed = true
                        fails[enemy.id] = (fails[enemy.id] or 0) + 1
                        job.target_fails = fails
                        local max_fail = was_family and MAX_TARGET_FAIL or MAX_ENEMY_FAIL
                        if fails[enemy.id] >= max_fail then
                            set.append(exclude, enemy.id)
                            job.exclude = exclude
                        end
                    end
                end
            end
        end
    end
    if need ~= nil and killed >= need then
        return miemen_job_ready()
    end
    job.search_rooms = set.union(job.search_rooms or {}, hit_rooms)
    local radius_index = job.family_radius_index or 1
    if missed and (job.search_retry or 0) < MAX_SEARCH_RETRY
        and (not is_family or radius_index < #FAMILY_RADII
             or #(job.search_rooms or {}) > 0
             or #(job.recheck_rooms or {}) > 0) then
        job.search_retry = (job.search_retry or 0) + 1
        job.searched = {}
        job.search_rooms = miemen_replan_rooms(is_family)
        return miemen_kill_loop(depth + 1)
    end
    if is_family and radius_index < #FAMILY_RADII
        and job.family_centers ~= nil then
        job.family_radius_index = radius_index + 1
        job.searched = {}
        job.search_rooms = set.union(
            job.search_rooms or {},
            miemen_family_rooms(job.family_radius_index))
        return miemen_kill_loop(depth + 1)
    end
    return miemen_kill_loop(depth + 1)
end

function miemen_requeue_room(room)
    local job = config.jobs[JOB_NAME]
    if room == nil then
        return
    end
    job.search_rooms = set.union(job.search_rooms or {}, { room })
    set.delete(job.searched, room)
    job.recheck_rooms = set.union(job.recheck_rooms or {}, { room })
end

function miemen_requeue_around()
    if get_room_id_around == nil then
        return
    end
    local around = get_room_id_by_tag("nojob", get_room_id_around() or {}, "exclude") or {}
    for _, room in ipairs(around) do
        miemen_requeue_room(room)
    end
end

function miemen_kill_npc(npc, is_family, depth, drive_count)
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_kill_npc ］参数：npc = "..table.tostring(npc)..", is_family = "..tostring(is_family))
    if depth > MAX_DEPTH then
        return 1
    end
    drive_count = drive_count or 0
    if env.current.id[1] ~= npc.room then
        if go(npc.room) ~= 0 then
            miemen_requeue_room(npc.room)
            return 1
        end
    end
    run("follow "..npc.id)
    job.following = true
    if prepare_skills() < 0
        or wield(config.fight[JOB_NAME].weapon or config.fight["通用"].weapon) < 0 then
        return -1
    end
    if not is_family then
        local st = miemen_ask("ask "..npc.id.." about 寻仇",
                              "^你向\\S+打听有关「寻仇」的消息。$")
        if st == "absent" or st == "interrupt" then
            if st == "absent" then
                miemen_requeue_room(npc.room)
            end
            return 1
        elseif st ~= "ok" then
            return -1
        end
        local reply = wait_line(nil, 30, nil, nil,
                                "^但是很显然的，"..npc.name.."现在的状况没有办法给你任何答覆。$|"..
                                "^"..npc.name.."说道：我和你无怨无仇，.+$|"..
                                "^"..npc.name.."说道：.+莫非是赤练仙子门下.+$")
        if reply == false then
            return -1
        elseif string.match(reply[0], "现在的状况没有办法给你任何答覆") then
            miemen_requeue_room(npc.room)
            return 1
        elseif string.match(reply[0], "无怨无仇") then
            return 1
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
        miemen_fight_end()
        return -1
    elseif string.match(l[0], "你现在正忙着呢") then
        local rc = wait_no_busy("halt")
        miemen_fight_end()
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1
        end
        return miemen_kill_npc(npc, is_family, depth + 1)
    elseif string.match(l[0], "这里没有这个人") then
        miemen_fight_end()
        miemen_requeue_room(npc.room)
        miemen_requeue_around()
        return 1
    elseif string.match(l[0], "战斗") or string.match(l[0], "打架") then
        miemen_fight_end()
        if drive_count >= MAX_DRIVE then
            return 1
        end
        local rc = miemen_drive_npc(npc, depth + 1)
        if rc ~= 0 then
            return rc
        end
        return miemen_kill_npc(npc, is_family, depth + 1, drive_count + 1)
    end
    for _ = 1, MAX_RETRY do
        if var.job ~= nil then
            var.job.enemy_name = npc.name
        end
        local rc = fight()
        if rc == 0 then
            miemen_fight_end()
            return miemen_post_kill()
        elseif rc == 2 then
            rc = miemen_one_step()
            if rc ~= nil then
                miemen_fight_end()
                return rc
            end
        elseif rc == 1 then
            miemen_fight_end()
            return 1
        end
    end
    miemen_fight_end()
    return 1
end

function miemen_follow_npc(id)
    local l = wait_line("follow "..id, 10, nil, nil,
                        "^你决定开始跟随.+一起行动。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^什么\\?$")
    if l == false then
        return false
    end
    return string.match(l[0], "跟随") ~= nil
end

function miemen_drive_npc(npc, depth)
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_drive_npc ］参数：npc = "..table.tostring(npc))
    if depth > MAX_DEPTH then
        return 1
    end
    local old_room = env.current.id and env.current.id[1]
    miemen_follow_npc(npc.id)
    job.following = true
    local st = miemen_ask("ask "..npc.id.." about 李莫愁",
                          "^你向\\S+打听有关「李莫愁」的消息。$")
    if st == "absent" or st == "interrupt" then
        return 1
    elseif st ~= "ok" then
        return -1
    end
    local l = wait_line(nil, 10, nil, nil,
                  "^但是很显然的，"..npc.name.."现在的状况没有办法给你任何答覆。$|"..
                  "^"..npc.name.."说道：早年前我曾亲眼见那女魔头受辱，.+$|"..
                  "^"..npc.name.."说道：杀人啦！救命啊！$|"..
                  "^"..npc.name.."说道：李莫愁外号.+$|"..
                  "^牌局进行中你跑来跑去会影响他人，等这局完了在走吧。$")
    if l == false then
        return 1
    end
    if string.match(l[0], "现在的状况没有办法给你任何答覆")
        or string.match(l[0], "李莫愁外号") or string.match(l[0], "牌局进行中") then
        return 1
    end
    for _ = 1, 10 do
        if env.current.id ~= nil and env.current.id[1] ~= nil
            and env.current.id[1] ~= old_room then
            break
        end
        wait(0.2)
    end
    local new_room = env.current.id and env.current.id[1]
    if new_room ~= nil and new_room ~= old_room then
        npc.room = new_room
        job.search_rooms =
            set.union(job.search_rooms or {}, { new_room })
        if job.searched ~= nil then
            set.delete(job.searched, new_room)
        end
        if job.recheck_rooms ~= nil then
            set.delete(job.recheck_rooms, new_room)
        end
        return 0
    end
    miemen_requeue_around()
    miemen_requeue_room(old_room)
    return 1
end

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
    for _, heal in ipairs({ yun_jiexue, yun_bidu, yun_forceheal }) do
        local rc = heal()
        if rc < 0 or (rc == 1 and ask_ping() < 0) then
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
    local job = config.jobs[JOB_NAME]
    local target_name = job.target_name
    if target_name == nil then
        return
    end
    local progress_pattern =
        "^李莫愁说道：让你去料理(\\S+)一家(\\S+)口，怎么只杀掉(\\S+)人？$|"..
        "^李莫愁说道：不是叫你替为师料理(\\S+)一家，你怎么还在这里？$|"..
        "^李莫愁说道：干的不错！武林中已尽知(\\S+)满门被我赤练仙子门徒所杀！$|"..
        "^李莫愁说道：.+你去休息吧。$|"..
        "^但是很显然的，李莫愁现在的状况没有办法给你任何答覆。$"
    local echo = wait_line("ask li mochou about job", 15, nil, nil,
                           "^你向李莫愁打听有关「job」的消息。$|"..
                           "^这里没有 .+ 这个人。$|"..
                           "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
    if echo == false or not string.match(echo[0], "打听有关「job」的消息") then
        return
    end
    for _ = 1, MAX_PROGRESS_LINES do
        local l = wait_line(nil, 10, nil, nil, progress_pattern)
        if l == false or l == nil then
            return
        elseif string.match(l[0], "现在的状况没有办法给你任何答覆") then
            return
        end
        local target, want, got = string.match(l[0], "让你去料理(%S+)一家(%S+)口，怎么只杀掉(%S+)人")
        if target ~= nil then
            miemen_take_partial_hint()
        end
        if target == target_name and want ~= nil and got ~= nil then
            job.need = chs2num(want)
            job.killed = chs2num(got)
            job.target_killed = job.killed > 0
            return
        elseif string.match(l[0], "干的不错！") then
            local t = string.match(l[0], "干的不错！武林中已尽知(%S+)满门被我赤练仙子门徒所杀")
            if t == target_name then
                if job.need == nil then
                    job.need = job.killed or 0
                else
                    job.killed = job.need
                end
                job.target_killed = true
                return
            end
        elseif string.match(l[0], "不是叫你替为师料理") then
            local t = string.match(l[0], "不是叫你替为师料理(%S+)一家")
            if t == target_name then
                job.killed = 0
                job.target_killed = false
                return
            end
        end
    end
end

function miemen_job_abandon(skip_sync)
    local job = config.jobs[JOB_NAME]
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ miemen_job_abandon ］")
    local rc = miemen_go_npc()
    if rc ~= 0 then
        return rc
    end
    job.settled = true
    if not skip_sync then
        miemen_sync_progress()
    end
    local need = job.need
    local killed = job.killed or 0
    if need ~= nil and killed >= need then
        return miemen_job_success()
    end
    local target_name = job.target_name
    local exp0 = state.exp
    local st = miemen_ask("ask li mochou about 放弃", "^你向李莫愁打听有关「放弃」的消息。$")
    if st == "absent" then
        job.leftover = true
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    elseif st == "interrupt" then
        return 1
    elseif st ~= "ok" then
        return -1
    end
    local abandoned = false
    local rst, rline = miemen_abandon_reply()
    if rst == "absent" then
        job.leftover = true
        return miemen_fail(NPC_ABSENT_COOLDOWN)
    end
    abandoned = rst == "ok" and target_name ~= nil
                and string.match(rline, "连"..target_name.."这种货色") ~= nil
    if run_score() < 0 then
        job.skip_statistics = true
        return -1
    end
    local exp_gain = state.exp - exp0
    local target_killed = job.target_killed == true
    if target_killed and (abandoned or exp_gain > 0) then
        job.leftover = nil
        show("\n灭门任务成功：已击杀仇敌"..(target_name or "")
             .."，击杀 "..killed.."/"..tostring(need or killed).." 人，冷却 "
             ..COOLDOWN.." 秒", "chartreuse")
        return miemen_fail(COOLDOWN, "成功")
    end
    local cd = abandoned and COOLDOWN or RETRY_COOLDOWN
    if not abandoned then
        job.leftover = true
    end
    show("\n灭门任务失败：未击杀仇敌"..(target_name and "（"..target_name.."）" or "")
         .."，放弃并冷却 "..cd.." 秒", "yellow")
    return miemen_fail(cd)
end

function miemen_job_active()
    local job = config.jobs[JOB_NAME]
    if var.job ~= nil and var.job.name ~= JOB_NAME then
        if timer.is_exist("miemen_job_wait") == false then
            timer.add("miemen_job_wait", 180, "miemen_job_active()", "miemen_job", {Enable=true})
        end
        return
    end
    timer.delete("miemen_job_wait")
    job.active = true
end

config.jobs[JOB_NAME].func  = miemen_job
config.jobs[JOB_NAME].efunc = enable_miemen_job
config.jobs[JOB_NAME].dfunc = disable_miemen_job
show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
