local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

local MAX_RETRY = 3
local MAX_SEARCH_ROUNDS = 3
local MAX_SEEK_ROUNDS = 3
local JOB_CD = 300
local GATE_ROOM = 646
local GATE_LEAVE_ROOM = 614
local NIANZHU_ITEM = "念珠:nian zhu"
local BANDIT_SEARCH_PATTERN = "^\\s+「.+」(\\S+)\\(([^)]+)\\)$"

config.jobs["念珠任务"] = config.jobs["念珠任务"] or {}
config.jobs["念珠任务"].exclude = config.jobs["念珠任务"].exclude or {}

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

local function nianzhu_clear_state()
    local job = config.jobs["念珠任务"]
    job.center_rooms = nil
    job.search_rooms = nil
    job.npc_name = nil
    job.confirmed_bandit_id = nil
    job.confirmed_bandit_name = nil
    job.exclude = {}
    job.search_count = nil
    job.net_retry = nil
    job.start_time = nil
    job.skip_statistics = nil
    job.cd_time = nil
    var.nianzhu_win = nil
end

if automation.timer["nianzhu_cd"] ~= nil then
    config.jobs["念珠任务"].active = false
    local seconds = math.max(0.001, automation.timer["nianzhu_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["nianzhu_cd"], seconds)
    automation.timer["nianzhu_cd"] = nil
else
    config.jobs["念珠任务"].active = true
end

if config.jobs["念珠任务"].phase and config.jobs["念珠任务"].phase >= 2 then
    config.jobs["念珠任务"].phase = 1
    nianzhu_clear_state()
end

function nianzhu_win_handler()
    if var.job == nil or var.job.name ~= "念珠任务" then return end
    var.nianzhu_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    trigger.delete_group("nianzhu_fight")
    jia_min()
end

local function nianzhu_arm_fight(enemy_name, job_type)
    trigger.delete_group("nianzhu_fight")
    var.nianzhu_win = false
    local pattern
    if job_type == 2 then
        pattern = "^.+长叹一声说道：既然峨嵋派插手此事|^.+长袖一拂，飘然而去。$|^.+岂敢再有二心"
    else
        pattern = "^" .. enemy_name .. "倒在地上，挣扎了几下就死了。$"
    end
    trigger.add("nianzhu_win_trigger", "nianzhu_win_handler()", "nianzhu_fight", {Enable = true}, 99, pattern)
end

function enable_nianzhu_job()
    trigger.delete_group("nianzhu_fight")
    var.nianzhu_win = nil
end

function disable_nianzhu_job()
    trigger.delete_group("nianzhu_fight")
    var.nianzhu_win = nil
end

local function nianzhu_find_npc_by_name(objs, name)
    if name == nil or name == "" then return nil end
    for _, obj in ipairs(objs or {}) do
        local id = string.match(obj, name .. "%s*%(([^)]+)%)")
        if id ~= nil then
            return string.lower(trim(id))
        end
    end
    return nil
end

local function nianzhu_resolve_where(where)
    if where == nil or where == "" then return {} end
    if parse then
        local parsed = parse(where)
        if parsed and #parsed > 0 then
            return parsed
        end
    end
    local rooms = {}
    local extra = {
        ["西域白驼山"] = "西域白驼山",
        ["北京"] = "北京",
        ["华山后山"] = "华山",
        ["天山缥缈峰"] = "灵鹫宫",
    }
    local keys = table.keys(map_attr.zone)
    for k, _ in pairs(extra) do
        if map_attr.zone[k] == nil then
            set.append(keys, k)
        end
    end
    table.sort(keys, function(a, b) return #a > #b end)
    for _, key in ipairs(keys) do
        if string.sub(where, 1, #key) == key then
            local short = string.sub(where, #key + 1)
            if short ~= "" then
                local zone = map_attr.zone[key] or extra[key]
                if zone ~= nil then
                    rooms = get_room_id_by_name(short, get_room_id_by_zones({zone}))
                end
                if #rooms == 0 then
                    rooms = get_room_id_by_name(short)
                end
                if #rooms > 0 then
                    return rooms
                end
            end
        end
    end
    return get_room_id_by_name(where)
end

local function nianzhu_build_search_rooms(center_rooms)
    local rooms = {}
    for _, center in ipairs(center_rooms or {}) do
        local range = get_room_id_by_tag("nojob", get_room_id_by_range(4, center), "exclude")
        if range then
            for _, r in ipairs(range) do
                if not set.has(rooms, r) then
                    set.append(rooms, r)
                end
            end
        end
    end
    if #rooms == 0 then
        rooms = center_rooms or {}
    end
    return rooms
end

local function nianzhu_around_rooms()
    if get_room_id_around == nil then return {} end
    local around = get_room_id_around() or {}
    if get_room_id_by_tag ~= nil then
        around = get_room_id_by_tag("nojob", around, "exclude") or around
    end
    return around
end

local function nianzhu_ask(cmd, patterns)
    local replies = "^这里没有 .+ 这个人。$|" ..
        "^你忙着呢，你等会儿在问话吧。$|" ..
        "^对方正忙着呢，你等会儿在问话吧。$|" ..
        "^.+现在的状况没有办法给你任何答覆。$|" ..
        "^什么\\?$|" ..
        patterns
    for _ = 1, MAX_RETRY do
        local l = wait_line(cmd, 20, nil, nil, replies)
        if l == false then
            return nil
        end
        if string.find(l[0], "忙着") then
            if string.find(l[0], "你忙着") then
                run("halt")
            end
            wait(2)
        else
            return l
        end
    end
    return nil
end

function nianzhu_go_gate()
    if env.current.id ~= nil and set.has(env.current.id, GATE_ROOM) then
        return 0
    end
    return go(GATE_ROOM)
end

local function nianzhu_strip_nickname(obj)
    if string.sub(obj, 1, #"「") == "「" then
        local p = string.find(obj, "」", 1, true)
        if p ~= nil then
            return string.sub(obj, p + #"」")
        end
    end
    return obj
end

local function nianzhu_look_is_bandit(id)
    local l = wait_line("look " .. id, 0.5, nil, nil, "^他看起来是.+狠人。$")
    if l == false then return false end
    return string.find(l[0], "狠人", 1, true) ~= nil
end

local function nianzhu_follow_bandit(id)
    local l = wait_line("follow " .. id, 10, nil, nil,
        "^你决定开始跟随.+一起行动。$|" ..
        "^这里没有 .+ 这个人。$|" ..
        "^什么\\?$")
    if l == false then return false end
    return string.find(l[0], "跟随") ~= nil
end

local function nianzhu_ask_own_bandit(id, name)
    nianzhu_follow_bandit(id)
    local l = wait_line("ask " .. id .. " about emei", 15, nil, nil,
        "^.+指着自己的鼻子说|" ..
        "^.+满脸涨红的指着|" ..
        "^.+我听不懂你在说啥。$|" ..
        "^这里没有 .+ 这个人。$|" ..
        "^对方正忙着呢，你等会儿在问话吧。$|" ..
        "^你正忙着呢，你等会儿在问话吧。$|" ..
        "^什么\\?$")
    if l == false then return nil end
    local line = l[0]
    if string.find(line, "指着自己的鼻子说", 1, true) or string.find(line, "满脸涨红的指着", 1, true) then
        if name == nil or string.find(line, name, 1, true) ~= nil then
            return true
        end
        return false
    elseif string.find(line, "我听不懂你在说啥", 1, true) then
        return false
    end
    return nil
end

local function nianzhu_find_bandit(confirmed_id, confirmed_name)
    local job = config.jobs["念珠任务"]
    local exclude = job.exclude or {}
    local objs = env.current.objs or {}
    for _, obj in ipairs(objs) do
        local rest = nianzhu_strip_nickname(obj)
        if rest ~= obj then
            local name, id = string.match(rest, "^(.+)%(([^)]+)%)%s*$")
            if id ~= nil then
                id = string.lower(trim(id))
                name = trim(name)
                if id ~= "" and not set.has(exclude, id) then
                    if confirmed_id ~= nil then
                        if id == confirmed_id or name == confirmed_name then
                            return id, name
                        end
                    else
                        local is_bandit = nianzhu_look_is_bandit(id)
                        if is_bandit == true then
                            local ok = nianzhu_ask_own_bandit(id, name)
                            if ok == true then
                                job.confirmed_bandit_id = id
                                job.confirmed_bandit_name = name
                                return id, name
                            elseif ok == false then
                                set.append(exclude, id)
                            end
                        elseif is_bandit == false then
                            set.append(exclude, id)
                        end
                    end
                end
            end
        end
    end
    return nil, nil
end

local function nianzhu_append_unique(list, rooms)
    for _, r in ipairs(rooms or {}) do
        if not set.has(list, r) then
            set.append(list, r)
        end
    end
end

local function nianzhu_seek_bandit(rooms, confirmed_id, confirmed_name)
    local area = {}
    nianzhu_append_unique(area, rooms)
    for _ = 1, MAX_SEEK_ROUNDS do
        if #area == 0 then break end
        local rc, result, rest = search(BANDIT_SEARCH_PATTERN, area)
        if rc == -1 then return nil, nil end
        if rc > 0 or result == nil then break end
        local recheck = {}
        for room, _ in pairs(result) do
            local here = env.current.id and env.current.id[1]
            local ok = true
            if here ~= room then
                if go(room) ~= 0 then
                    ok = false
                else
                    wait(0.3)
                end
            end
            if ok then
                local id, name = nianzhu_find_bandit(confirmed_id, confirmed_name)
                if id ~= nil then
                    return id, name
                end
            end
            -- 命中房间抓空（移动/前往失败）后放回队列尾部优先复查
            set.append(recheck, room)
        end
        local next_area = {}
        nianzhu_append_unique(next_area, rest)
        nianzhu_append_unique(next_area, recheck)
        area = next_area
    end
    return nil, nil
end

function nianzhu_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job ］")
    automation.idle = false
    if var.job == nil or var.job.name ~= "念珠任务" then
        var.job = { name = "念珠任务" }
        var.job.statistics = { name = "念珠任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
    else
        var.job.statistics = var.job.statistics or { name = "念珠任务" }
        var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
        var.job.statistics.exp = var.job.statistics.exp or state.exp
        var.job.statistics.pot = var.job.statistics.pot or state.pot
    end
    local job = config.jobs["念珠任务"]
    if job.phase == nil then
        job.phase = phase["任务获取"]
    end
    if job.phase == phase["任务获取"] then
        local rc = nianzhu_job_p1()
        if rc ~= nil then return nianzhu_job_finish(rc) end
    end
    if job.phase == phase["任务执行"] then
        local rc = nianzhu_job_p2()
        if rc ~= nil then return nianzhu_job_finish(rc) end
    end
    if job.phase == phase["任务完成"] then
        return nianzhu_job_finish(nianzhu_job_p3())
    end
    if job.phase == phase["任务失败"] then
        return nianzhu_job_finish(nianzhu_job_p4())
    end
end

-- 执行期异常中断（-1）时先放弃服务端任务并复位相位，避免冷却结束后
-- 未经服务端确认直接重入 p3 虚报成功
function nianzhu_job_finish(rc)
    local job = config.jobs["念珠任务"]
    if rc == -1 and job.phase ~= nil and job.phase >= phase["任务执行"] then
        local arc = nianzhu_job_p4()
        if arc ~= -1 then
            rc = arc
        else
            job.phase = phase["任务获取"]
        end
    end
    return nianzhu_job_return(rc)
end

function nianzhu_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_return ］参数：rc = "..tostring(rc))
    trigger.delete_group("nianzhu_fight")
    run("follow none")
    local job = config.jobs["念珠任务"]
    if var.job == nil or var.job.name ~= "念珠任务" then
        nianzhu_clear_state()
        return rc
    end
    local skip = job.skip_statistics
    local cd_time = job.cd_time
    if not skip then
        statistics_append("念珠任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["念珠任务"] == nil
            and last ~= nil
            and last.name == "念珠任务"
            and last.result == "成功" then
            if last.exp < 10 then
                cd_time = 1800
            end
        end
    end
    if cd_time == nil and job.start_time ~= nil then
        cd_time = math.max(5, JOB_CD - (time.epoch() - job.start_time) / 1000)
    end
    nianzhu_clear_state()
    if cd_time ~= nil and cd_time > 0 then
        nianzhu_set_cooldown(cd_time)
    end
    var.job = nil
    return rc
end

function nianzhu_set_cooldown(seconds)
    local job = config.jobs["念珠任务"]
    job.active = false
    timer.delete("nianzhu_cd")
    timer.add("nianzhu_cd", seconds, "config.jobs['念珠任务'].active = true", "nianzhu_cd", {Enable = true, OneShot = true})
end

function nianzhu_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_p1 ］")
    local job = config.jobs["念珠任务"]
    job.center_rooms = nil
    job.search_rooms = nil
    job.npc_name = nil
    job.confirmed_bandit_id = nil
    job.confirmed_bandit_name = nil
    job.exclude = {}
    local rc = nianzhu_go_gate()
    if rc ~= 0 then return rc end
    if run_i() < 0 then return -1 end
    if not is_own(NIANZHU_ITEM) then
        show("\n未携带念珠，从报国寺山门下山领取", "yellow")
        rc = go(GATE_LEAVE_ROOM)
        if rc ~= 0 then return rc end
        wait(0.3)
        if run_i() < 0 then return -1 end
        if not is_own(NIANZHU_ITEM) then
            show("\n未获得念珠，无法进行念珠任务", "red")
            job.phase = phase["任务失败"]
            return nianzhu_job_p4()
        end
    end
    local l = wait_line("consider", 15, nil, nil,
        "^你心血来潮，突然想起来了，在(.+?)附近的(.+?)与本门有段善缘，不知他近况如何，决定去查看一番。$|" ..
        "^你想了想，似乎也没啥要做的。$|" ..
        "^你暂时没有发现可以发扬本门的事情。$|" ..
        "^你心里默默的想着，我到底去还是不去|" ..
        "^什么\\?$|" ..
        "^你正忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    end
    local line = l[0]
    if string.find(line, "心血来潮") then
        job.start_time = time.epoch()
        local where = trim(l[1])
        local npc_name = trim(l[2])
        local centers = nianzhu_resolve_where(where)
        if centers == nil or #centers == 0 then
            show("\n无法解析念珠任务地点：" .. tostring(where), "red")
            job.phase = phase["任务失败"]
            return nianzhu_job_p4()
        end
        map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
        job.npc_name = npc_name
        job.center_rooms = centers
        job.search_rooms = nianzhu_build_search_rooms(centers)
        job.search_count = 0
        job.net_retry = 0
        job.exclude = {}
        job.phase = phase["任务执行"]
        show("\n念珠任务：前往 " .. where .. " 附近寻找 " .. npc_name, "green")
        return
    elseif string.find(line, "心里默默的想着") then
        job.net_retry = (job.net_retry or 0) + 1
        if job.net_retry > MAX_RETRY then
            job.phase = phase["任务失败"]
            return nianzhu_job_p4()
        end
        wait_line("giveup", 10, nil, nil, "^你长叹了一口气，决定还是不去了。$|^什么\\?$|^你正忙着呢，你等会儿在问话吧。$")
        wait(1)
        return nianzhu_job_p1()
    elseif string.find(line, "你想了想") then
        job.skip_statistics = true
        job.cd_time = 100
        job.phase = phase["任务获取"]
        show("\n念珠任务尚在冷却中，稍后重试", "yellow")
        return 1
    elseif string.find(line, "暂时没有发现") then
        job.skip_statistics = true
        job.cd_time = 100
        job.phase = phase["任务获取"]
        show("\n念珠任务未找到合适地点，稍后重试", "yellow")
        return 1
    elseif string.find(line, "忙着") then
        wait(2)
        return nianzhu_job_p1()
    else
        show("\n无法开始念珠任务：" .. line, "red")
        job.phase = phase["任务失败"]
        return nianzhu_job_p4()
    end
end

function nianzhu_handle_chat()
    local l = wait_line(nil, 40, nil, nil,
        "^.+拱手与你说道：时间已晚|" ..
        "^你已经离开了$")
    if l == false then
        show("\n等待善人聊完家常超时", "red")
        return false
    elseif string.find(l[0], "你已经离开了") then
        show("\n已离开善人，聊天中断", "yellow")
        return false
    end
    show("\n善人聊完家常，任务完成", "green")
    return true
end

function nianzhu_handle_protect()
    local l = wait_line(nil, 45, nil, nil,
        "^你与(.+?)一路来到(.+?)，你突然转身|" ..
        "^你已经离开了$")
    if l == false then
        show("\n等待善人保护剧情超时", "red")
        return false
    elseif string.find(l[0], "你已经离开了") then
        show("\n已离开善人，保护中断", "yellow")
        return false
    end
    local enemy_name = trim(l[1])
    if enemy_name == nil or enemy_name == "" then
        return false
    end
    local enemy_id = nianzhu_find_npc_by_name(env.current.objs, enemy_name)
    if enemy_id == nil then
        local ll = wait_line("look", 15, nil, nil,
            "^[> ]*.*?" .. enemy_name .. "\\(([^)]+)\\)|" ..
            "^你已经离开了$")
        if ll == false then
            show("\n传送后 look 超时，尝试从房间对象识别杀手", "yellow")
        elseif string.find(ll[0], "你已经离开了") then
            show("\n已离开善人，保护中断", "yellow")
            return false
        elseif type(ll[1]) == "string" and trim(ll[1]) ~= "" then
            enemy_id = string.lower(trim(ll[1]))
        end
        if enemy_id == nil then
            enemy_id = nianzhu_find_npc_by_name(env.current.objs, enemy_name)
        end
    end
    if enemy_id == nil then
        show("\n未识别来袭杀手：" .. enemy_name, "red")
        return false
    end
    var.job.enemy_name = enemy_name
    nianzhu_arm_fight(enemy_name, 2)
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
    end
    jia_min()
    trigger.delete_group("nianzhu_fight")
    if var.nianzhu_win == true then
        show("\n击退杀手，保护善人成功", "green")
        return true
    end
    if fc == 0 then
        run("look")
        wait(0.3)
        if nianzhu_find_npc_by_name(env.current.objs, enemy_name) == nil then
            show("\n杀手已消失，判定保护成功", "green")
            return true
        end
    end
    show("\n保护善人失败", "red")
    return false
end

function nianzhu_handle_revenge()
    local job = config.jobs["念珠任务"]
    local l = wait_line(nil, 45, nil, nil,
        "^.+数日之前，我在(.+?)遇见一贼杀人越货|" ..
        "^你已经离开了$")
    if l == false then
        show("\n等待善人报仇线索超时", "red")
        return false
    elseif string.find(l[0], "你已经离开了") then
        show("\n已离开善人，报仇中断", "yellow")
        return false
    end
    local where = trim(l[1])
    if where == nil or where == "" then
        return false
    end
    local centers = nianzhu_resolve_where(where)
    if centers == nil or #centers == 0 then
        show("\n无法解析贼人地点：" .. tostring(where), "red")
        return false
    end
    job.center_rooms = centers
    job.search_rooms = nianzhu_build_search_rooms(centers)
    show("\n贼人出没地点：" .. where, "yellow")
    local bandit_id, bandit_name = nianzhu_seek_bandit(centers, job.confirmed_bandit_id, job.confirmed_bandit_name)
    if bandit_id == nil then
        bandit_id, bandit_name = nianzhu_seek_bandit(job.search_rooms, job.confirmed_bandit_id, job.confirmed_bandit_name)
    end
    if bandit_id == nil then
        show("\n未找到贼人，任务失败", "red")
        return false
    end
    var.job.enemy_name = bandit_name
    show("\n发现贼人：" .. bandit_name .. " (" .. bandit_id .. ")", "green")
    nianzhu_arm_fight(bandit_name, 3)
    local function drive_bandit()
        return nianzhu_ask_own_bandit(bandit_id, bandit_name) == true
    end
    local kill_resp
    local kill_try = 0
    while kill_try < MAX_RETRY do
        kill_try = kill_try + 1
        kill_resp = wait_line("halt;kill " .. bandit_id, 20, nil, nil,
            "^你对著.*喝道|^这里没有这个人。$|^你现在正忙着呢。$|^这里不准战斗。$|^什么\\?$")
        if kill_resp == false then
            break
        end
        local line = kill_resp[0]
        if string.find(line, "这里没有这个人") then
            local around = nianzhu_around_rooms()
            local id2, name2 = nianzhu_seek_bandit(centers, bandit_id, bandit_name)
            if id2 == nil then
                id2, name2 = nianzhu_seek_bandit(job.search_rooms, bandit_id, bandit_name)
            end
            if id2 == nil then
                id2, name2 = nianzhu_seek_bandit(around, bandit_id, bandit_name)
            end
            if id2 == nil then
                trigger.delete_group("nianzhu_fight")
                show("\n贼人已不见，追位失败", "yellow")
                return false
            end
            bandit_id, bandit_name = id2, name2
            var.job.enemy_name = bandit_name
            nianzhu_arm_fight(bandit_name, 3)
        elseif string.find(line, "忙着") then
            local wrc = wait_no_busy("halt")
            if wrc ~= 0 then
                trigger.delete_group("nianzhu_fight")
                show("\n脱忙失败，放弃攻击贼人", "yellow")
                return false
            end
            wait(1)
        elseif string.find(line, "这里不准战斗") then
            show("\n此处不准战斗，再次问话驱动贼人移动", "yellow")
            if not drive_bandit() then
                trigger.delete_group("nianzhu_fight")
                show("\n无法驱动贼人移动，放弃任务", "yellow")
                return false
            end
            nianzhu_arm_fight(bandit_name, 3)
        elseif string.find(line, "什么") then
            trigger.delete_group("nianzhu_fight")
            show("\n无法攻击贼人：" .. bandit_id, "red")
            return false
        else
            break
        end
    end
    if kill_resp == false or not string.find(kill_resp[0], "喝道") then
        trigger.delete_group("nianzhu_fight")
        return false
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
    end
    jia_min()
    trigger.delete_group("nianzhu_fight")
    if var.nianzhu_win == true then
        show("\n杀死贼人，报仇成功", "green")
        return true
    end
    show("\n战斗失败", "red")
    return false
end

function nianzhu_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_p2 ］")
    local job = config.jobs["念珠任务"]
    local npc_name = job.npc_name
    local rooms = job.search_rooms or job.center_rooms or {}
    if npc_name == nil or #rooms == 0 then
        return nianzhu_job_p4()
    end
    local pattern = "^\\s+峨嵋善人 (" .. npc_name .. ")\\(([^)]+)\\)$"
    local npc_id, npc_room
    local rc, result = search(pattern, rooms)
    if rc == -1 then return -1 end
    if rc == 0 and result ~= nil then
        for room, list in pairs(result) do
            local msg = set.last(list)
            if msg ~= nil and type(msg[2]) == "string" and trim(msg[2]) ~= "" then
                npc_room = room
                npc_id = string.lower(trim(msg[2]))
                break
            end
        end
    end
    if npc_id == nil then
        job.search_count = (job.search_count or 0) + 1
        if job.search_count >= MAX_SEARCH_ROUNDS then
            show("\n多次搜索未找到善人，放弃任务", "yellow")
            return nianzhu_job_p4()
        end
        wait(2)
        return nianzhu_job_p2()
    end
    local here = env.current.id and env.current.id[1]
    if here ~= npc_room then
        if go(npc_room) ~= 0 then
            job.search_count = (job.search_count or 0) + 1
            if job.search_count >= MAX_SEARCH_ROUNDS then
                show("\n多次前往善人处失败，放弃任务", "yellow")
                return nianzhu_job_p4()
            end
            wait(2)
            return nianzhu_job_p2()
        end
    end
    show("\n找到峨嵋善人：" .. npc_name .. " (" .. npc_id .. ")", "green")
    local l = nianzhu_ask("ask " .. npc_id .. " about emei",
        "^.+拱手说道：阿弥陀佛，多日不见，施主可曾安好。$|" ..
        "^你向.*打听有关")
    if l == nil or string.find(l[0], "这里没有") or string.find(l[0], "没有办法")
        or string.find(l[0], "什么") then
        job.search_count = (job.search_count or 0) + 1
        if job.search_count >= MAX_SEARCH_ROUNDS then
            show("\n无法与善人搭话，放弃任务", "red")
            return nianzhu_job_p4()
        end
        wait(1)
        return nianzhu_job_p2()
    end
    local tl = wait_line(nil, 20, nil, nil,
        "^.+和你聊起了家常。$|" ..
        "^.+谢天谢地，在下已经走投无路了|" ..
        "^.+上次一别已勿勿数月|" ..
        "^.+耸了耸肩，很抱歉地说：无可奉告。$|" ..
        "^.+无奈地耸了耸肩。$|" ..
        "^你已经离开了$")
    if tl == false then
        show("\n等待善人回应超时", "red")
        return nianzhu_job_p4()
    elseif string.find(tl[0], "你已经离开了") then
        show("\n已离开善人，任务失败", "yellow")
        return nianzhu_job_p4()
    elseif string.find(tl[0], "无奈地耸了耸肩") or string.find(tl[0], "无可奉告") then
        job.net_retry = (job.net_retry or 0) + 1
        if job.net_retry > MAX_RETRY then
            show("\n善人多次无法交谈，放弃任务", "yellow")
            return nianzhu_job_p4()
        end
        show("\n善人对此事已谈过话，放弃本任务后重新接取", "yellow")
        wait_line("giveup", 10, nil, nil,
            "^你长叹了一口气，决定还是不去了。$|^什么\\?$|^你正忙着呢，你等会儿在问话吧。$")
        wait(1)
        return nianzhu_job_p1()
    end
    local job_type
    if string.find(tl[0], "聊起了家常") then
        job_type = 1
    elseif string.find(tl[0], "谢天谢地") then
        job_type = 2
    elseif string.find(tl[0], "上次一别") then
        job_type = 3
    end
    if job_type == nil then
        show("\n无法识别善人任务类型，放弃任务", "red")
        return nianzhu_job_p4()
    end
    show("\n善人任务类型：" .. job_type, "yellow")
    local ok
    if job_type == 1 then
        ok = nianzhu_handle_chat()
    elseif job_type == 2 then
        ok = nianzhu_handle_protect()
    else
        ok = nianzhu_handle_revenge()
    end
    if ok ~= true then
        return nianzhu_job_p4()
    end
    job.phase = phase["任务完成"]
    return
end

function nianzhu_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_p3 ］")
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    local job = config.jobs["念珠任务"]
    job.phase = phase["任务获取"]
    var.job.statistics.result = "成功"
    return 0
end

function nianzhu_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_p4 ］")
    local job = config.jobs["念珠任务"]
    if run_i() >= 0 and not is_own(NIANZHU_ITEM) then
        if nianzhu_go_gate() == 0 then
            wait(0.3)
            if run_i() < 0 or not is_own(NIANZHU_ITEM) then
                if go(GATE_LEAVE_ROOM) == 0 then
                    wait(0.3)
                    run_i()
                end
            end
        end
    end
    local own = false
    if run_i() >= 0 and is_own(NIANZHU_ITEM) then
        own = true
    end
    if own then
        for _ = 1, 2 do
            local l = wait_line("giveup", 10, nil, nil,
                "^你长叹了一口气，决定还是不去了。$|^什么\\?$|^你正忙着呢，你等会儿在问话吧。$")
            if l == false then
                break
            elseif string.find(l[0], "忙着") then
                wait(2)
            else
                break
            end
        end
    else
        job.skip_statistics = true
        job.cd_time = 1800
    end
    job.phase = phase["任务获取"]
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    run("follow none")
    return 1
end

config.jobs["念珠任务"].func = nianzhu_job
config.jobs["念珠任务"].efunc = enable_nianzhu_job
config.jobs["念珠任务"].dfunc = disable_nianzhu_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
