local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}
local MAX_RETRY = 3
local MAX_ROOM_FAIL = 2  -- 同一房间连续抓空上限，保留复查机会同时避免死磕幽灵缓存
config.jobs["保护任务"] = config.jobs["保护任务"] or {}
config.jobs["保护任务"].exclude = config.jobs["保护任务"].exclude or {}

function baohu_clear_state()
    config.jobs["保护任务"].protect_name   = nil
    config.jobs["保护任务"].region_name    = nil
    config.jobs["保护任务"].specific_place = nil
    config.jobs["保护任务"].area_rooms     = {}
    config.jobs["保护任务"].recheck_rooms  = {}
    config.jobs["保护任务"].room_fails     = {}
    config.jobs["保护任务"].officer_id     = nil
    config.jobs["保护任务"].search_count   = 0
    config.jobs["保护任务"].wait_count     = 0
    config.jobs["保护任务"].net_retry      = 0
    config.jobs["保护任务"].exclude        = {}
    var.baohu_win           = nil
    var.baohu_officer_down  = nil
end

if automation.timer["baohu_cd"] ~= nil then
    config.jobs["保护任务"].active = false
    local seconds = math.max(0.001, automation.timer["baohu_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["baohu_cd"], seconds)
    automation.timer["baohu_cd"] = nil
else
    config.jobs["保护任务"].active = true
end

if config.jobs["保护任务"].phase and config.jobs["保护任务"].phase >= 2 then
    config.jobs["保护任务"].phase = 1
    baohu_clear_state()
end

function enable_baohu_job()
end

function disable_baohu_job()
end

function baohu_officer_present(name)
    if not name then return false end
    for _, obj in ipairs(env.current.objs or {}) do
        if string.find(obj, name, 1, true) then return true end
    end
    return false
end

function enable_baohu_fight_trigger()
    trigger.delete_group("baohu_fight")
    var.baohu_win          = false
    var.baohu_officer_down = false
    trigger.add("baohu_win_trigger",
        "var.baohu_win = true; trigger.disable('baohu_win_trigger'); if var.fight then var.fight.stop = 0 end",
        "baohu_fight", {Enable=true}, 99,
        "^蒙古武士倒在地上，挣扎了几下就死了。$")
    local protect_name = config.jobs["保护任务"].protect_name
    if protect_name and protect_name ~= "" then
        trigger.add("baohu_officer_down_trigger",
            "var.baohu_officer_down = true; if var.fight then var.fight.stop = 0 end",
            "baohu_fight", {Enable=true}, 99,
            protect_name .. "说道：你.*?竟敢行刺朝廷命官")
    end
end

function disable_baohu_fight_trigger()
    trigger.delete_group("baohu_fight")
end

function baohu_ask_with_retry(cmd, patterns)
    for _ = 1, MAX_RETRY do
        local l = wait_line(cmd, 30, nil, nil, patterns)
        if l == false then return nil end
        if string.match(l[0], "你忙着呢，你等会儿在问话吧。") then
            run("halt")
            wait(2)
        elseif string.match(l[0], "对方正忙着呢，你等会儿在问话吧。") then
            wait(2)
        else
            return l
        end
    end
    return nil
end

local BAOHU_NPC_ABSENT = { absent = true }

local function baohu_ask_echo(keyword, cmd, patterns)
    local replies = "^这里没有 .+ 这个人。$|"..
        "^但是很显然的，黄衫女子现在的状况没有办法给你任何答覆。$|"..
        "^你忙着呢，你等会儿在问话吧。$|"..
        "^对方正忙着呢，你等会儿在问话吧。$|"..
        patterns
    for _ = 1, MAX_RETRY do
        local l = wait_line(cmd, 30, nil, nil, replies)
        if l == false then
            return nil
        end
        if string.match(l[0], "忙着") then
            if string.match(l[0], "^你忙着呢") then run("halt") end
            wait(2)
        elseif string.match(l[0], "这里没有") or string.match(l[0], "现在的状况没有办法给你任何答覆") then
            return BAOHU_NPC_ABSENT
        else
            return l
        end
    end
    return nil
end

function baohu_kill_and_fight()
    local killer_id = "menggu wushi"
    enable_baohu_fight_trigger()
    local kill_resp
    for _ = 1, MAX_RETRY do
        kill_resp = wait_line("kill " .. killer_id, 30, nil, nil,
            "^你对著(.+)喝道：「.*」$|"..
            "^这里没有这个人。$|"..
            "^你现在正忙着呢。$|"..
            "^这里不准战斗。$")
        if kill_resp == false then
            disable_baohu_fight_trigger()
            return -1
        elseif string.match(kill_resp[0], "你现在正忙着呢。") then
            wait_no_busy("halt")
            wait(1)
        else
            break
        end
    end
    if kill_resp and string.match(kill_resp[0], "你现在正忙着呢。") then
        disable_baohu_fight_trigger()
        return -5
    end
    if string.match(kill_resp[0], "这里没有这个人") then
        disable_baohu_fight_trigger()
        return -2
    elseif string.match(kill_resp[0], "不准战斗") then
        disable_baohu_fight_trigger()
        return -3
    elseif string.match(kill_resp[0], "你对著") then
        if is_fighting() <= 0 then
            disable_baohu_fight_trigger()
            return -3
        end
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
    end
    jia_min()
    local officer_down = var.baohu_officer_down
    disable_baohu_fight_trigger()
    if officer_down then return -4 end
    return fc
end

function baohu_ask_gold(npc_id, protect_name)
    for attempt = 1, MAX_RETRY do
        local l3 = wait_line("ask " .. npc_id .. " about 援助", 30, nil, nil,
            "^" .. protect_name .. "说道：笑话，本官的安全还用你来保护？！$|"..
            "^" .. protect_name .. "说道：就你那点三脚猫的功夫，本官的安全还需要你来保护？$|"..
            "^" .. protect_name .. "说道：多亏.*$|"..
            "^这里没有 .+ 这个人。$|"..
            "^但是很显然的，" .. protect_name .. "现在的状况没有办法给你任何答覆。$|"..
            "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
        if l3 == false then return -1 end
        if string.match(l3[0], "这里没有") or string.match(l3[0], "现在的状况没有办法给你任何答覆") then return 2 end
        if string.match(l3[0], "正忙着呢") then
            wait(3)
        elseif string.match(l3[0], "多亏") then
            local l4 = wait_line(nil, 5, nil, nil, "^\\S+从腰间取下一块金牌交给了你。$")
            if l4 ~= false and string.match(l4[0], "从腰间取下一块金牌交给了你") then return 0 end
            return 1
        else
            return 1
        end
    end
    return -3
end

local function baohu_process_fight(protect_name, npc_id, first_kill_optional)
    local result = baohu_kill_and_fight()
    if result == -1 then
        run("follow none")
        return "network"
    elseif result == -2 then
        if first_kill_optional then return "not_followed" end
        run("follow none")
        return "research"
    elseif result == -3 then
        return "blocked"
    elseif result == -4 then
        run("follow none")
        return "fail"
    elseif result == -5 then
        run("follow none")
        return "fail"
    end
    if result ~= 0 or not var.baohu_win then
        run("follow none")
        return "fail"
    end
    local clear_rounds = 0
    while clear_rounds < MAX_RETRY do
        clear_rounds = clear_rounds + 1
        local r = baohu_kill_and_fight()
        if r == -2 then
            break
        elseif r == -1 then
            run("follow none")
            return "network"
        elseif r == -3 then
            run("follow none")
            return "fail"
        elseif r == -4 then
            run("follow none")
            return "fail"
        elseif r == -5 then
            run("follow none")
            return "fail"
        end
        if r ~= 0 or not var.baohu_win then
            run("follow none")
            return "fail"
        end
    end
    if not baohu_officer_present(protect_name) then
        run("follow none")
        return "fail"
    end
    local gold_rc = baohu_ask_gold(npc_id, protect_name)
    if gold_rc == -1 then
        run("follow none")
        return "network"
    elseif gold_rc == -3 then
        run("follow none")
        return "fail"
    elseif gold_rc == 0 then
        run("follow none")
        config.jobs["保护任务"].phase = phase["任务完成"]
        return "success"
    elseif gold_rc == 2 then
        run("follow none")
        return "fail"
    else
        run("follow none")
        return "fail"
    end
end

function baohu_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job ］")
    automation.idle = false
    var.job = var.job or { name = "保护任务" }
    var.job.statistics = var.job.statistics or { name = "保护任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    config.jobs["保护任务"].cd_time = nil
    config.jobs["保护任务"].skip_statistics = nil
    if config.jobs["保护任务"].phase == nil then
        config.jobs["保护任务"].phase = phase["任务获取"]
    end
    if config.jobs["保护任务"].phase == phase["任务获取"] then
        local rc = baohu_job_p1()
        if rc ~= nil then return baohu_job_return(rc) end
    end
    if config.jobs["保护任务"].phase == phase["任务执行"] then
        local rc = baohu_job_p2()
        if rc ~= nil then return baohu_job_return(rc) end
    end
    if config.jobs["保护任务"].phase == phase["任务完成"] then
        return baohu_job_return(baohu_job_p3())
    end
    if config.jobs["保护任务"].phase == phase["任务失败"] then
        return baohu_job_return(baohu_job_p4())
    end
end

function baohu_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    disable_baohu_fight_trigger()
    baohu_clear_state()
    if not config.jobs["保护任务"].skip_statistics then
        statistics_append("保护任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["保护任务"] == nil
            and last ~= nil
            and last.name == "保护任务"
            and last.result == "成功" then
            if last.exp < 10 then
                config.jobs["保护任务"].cd_time = 1800
            end
        end
    end
    config.jobs["保护任务"].skip_statistics = nil
    local cd_time = config.jobs["保护任务"].cd_time
    if cd_time then
        config.jobs["保护任务"].active = false
        timer.delete("baohu_cd")
        timer.add("baohu_cd", cd_time, "config.jobs['保护任务'].active = true", "baohu_job", {Enable=true, OneShot=true})
        config.jobs["保护任务"].cd_time = nil
    end
    var.job = nil
    return rc
end

function baohu_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job_p1 ］")
    local rc = baohu_go_huangshan()
    if rc ~= 0 then return rc end
    local l = baohu_ask_echo("job", "ask huangshan nuzi about job",
        "^黄衫女子说道：这位\\S+非我古墓派弟子，岂敢劳烦。$|"..
        "^黄衫女子说道：这位\\S+是李莫愁一脉的高徒，我怎敢差遣。$|"..
        "^黄衫女子说道：你经验不够，还是先去找孙婆婆吧。$|"..
        "^黄衫女子说道：你还在忙着干别的事呢！$|"..
        "^黄衫女子说道：现在没什么要紧的事去作，你去休息吧。$|"..
        "^黄衫女子说道：孙婆婆叫你去抓麻雀练习轻功，你好象还没有去过吧？$|"..
        "^黄衫女子说道：你麻雀抓的还不熟练，再多练习一下去。$|"..
        "^黄衫女子说道：孙婆婆叫你去抓玉蜂，你好像还没有去过吧？$|"..
        "^黄衫女子说道：不是叫你去协助(.+)抵御蒙古武士，你怎么还在这里？$|"..
        "^黄衫女子说道：你刚回来，先下去休息一下吧。$|"..
        "^黄衫女子说道：听说蒙古已经派出一批武士准备刺杀(.+)的(.+)。$")
    if l == BAOHU_NPC_ABSENT then
        show("\n黄衫女子不在，转入放弃流程", "yellow")
        config.jobs["保护任务"].phase = phase["任务失败"]
        return baohu_job_p4()
    elseif l == nil then
        return -1
    elseif string.match(l[0], "现在没什么要紧的事去作") or string.match(l[0], "你刚回来") then
        baohu_clear_state()
        config.jobs["保护任务"].cd_time = 92
        config.jobs["保护任务"].phase = phase["任务获取"]
        config.jobs["保护任务"].skip_statistics = true
        return 1
    elseif string.match(l[0], "非我古墓派弟子") or
           string.match(l[0], "李莫愁一脉") or
           string.match(l[0], "经验不够") or
           string.match(l[0], "你还在忙着") or
           string.match(l[0], "孙婆婆叫你去抓") or
           string.match(l[0], "不是叫你去协助") or
           string.match(l[0], "麻雀抓的还不熟练") then
        config.jobs["保护任务"].phase = phase["任务失败"]
        return baohu_job_p4()
    elseif string.match(l[0], "听说蒙古已经派出一批武士准备刺杀") then
        local region, protect_name = string.match(l[0], "黄衫女子说道：听说蒙古已经派出一批武士准备刺杀(.+)的(.+)。")
        if not region or not protect_name then
            config.jobs["保护任务"].phase = phase["任务失败"]
            return baohu_job_p4()
        end
        region = region:gsub("\27%[[%d;]*m", "")
        protect_name = protect_name:gsub("\27%[[%d;]*m", "")
        region = region:gsub("^%s*(.-)%s*$", "%1")
        protect_name = protect_name:gsub("^%s*(.-)%s*$", "%1")
        config.jobs["保护任务"].wait_count = 0
        local l2 = wait_line(nil, 30, nil, nil,
            "^黄衫女子说道：目前(.+)正在(.+)附近巡查军情，他对蒙古刺客之事却毫无知晓。$|"..
            "^黄衫女子说道：你速去(.*)一趟保护(.+)周全，千万不能让蒙古武士得手!$")
        if l2 == false then
            return -1
        elseif string.match(l2[0], "附近巡查军情") then
            local _, place = string.match(l2[0], "黄衫女子说道：目前(.+)正在(.+)附近巡查军情")
            local specific_place = place
            if not specific_place then
                config.jobs["保护任务"].phase = phase["任务失败"]
                return baohu_job_p4()
            end
            specific_place = specific_place:gsub("\27%[[%d;]*m", "")
            specific_place = specific_place:gsub("^%s*(.-)%s*$", "%1")
            local combined = region .. specific_place
            local center_rooms = {}
            if parse then
                local parsed = parse(combined)
                if parsed and #parsed > 0 then center_rooms = parsed end
            end
            if #center_rooms == 0 then
                config.jobs["保护任务"].phase = phase["任务失败"]
                return baohu_job_p4()
            end
            map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
            local rooms = {}
            for _, center in ipairs(center_rooms) do
                local range = get_room_id_by_tag("nojob", get_room_id_by_range(4, center), "exclude")
                if range then
                    for _, r in ipairs(range) do
                        if not set.has(rooms, r) then set.append(rooms, r) end
                    end
                end
            end
            if #rooms == 0 then rooms = center_rooms end
            config.jobs["保护任务"].protect_name   = protect_name
            config.jobs["保护任务"].region_name    = region
            config.jobs["保护任务"].specific_place = specific_place
            config.jobs["保护任务"].area_rooms     = rooms
            config.jobs["保护任务"].recheck_rooms  = {}
            config.jobs["保护任务"].room_fails     = {}
            config.jobs["保护任务"].search_count   = 0
            config.jobs["保护任务"].exclude        = {}
            config.jobs["保护任务"].phase          = phase["任务执行"]
            return
        elseif string.match(l2[0], "一趟保护") then
            config.jobs["保护任务"].phase = phase["任务失败"]
            return baohu_job_p4()
        end
    end
    config.jobs["保护任务"].phase = phase["任务失败"]
    return baohu_job_p4()
end

-- 构造本轮搜索候选：保留 area_rooms 完整列表，仅排除连续抓空达上限的房间；
-- search 从候选表尾部弹出，故把抓空待复查房间排在队尾以优先复查
function baohu_search_rooms()
    local job_cfg = config.jobs["保护任务"]
    local fails = job_cfg.room_fails or {}
    local available, recheck = {}, {}
    for _, r in ipairs(job_cfg.area_rooms or {}) do
        if (fails[r] or 0) < MAX_ROOM_FAIL then set.append(available, r) end
    end
    for _, r in ipairs(job_cfg.recheck_rooms or {}) do
        if (fails[r] or 0) < MAX_ROOM_FAIL then set.append(recheck, r) end
    end
    return set.union(set.compl(available, recheck), recheck)
end

function baohu_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job_p2 ］")
    var.baohu_officer_down = nil
    local protect_name = config.jobs["保护任务"].protect_name
    local area_rooms   = config.jobs["保护任务"].area_rooms
    if not protect_name or not area_rooms or #area_rooms == 0 then
        return baohu_job_p4()
    end
    local job_cfg = config.jobs["保护任务"]
    job_cfg.net_retry = job_cfg.net_retry or 0
    local function retry_without_room(room)
        job_cfg.search_count = (job_cfg.search_count or 0) + 1
        if job_cfg.search_count >= MAX_RETRY then return baohu_job_p4() end
        job_cfg.room_fails = job_cfg.room_fails or {}
        job_cfg.room_fails[room] = (job_cfg.room_fails[room] or 0) + 1
        job_cfg.recheck_rooms = job_cfg.recheck_rooms or {}
        if job_cfg.room_fails[room] < MAX_ROOM_FAIL then
            if not set.has(job_cfg.recheck_rooms, room) then
                set.append(job_cfg.recheck_rooms, room)
            end
        else
            for i, r in ipairs(job_cfg.recheck_rooms) do
                if r == room then
                    table.remove(job_cfg.recheck_rooms, i)
                    break
                end
            end
        end
        if #baohu_search_rooms() == 0 then return baohu_job_p4() end
        return baohu_job_p2()
    end
    local pattern = "^\\s+朝廷官员\\s+" .. protect_name .. "\\((.+)\\)"
    local rc, result = search(pattern, baohu_search_rooms())
    if rc == -1 then
        return baohu_job_p4()
    elseif rc ~= 0 then
        config.jobs["保护任务"].search_count = (config.jobs["保护任务"].search_count or 0) + 1
        if config.jobs["保护任务"].search_count >= MAX_RETRY then
            return baohu_job_p4()
        end
        wait(2)
        return baohu_job_p2()
    end
    local exclude = config.jobs["保护任务"].exclude or {}
    local found_room, npc_id
    for room, npcs in pairs(result) do
        for _, npc in ipairs(npcs) do
            local id = npc[1] and string.lower(npc[1])
            if id and not set.has(exclude, id) then
                found_room = room
                npc_id = id
                break
            end
        end
        if found_room then break end
    end
    if not found_room then return baohu_job_p4() end
    config.jobs["保护任务"].officer_id = npc_id
    if env.current.id[1] ~= found_room then
        if go(found_room) ~= 0 then return retry_without_room(found_room) end
    end
    run("look;follow " .. npc_id)
    wait(0.3)
    for attempt = 1, MAX_RETRY do
        automation.idle = false
        if var.baohu_officer_down then
            run("follow none")
            return baohu_job_p4()
        end
        if not baohu_officer_present(protect_name) then
            run("follow none")
            return retry_without_room(found_room)
        end
        local l = baohu_ask_with_retry("ask " .. npc_id .. " about 援助",
            "^" .. protect_name .. "说道：笑话，本官的安全还用你来保护？！$|"..
            "^" .. protect_name .. "说道：哪里来的.*莫不是想行刺本官？！$|"..
            "^这里没有 .+ 这个人。$|"..
            "^但是很显然的，" .. protect_name .. "现在的状况没有办法给你任何答覆。$|"..
            "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
        if l == nil then
            job_cfg.net_retry = job_cfg.net_retry + 1
            if job_cfg.net_retry >= MAX_RETRY then
                show("\n多次网络超时，放弃任务", "red")
                run("follow none")
                return baohu_job_p4()
            end
            show("\n网络超时，正在重试 (" .. job_cfg.net_retry .. "/" .. MAX_RETRY .. ")...", "yellow")
            wait(2)
            run("follow none")
            return baohu_job_p2()
        end
        job_cfg.net_retry = 0
        if string.match(l[0], "这里没有") or string.match(l[0], "现在的状况没有办法给你任何答覆") then
            if var.baohu_officer_down then
                run("follow none")
                return baohu_job_p4()
            end
            run("follow none")
            return retry_without_room(found_room)
        elseif string.match(l[0], "行刺本官") then
            set.append(config.jobs["保护任务"].exclude, npc_id)
            run("follow none")
            return baohu_job_p2()
        elseif string.match(l[0], "笑话，本官的安全") then
            local l2 = wait_line(nil, 40, nil, nil, "^蒙古武士对着"..protect_name.."大吼：狗官！拿命来！$")
            if l2 ~= false then
                local fr = baohu_process_fight(protect_name, npc_id)
                if fr == "network" then 
                    job_cfg.net_retry = job_cfg.net_retry + 1
                    if job_cfg.net_retry >= MAX_RETRY then return baohu_job_p4() end
                    run("follow none")
                    wait(2)
                    return baohu_job_p2()
                end
                if fr == "research" then
                    config.jobs["保护任务"].search_count = (config.jobs["保护任务"].search_count or 0) + 1
                    if config.jobs["保护任务"].search_count >= MAX_RETRY then return baohu_job_p4() end
                    return baohu_job_p2()
                end
                if fr == "success" then return end
                if fr == "fail" then return baohu_job_p4() end
                if fr == "blocked" then
                    show("\n当前位置禁止战斗，准备让官员移动...", "yellow")
                end
            end
            local ls = baohu_ask_with_retry("ask " .. npc_id .. " about 刺客",
                "^" .. protect_name .. "说道：莫非此地会出现刺客？我要好好巡查一下。$|"..
                "^" .. protect_name .. "说道：再大胆的刺客，也不敢行刺本官吧，哈哈。$|"..
                "^这里没有 .+ 这个人。$|"..
                "^但是很显然的，" .. protect_name .. "现在的状况没有办法给你任何答覆。$|"..
                "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
            if ls == nil then
                job_cfg.net_retry = job_cfg.net_retry + 1
                if job_cfg.net_retry >= MAX_RETRY then
                    show("\n多次网络超时，放弃任务", "red")
                    run("follow none")
                    return baohu_job_p4()
                end
                show("\n网络超时，正在重试 (" .. job_cfg.net_retry .. "/" .. MAX_RETRY .. ")...", "yellow")
                wait(2)
                run("follow none")
                return baohu_job_p2()
            end
            job_cfg.net_retry = 0
            if string.match(ls[0], "这里没有") or string.match(ls[0], "现在的状况没有办法给你任何答覆") then
                if var.baohu_officer_down then
                    run("follow none")
                    return baohu_job_p4()
                end
                run("follow none")
                config.jobs["保护任务"].search_count = (config.jobs["保护任务"].search_count or 0) + 1
                if config.jobs["保护任务"].search_count >= MAX_RETRY then return baohu_job_p4() end
                return baohu_job_p2()
            end
            wait(1)
            local fr = baohu_process_fight(protect_name, npc_id, true)
            if fr == "network" then 
                job_cfg.net_retry = job_cfg.net_retry + 1
                if job_cfg.net_retry >= MAX_RETRY then return baohu_job_p4() end
                run("follow none")
                wait(2)
                return baohu_job_p2()
            end
            if fr == "research" then
                config.jobs["保护任务"].search_count = (config.jobs["保护任务"].search_count or 0) + 1
                if config.jobs["保护任务"].search_count >= MAX_RETRY then return baohu_job_p4() end
                return baohu_job_p2()
            end
            if fr == "success" then return end
            if fr == "fail" then return baohu_job_p4() end
            if fr == "blocked" then
                show("\n移动后仍然在禁战区，放弃任务", "red")
                run("follow none")
                return baohu_job_p4()
            end
            if fr == "not_followed" then
                if not baohu_officer_present(protect_name) then
                    run("follow none")
                    config.jobs["保护任务"].search_count = (config.jobs["保护任务"].search_count or 0) + 1
                    if config.jobs["保护任务"].search_count >= MAX_RETRY then return baohu_job_p4() end
                    return baohu_job_p2()
                end
            end
        end
    end
    run("follow none")
    return baohu_job_p4()
end

function baohu_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job_p3 ］")
    local rc = baohu_go_huangshan()
    if rc ~= 0 then return rc end
    for _ = 1, MAX_RETRY do
        local l = wait_line("give jin pai to huangshan nuzi", 30, nil, nil,
            "^你正忙着呢。$|"..
            "^对方不接受这样东西。$|"..
            "^你身上没有这样东西。$|"..
            "^这里没有这个人。$|"..
            "^黄衫女子说道：.+你也辛苦了，下去休息一下吧！$")
        if l == false then
            return -1
        elseif l[0] == "你正忙着呢。" then
            wait(2)
        elseif l[0] == "对方不接受这样东西。" or l[0] == "你身上没有这样东西。" or l[0] == "这里没有这个人。" then
            return baohu_job_p4()
        elseif string.match(l[0], "辛苦了") then
            if recover(config.job_nl) < 0 then return -1 end
            if run_score() < 0 then return -1 end
            feed("full")
            baohu_clear_state()
            config.jobs["保护任务"].phase = phase["任务获取"]
            var.job.statistics.result = "成功"
            config.jobs["保护任务"].cd_time = 92
            return 0
        else
            return baohu_job_p4()
        end
    end
    return baohu_job_p4()
end

function baohu_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_job_p4 ］")
    local rc = baohu_go_huangshan()
    if rc ~= 0 then return rc end
    local l = baohu_ask_echo("放弃", "ask huangshan nuzi about 放弃",
        "^黄衫女子说道：我又没吩咐你去做事，这话从何说起？$|"..
        "^黄衫女子说道：或许.+已遭不测，希望吉人天相，保佑我大汉百姓。$|"..
        "^黄衫女子说道：你先下去休息吧。$")
    if l == BAOHU_NPC_ABSENT then
        show("\n黄衫女子不在，清理状态并冷却 60 秒", "yellow")
        baohu_clear_state()
        config.jobs["保护任务"].cd_time = 60
        config.jobs["保护任务"].phase = phase["任务获取"]
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    elseif l == nil then
        return -1
    end
    local abandoned = string.match(l[0], "已遭不测") or string.match(l[0], "你先下去休息吧")
    baohu_clear_state()
    config.jobs["保护任务"].cd_time = abandoned and 222 or 60
    config.jobs["保护任务"].phase = phase["任务获取"]
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

function baohu_go_huangshan()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ baohu_go_huangshan ］")
    if env.current.id[1] == 2374 then return 0 end
    return go(2374)
end

config.jobs["保护任务"].func  = baohu_job
config.jobs["保护任务"].efunc = enable_baohu_job
config.jobs["保护任务"].dfunc = disable_baohu_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")