local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

local MAX_RETRY = 3
local MAX_SEARCH_ROUNDS = 3
local JOB_CD = 300
local GATE_ROOM = 646
local GATE_LEAVE_ROOM = 614
local NIANZHU_ITEM = "念珠:nian zhu"

local function strip_ansi(s)
    return (string.gsub(s or "", "\27%[[%d;]*m", ""))
end

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

config.jobs["念珠任务"] = config.jobs["念珠任务"] or {}

local function nianzhu_clear_state()
    local job = config.jobs["念珠任务"]
    job.where_desc = nil
    job.center_rooms = nil
    job.search_rooms = nil
    job.npc_name = nil
    job.npc_id = nil
    job.job_type = nil
    job.enemy_name = nil
    job.enemy_id = nil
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
        pattern = "长叹一声说道：既然峨嵋派插手此事|长袖一拂，飘然而去。|本帮岂敢再有二心"
    else
        pattern = enemy_name .. "倒在地上，挣扎了几下就死了。"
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

local function nianzhu_extract_id(obj)
    local id = string.match(obj, "%(([^)]+)%)%s*$")
    if id ~= nil then
        return string.lower(trim(id))
    end
    return nil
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
    local rooms = {}
    if parse then
        local parsed = parse(where)
        if parsed and #parsed > 0 then
            return parsed
        end
    end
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

local function nianzhu_ask(cmd, patterns)
    local replies = "这里没有 .+ 这个人。|" ..
        "你忙着呢，你等会儿在问话吧。|" ..
        "对方正忙着呢，你等会儿在问话吧。|" ..
        "现在的状况没有办法给你任何答覆。|" ..
        "什么\\?|" ..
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

local function nianzhu_find_bandit()
    local objs = env.current.objs or {}
    -- 服务端 emei_bandit 必定 set_random_nickname，short 形如「绰号」名字(ID)；
    -- 物品（钢刀/钢剑等）与普通 NPC 无此前缀，一律跳过，避免误 look 物品。
    for _, obj in ipairs(objs) do
        local rest = nianzhu_strip_nickname(obj)
        if rest ~= obj then
            local name, id = string.match(rest, "^(.+)%(([^)]+)%)%s*$")
            if id ~= nil then
                id = string.lower(trim(id))
                name = trim(name)
                if id ~= "" then
                    local l = wait_line("look " .. id, 5, nil, nil,
                        "是个狠人|这里没有这个人|你正忙着呢|^> $")
                    if l ~= false and string.find(l[0], "是个狠人") then
                        return id, name
                    end
                end
            end
        end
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
        if rc ~= nil then return nianzhu_job_return(rc) end
    end
    if job.phase == phase["任务执行"] then
        local rc = nianzhu_job_p2()
        if rc ~= nil then return nianzhu_job_return(rc) end
    end
    if job.phase == phase["任务完成"] then
        return nianzhu_job_return(nianzhu_job_p3())
    end
    if job.phase == phase["任务失败"] then
        return nianzhu_job_return(nianzhu_job_p4())
    end
end

function nianzhu_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ nianzhu_job_return ］参数：rc = "..tostring(rc))
    trigger.delete_group("nianzhu_fight")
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
    job.where_desc = nil
    job.center_rooms = nil
    job.search_rooms = nil
    job.npc_name = nil
    job.npc_id = nil
    job.job_type = nil
    job.enemy_name = nil
    job.enemy_id = nil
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
        "你心血来潮，突然想起来了，在(.+?)附近的(.+?)与本门有段善缘，不知他近况如何，决定去查看一番。|" ..
        "你想了想，似乎也没啥要做的。|" ..
        "你暂时没有发现可以发扬本门的事情。|" ..
        "你心里默默的想着，我到底去还是不去|" ..
        "什么\\?|" ..
        "你正忙着呢，你等会儿在问话吧。")
    if l == false then
        return -1
    end
    local line = l[0]
    if string.find(line, "心血来潮") then
        job.start_time = time.epoch()
        local where = trim(strip_ansi(l[1]))
        local npc_name = trim(strip_ansi(l[2]))
        local centers = nianzhu_resolve_where(where)
        if centers == nil or #centers == 0 then
            show("\n无法解析念珠任务地点：" .. tostring(where), "red")
            job.phase = phase["任务失败"]
            return nianzhu_job_p4()
        end
        map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
        job.where_desc = where
        job.npc_name = npc_name
        job.center_rooms = centers
        job.search_rooms = nianzhu_build_search_rooms(centers)
        job.search_count = 0
        job.net_retry = 0
        job.phase = phase["任务执行"]
        show("\n念珠任务：前往 " .. where .. " 附近寻找 " .. npc_name, "green")
        return
    elseif string.find(line, "心里默默的想着") then
        job.net_retry = (job.net_retry or 0) + 1
        if job.net_retry > MAX_RETRY then
            job.phase = phase["任务失败"]
            return nianzhu_job_p4()
        end
        wait_line("giveup", 10, nil, nil, "长叹了一口气，决定还是不去了|什么\\?|你正忙着呢")
        wait(1)
        return nianzhu_job_p1()
    elseif string.find(line, "你想了想") then
        job.skip_statistics = true
        job.cd_time = 30
        job.phase = phase["任务获取"]
        show("\n念珠任务尚在冷却中，稍后重试", "yellow")
        return 1
    elseif string.find(line, "暂时没有发现") then
        job.skip_statistics = true
        job.cd_time = 30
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
    local l = wait_line(nil, 30, nil, nil,
        "拱手与你说道：时间已晚|" ..
        "你已经离开了")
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
    local job = config.jobs["念珠任务"]
    local l = wait_line(nil, 45, nil, nil,
        "你与(.+?)一路来到(.+?)，你突然转身|" ..
        "你已经离开了")
    if l == false then
        show("\n等待善人保护剧情超时", "red")
        return false
    elseif string.find(l[0], "你已经离开了") then
        show("\n已离开善人，保护中断", "yellow")
        return false
    end
    local enemy_name = trim(strip_ansi(l[1]))
    if enemy_name == nil or enemy_name == "" then
        return false
    end
    -- 服务端在「一路来到」后立即让杀手开战，此处马上 look 并同步等待对象行取英文 id
    -- look 行形如「「霜雪霸」邬弥道(Wu midao) <战斗中>」，绰号前缀与战斗后缀不影响按敌人名捕获
    local enemy_id = nil
    local ll = wait_line("look", 15, nil, nil,
        enemy_name .. "\\(([^)]+)\\)|" ..
        "你已经离开了")
    if ll == false then
        show("\n传送后 look 超时，尝试从房间对象识别杀手", "yellow")
    elseif string.find(ll[0], "你已经离开了") then
        show("\n已离开善人，保护中断", "yellow")
        return false
    elseif type(ll[1]) == "string" and trim(ll[1]) ~= "" then
        enemy_id = string.lower(trim(strip_ansi(ll[1])))
    end
    if enemy_id == nil then
        enemy_id = nianzhu_find_npc_by_name(env.current.objs, enemy_name)
    end
    if enemy_id == nil then
        show("\n未识别来袭杀手：" .. enemy_name, "red")
        return false
    end
    job.enemy_name = enemy_name
    job.enemy_id = enemy_id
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
        "数日之前，我在(.+?)遇见一贼杀人越货|" ..
        "你已经离开了")
    if l == false then
        show("\n等待善人报仇线索超时", "red")
        return false
    elseif string.find(l[0], "你已经离开了") then
        show("\n已离开善人，报仇中断", "yellow")
        return false
    end
    local where = trim(strip_ansi(l[1]))
    if where == nil or where == "" then
        return false
    end
    local centers = nianzhu_resolve_where(where)
    if centers == nil or #centers == 0 then
        show("\n无法解析贼人地点：" .. tostring(where), "red")
        return false
    end
    job.where_desc = where
    job.center_rooms = centers
    show("\n贼人出没地点：" .. where, "yellow")
    local bandit_id, bandit_name
    for _, room in ipairs(centers) do
        if go(room) == 0 then
            wait(0.3)
            bandit_id, bandit_name = nianzhu_find_bandit()
            if bandit_id ~= nil then break end
        end
    end
    if bandit_id == nil then
        job.search_rooms = nianzhu_build_search_rooms(centers)
        for _, room in ipairs(job.search_rooms or {}) do
            if go(room) == 0 then
                wait(0.2)
                bandit_id, bandit_name = nianzhu_find_bandit()
                if bandit_id ~= nil then break end
            end
        end
    end
    if bandit_id == nil then
        show("\n未找到贼人，任务失败", "red")
        return false
    end
    job.enemy_name = bandit_name
    job.enemy_id = bandit_id
    var.job.enemy_name = bandit_name
    show("\n发现贼人：" .. bandit_name .. " (" .. bandit_id .. ")", "green")
    nianzhu_arm_fight(bandit_name, 3)
    local kill_resp
    for _ = 1, MAX_RETRY do
        kill_resp = wait_line("kill " .. bandit_id, 20, nil, nil,
            "你对著.*喝道|这里没有这个人|你现在正忙着呢|这里不准战斗|什么\\?")
        if kill_resp == false then
            break
        elseif string.find(kill_resp[0], "这里没有这个人") then
            trigger.delete_group("nianzhu_fight")
            show("\n贼人已不见", "yellow")
            return false
        elseif string.find(kill_resp[0], "忙着") then
            wait_no_busy("halt")
            wait(1)
        else
            break
        end
    end
    if kill_resp == false then
        trigger.delete_group("nianzhu_fight")
        return false
    end
    if string.find(kill_resp[0], "这里不准战斗") then
        trigger.delete_group("nianzhu_fight")
        show("\n此处禁止战斗，放弃任务", "yellow")
        return false
    end
    if string.find(kill_resp[0], "什么") then
        trigger.delete_group("nianzhu_fight")
        show("\n无法攻击贼人：" .. bandit_id, "red")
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
    local npc_id
    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc == 0 then
            wait(0.3)
            npc_id = nianzhu_find_npc_by_name(env.current.objs, npc_name)
            if npc_id ~= nil then break end
        else
            show("\n跳过无法到达的房间 " .. tostring(room), "yellow")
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
    job.npc_id = npc_id
    show("\n找到峨嵋善人：" .. npc_name .. " (" .. npc_id .. ")", "green")
    local l = nianzhu_ask("ask " .. npc_id .. " about emei",
        "拱手说道：阿弥陀佛，多日不见，施主可曾安好。|" ..
        "你向.*打听有关")
    if l == nil or string.find(l[0], "这里没有") or string.find(l[0], "没有办法")
        or string.find(l[0], "什么") then
        job.search_count = (job.search_count or 0) + 1
        if job.search_count >= MAX_SEARCH_ROUNDS then
            show("\n无法与善人搭话，放弃任务", "red")
            return nianzhu_job_p4()
        end
        job.npc_id = nil
        wait(1)
        return nianzhu_job_p2()
    end
    local tl = wait_line(nil, 20, nil, nil,
        "和你聊起了家常|" ..
        "谢天谢地，在下已经走投无路了|" ..
        "上次一别已勿勿数月|" ..
        "你已经离开了")
    if tl == false then
        show("\n等待善人回应超时", "red")
        return nianzhu_job_p4()
    elseif string.find(tl[0], "你已经离开了") then
        show("\n已离开善人，任务失败", "yellow")
        return nianzhu_job_p4()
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
    job.job_type = job_type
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
                "长叹了一口气，决定还是不去了|什么\\?|你正忙着呢")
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
    return 1
end

config.jobs["念珠任务"].func = nianzhu_job
config.jobs["念珠任务"].efunc = enable_nianzhu_job
config.jobs["念珠任务"].dfunc = disable_nianzhu_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
