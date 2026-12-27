local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}
local MAX_SEARCH_RETRY = 3
local MAX_ROOM_FAIL = 2  -- 同一房间连续抓空上限，保留复查机会同时避免死磕幽灵缓存

config.jobs["寻访任务"] = config.jobs["寻访任务"] or {}

function visit_clear_state()
    config.jobs["寻访任务"].npc_name           = nil
    config.jobs["寻访任务"].dest_area_name     = nil
    config.jobs["寻访任务"].npc_id             = nil
    config.jobs["寻访任务"].search_count       = 0
    config.jobs["寻访任务"].skill_type         = nil
    config.jobs["寻访任务"].area_rooms         = {}
    config.jobs["寻访任务"].recheck_rooms      = {}
    config.jobs["寻访任务"].room_fails         = {}
    config.jobs["寻访任务"].current_room_index = 1
end

if config.jobs["寻访任务"].disabled then
    config.jobs["寻访任务"].active = false
elseif automation.timer["visit_cd"] ~= nil then
    config.jobs["寻访任务"].active = false
    local seconds = math.max(0.001, automation.timer["visit_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["visit_cd"], seconds)
    automation.timer["visit_cd"] = nil
else
    config.jobs["寻访任务"].active = true
end

if config.jobs["寻访任务"].phase and config.jobs["寻访任务"].phase >= 2 then
    config.jobs["寻访任务"].phase = 1
    visit_clear_state()
end

local VALID_PAIRS = {
    ["青云"] = "剑法",
    ["老村长的渡皮"] = "刀法",
    ["铁手"] = "杖法",
    ["猫也会心碎"] = "棒法",
    ["金鱼"] = "斧法",
    ["外星新人"] = "枪法",
    ["发浪"] = "锤法",
    ["我想有个家"] = "拳法",
    ["枫林的夕阳"] = "鞭法",
    ["乡下的旌旌亮"] = "掌法",
    ["泰山东平"] = "棍法",
    ["大猪"] = "指法",
    ["我是霍岩"] = "爪法",
    ["王献之"] = "笔法",
    ["我爱乖乖"] = "手法",
    ["铁钩船长"] = "钩法",
}

function enable_visit_job()
    trigger.delete_group("visit_job")
    local npc_name = config.jobs["寻访任务"].npc_name or ""
    if npc_name == "" then return end

    trigger.add("visit_win_trigger",
        "var.visit_got_win = true; trigger.disable('visit_win_trigger'); run('halt'); if var.fight then var.fight.stop = 0; run('set 中断事件') end",
        "visit_job", {Enable=true}, 99,
        "^" .. npc_name .. "说道：在下这点微末技艺能入.+法眼，那是在下的荣幸。|" ..
        "^" .. npc_name .. "盘膝坐下，举杯相邀，和你一边喝酒一边讨论起武学上的道理，均有相见恨晚之感。$")

    trigger.add("visit_guide_trigger",
        "var.visit_got_guide = true; trigger.disable('visit_guide_trigger')",
        "visit_job", {Enable=true}, 99,
        ".*" .. npc_name .. "拱手说道：“今日与阁下把酒述话，实乃人生快事，怎奈在下尚有事在身，就先告辞了。”")

    trigger.add("visit_expand_trigger",
        "var.visit_got_expand = true; trigger.disable('visit_expand_trigger')",
        "visit_job", {Enable=true}, 99,
        "你与" .. npc_name .. "的讨论大大扩张了你的眼界。$")

    trigger.add("visit_retry_fight_trigger",
        "run('fight ' .. config.jobs['寻访任务'].npc_id)",
        "visit_job", {Enable=true}, 99,
        "^如果你愿意和对方进行比试，请你也对" .. npc_name .. "%((.-)%)下一次 fight 指令。$")

    trigger.add("visit_refuse_fight_trigger",
        "timer.delete('visit_refuse_fight_timer'); timer.add('visit_refuse_fight_timer', 0.3, [[run('fight ' .. config.jobs['寻访任务'].npc_id)]], 'visit_job', {Enable=true, OneShot=true})",
        "visit_job", {Enable=true}, 99,
        "^看起来" .. npc_name .. "并不想跟你较量。$")

    trigger.add("visit_npc_dead_trigger",
        "var.visit_npc_dead = true; " ..
        "trigger.disable('visit_npc_dead_trigger'); " ..
        "trigger.disable('visit_win_trigger'); " ..
        "trigger.disable('visit_guide_trigger'); " ..
        "trigger.disable('visit_expand_trigger'); " ..
        "trigger.disable('visit_retry_fight_trigger'); " ..
        "trigger.disable('visit_refuse_fight_trigger'); " ..
        "if var.fight then var.fight.stop = 0 end",
        "visit_job", {Enable=true}, 99,
        "^" .. npc_name .. "倒在地上，挣扎了几下就死了。$")
end

function disable_visit_job()
    trigger.delete_group("visit_job")
    timer.delete("visit_refuse_fight_timer")
end

function visit_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job ］")
    automation.idle = false
    var.job = var.job or { name = "寻访任务" }
    var.job.statistics = var.job.statistics or { name = "寻访任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["寻访任务"].phase == nil then
        config.jobs["寻访任务"].phase = phase["任务获取"]
    end

    if config.jobs["寻访任务"].phase == phase["任务获取"] then
        local rc = visit_job_p1()
        if rc ~= nil then return visit_job_return(rc) end
    end
    if config.jobs["寻访任务"].phase == phase["任务执行"] then
        local rc = visit_job_p2()
        if rc ~= nil then return visit_job_return(rc) end
    end
    if config.jobs["寻访任务"].phase == phase["任务完成"] then
        return visit_job_return(visit_job_p3())
    end
    if config.jobs["寻访任务"].phase == phase["任务失败"] then
        return visit_job_return(visit_job_p4())
    end
end

function visit_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    disable_visit_job()
    visit_clear_state()
    statistics_append("寻访任务")

    if not config.jobs["寻访任务"].cd_set and not config.jobs["寻访任务"].disabled then
        config.jobs["寻访任务"].active = false
        timer.add("visit_cd", 600, "config.jobs['寻访任务'].active = true", "visit_job", {Enable=true, OneShot=true})
    end
    if config.jobs["寻访任务"].disabled then
        config.jobs["寻访任务"].active = false
    end
    config.jobs["寻访任务"].cd_set = nil

    var.job = nil
    return rc
end

function visit_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job_p1 ］")

    local rc = visit_go_tongtianxiao()
    if rc ~= 0 then return rc end

    local l = wait_line("ask tongtian xiao about 武学名家", 30, nil, nil,
        "^你向通天晓打听有关「武学名家」的消息。$|"..
        "^这里没有 tongtian xiao 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return visit_job_p1()
    elseif l[0] == "这里没有 tongtian xiao 这个人。" then
        return visit_job_p4()
    elseif l[0] == "你向通天晓打听有关「武学名家」的消息。" then
        local skillmaster, profound, areaname
        local got = false
        while not got do
            local msg = wait_line(nil, 10, nil, nil,
                "^通天晓说道：你学艺不精，还是不要好高骛远的比较好。$|"..
                "^通天晓说道：你前不久刚刚寻访过武学名人。$|"..
                "^但是很显然的，通天晓现在的状况没有办法给你任何答覆。$|"..
                "^通天晓说道：(\\S+)乃是(.+)的(\\S+)高手，你如果找到他，必有收获。$")
            if msg == false then
                return -1
            elseif msg[0] == "通天晓说道：你学艺不精，还是不要好高骛远的比较好。" then
                config.jobs["寻访任务"].disabled = true
                config.jobs["寻访任务"].active = false
                return visit_job_p4()
            elseif msg[0] == "通天晓说道：你前不久刚刚寻访过武学名人。" or
                   msg[0] == "但是很显然的，通天晓现在的状况没有办法给你任何答覆。" then
                config.jobs["寻访任务"].active = false
                timer.delete("visit_cd")
                timer.add("visit_cd", 301, "config.jobs['寻访任务'].active = true", "visit_job", {Enable=true, OneShot=true})
                config.jobs["寻访任务"].cd_set = true
                return visit_job_p4()
            elseif string.match(msg[0], "你如果找到他，必有收获") then
                config.jobs["寻访任务"].active = false
                timer.delete("visit_cd")
                timer.add("visit_cd", 601, "config.jobs['寻访任务'].active = true", "visit_job", {Enable=true, OneShot=true})
                config.jobs["寻访任务"].cd_set = true

                skillmaster = msg[1]
                profound = msg[3]
                if not skillmaster or not profound then
                    show("\n解析武学名家信息失败，放弃任务", "red")
                    return visit_job_p4()
                end
                show("\n武学名家：" .. skillmaster .. "，擅长：" .. profound, "yellow")
                local msg1 = wait_line(nil, 10, nil, nil, "^通天晓说道：前不久江湖传闻，他现在正在(.+)一带通过把妹的方式在修行。$")
                if msg1 == false then
                    return -1
                elseif string.match(msg1[0], "一带通过把妹的方式在修行") then
                    areaname = msg1[1]
                    if type(areaname) ~= "string" or areaname == "" then
                        show("\n解析地名失败，放弃任务", "red")
                        return visit_job_p4()
                    end
                    show("\n所在地区域：" .. areaname, "cyan")
                    got = true
                end
            end
        end

        if not skillmaster or not profound or not areaname then
            return visit_job_p4()
        end

        if VALID_PAIRS[skillmaster] ~= profound then
            show("\n无效任务：名家 "..skillmaster.." 不匹配 "..profound.."，放弃", "yellow")
            return visit_job_p4()
        end

        local area_rooms = get_room_ids_by_area(areaname)
        if not area_rooms or #area_rooms == 0 then
            show("\n无法获取区域 '"..areaname.."' 的房间列表，放弃", "yellow")
            return visit_job_p4()
        end

        area_rooms = get_room_id_by_tag("nojob", area_rooms, "exclude")
        if not area_rooms or #area_rooms == 0 then
            show("\n区域 '"..areaname.."' 排除 nojob 后无可用房间，放弃", "yellow")
            return visit_job_p4()
        end
        show("\n区域 "..areaname.." 包含 "..#area_rooms.." 个有效房间（已排除 nojob）", "cyan")

        config.jobs["寻访任务"].npc_name = skillmaster
        config.jobs["寻访任务"].dest_area_name = areaname
        config.jobs["寻访任务"].skill_type = profound
        config.jobs["寻访任务"].search_count = 0
        config.jobs["寻访任务"].area_rooms = area_rooms
        config.jobs["寻访任务"].recheck_rooms = {}
        config.jobs["寻访任务"].room_fails = {}
        config.jobs["寻访任务"].current_room_index = 1
        config.jobs["寻访任务"].phase = phase["任务执行"]
        enable_visit_job()
        return
    end
end

-- 构造本轮搜索候选：保留 area_rooms 完整列表，仅排除连续抓空/确认无关的房间；
-- search 从候选表尾部弹出，故把抓空待复查房间排在队尾以优先复查
function visit_search_rooms()
    local job_cfg = config.jobs["寻访任务"]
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

function visit_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job_p2 ］")

    local npc_name = config.jobs["寻访任务"].npc_name
    local area_rooms = config.jobs["寻访任务"].area_rooms
    if not npc_name or not area_rooms or #area_rooms == 0 then
        show("\n任务信息缺失，放弃", "yellow")
        return visit_job_p4()
    end

    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")

    local function retry_search(reason, room, recheck)
        local job_cfg = config.jobs["寻访任务"]
        job_cfg.search_count = (job_cfg.search_count or 0) + 1
        if job_cfg.search_count >= MAX_SEARCH_RETRY then
            show("\n"..reason.."，已达最大重试次数，放弃任务", "yellow")
            return visit_job_p4()
        end
        if room then
            job_cfg.room_fails = job_cfg.room_fails or {}
            job_cfg.recheck_rooms = job_cfg.recheck_rooms or {}
            -- 确认无关同名 NPC 直接置为上限，本轮不再复查该房间
            job_cfg.room_fails[room] = recheck
                and (job_cfg.room_fails[room] or 0) + 1
                or MAX_ROOM_FAIL
            if recheck and job_cfg.room_fails[room] < MAX_ROOM_FAIL then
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
        end
        if #visit_search_rooms() == 0 then
            show("\n区域内可用房间已耗尽，放弃任务", "yellow")
            return visit_job_p4()
        end
        show("\n"..reason.."，重新搜索（第 "..
             job_cfg.search_count.." 次）", "yellow")
        run("look")
        wait(2)
        return visit_job_p2()
    end

    local pattern = "^\\s+\\S+名家\\s+".. npc_name .."\\((.+)\\)"
    local rc, result = search(pattern, visit_search_rooms())
    if rc == -1 then
        show("search 执行失败", "red")
        return visit_job_p4()
    elseif rc == 0 then
        local rooms_found = table.keys(result)
        local found_room = rooms_found[1]
        local npc_id = result[found_room][1][1]
        if not npc_id or npc_id == "" then
            show("提取 NPC ID 失败", "red")
            return visit_job_p4()
        end
        npc_id = string.lower(npc_id)
        show("\n找到 " .. npc_name .. " ID: " .. npc_id .. " 在房间 " .. found_room, "green")
        config.jobs["寻访任务"].npc_id = npc_id

        if env.current.id[1] ~= found_room then
            local go_rc = go(found_room)
            if go_rc ~= 0 then
                return retry_search("移动到目标房间失败", found_room, true)
            end
        end

        local l
        local player_busy_retry = 0
        repeat
            l = wait_line("ask "..npc_id.." about skill", 30, nil, nil,
                "^这里没有 .+ 这个人。$|"..
                "^但是很显然的，.+现在的状况没有办法给你任何答覆。$|"..
                "^你忙着呢，你等会儿在问话吧。$|"..
                "^对方正忙着呢，你等会儿在问话吧。$|"..
                "^"..npc_name.."说道：让(?:哥|姐)见识一下你的本事。$|"..
                "^"..npc_name.."说道：你我所学不同，请恕(?:哥|姐)无法指导于你。$|"..
                "^"..npc_name.."说道：(?:哥|姐)有要事在身，有事下次再谈$")

            if l == false then
                show("询问技能超时，放弃", "red")
                return visit_job_p4()
            end

            if string.match(l[0], "你忙着呢，") then
                player_busy_retry = player_busy_retry + 1
                if player_busy_retry >= 5 then
                    show("自身持续忙碌，放弃任务", "red")
                    return visit_job_p4()
                end
                show("自身忙碌，2 秒后重试 ask（第 "..player_busy_retry.." 次）", "yellow")
                wait(2)
            end
        until not string.match(l[0], "你忙着呢，")

        local msg = l[0]

        if string.match(msg, "这里没有 ") then
            return retry_search("房间内未找到 "..npc_name, found_room, true)
        end

        if string.match(msg, "没有办法给你任何答覆") or
           string.match(msg, "对方正忙着呢") or
           string.match(msg, "你我所学不同") or
           string.match(msg, "有要事在身") then
            return retry_search(npc_name.." 为无关同名NPC", found_room, false)
        end

        run("follow " .. npc_id)
        local max_attempts = 20
        for attempt = 1, max_attempts do
            show("\n第 "..attempt.." 次战斗尝试...", "yellow")

            var.visit_got_win = false
            var.visit_got_guide = false
            var.visit_got_expand = false
            var.visit_npc_dead = false
            automation.idle = false

            trigger.enable("visit_win_trigger")
            trigger.enable("visit_guide_trigger")
            trigger.enable("visit_expand_trigger")
            trigger.enable("visit_retry_fight_trigger")
            trigger.enable("visit_refuse_fight_trigger")
            trigger.enable("visit_npc_dead_trigger")

            run("fight " .. npc_id)
            local fc = fight()

            if var.visit_npc_dead then
                show("寻访 NPC 被击杀，任务失败", "red")
                return visit_job_p4()
            end

            if var.visit_got_win then
                show("战斗结束，等待教导...", "yellow")
                local timeout = 40
                local start = os.time()
                while os.time() - start < timeout do
                    if var.visit_got_guide and var.visit_got_expand then
                        break
                    end
                    wait(0.5)
                end
                if var.visit_got_guide and var.visit_got_expand then
                    show("教导完成", "green")
                    config.jobs["寻访任务"].phase = phase["任务完成"]
                    return
                else
                    show("教导消息超时（告别或扩张眼界），教导失败", "red")
                    return visit_job_p4()
                end
            else
                if fc == 0 then
                    show("战斗结束但未收到认输，继续尝试", "yellow")
                elseif fc == 2 then
                    show("战斗失败（气血或精力不足）", "red")
                    return visit_job_p4()
                else
                    show("战斗异常，继续尝试", "yellow")
                end
            end
        end

        show("多次战斗后未能完成教导，放弃任务", "red")
        return visit_job_p4()
    end

    config.jobs["寻访任务"].search_count = (config.jobs["寻访任务"].search_count or 0) + 1
    if config.jobs["寻访任务"].search_count >= MAX_SEARCH_RETRY then
        show("\n搜索 " .. npc_name .. " 三次未果，放弃任务", "yellow")
        return visit_job_p4()
    end
    show("\n未找到 " .. npc_name .. "，重新搜索（第 "..config.jobs["寻访任务"].search_count.." 次）", "yellow")
    automation.idle = false
    wait(2)
    return visit_job_p2()
end

function visit_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job_p3 ］")
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    jia_min()
    feed("full")
    config.jobs["寻访任务"].phase = phase["任务获取"]
    visit_clear_state()
    var.job.statistics.result = "成功"
    return 0
end

function visit_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_job_p4 ］")
    jia_min()
    config.jobs["寻访任务"].phase = phase["任务获取"]
    visit_clear_state()
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

function visit_go_tongtianxiao()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ visit_go_tongtianxiao ］")
    local tongtianxiao_room = 983
    if env.current.id[1] == tongtianxiao_room then
        return 0
    end
    return go(tongtianxiao_room)
end

function get_room_ids_by_area(area_name)
    local zone = map_attr.zone[area_name] or area_name
    local all_rooms = table.index(map)
    return get_room_id_by_zones({zone}, all_rooms)
end

config.jobs["寻访任务"].func = visit_job
config.jobs["寻访任务"].efunc = enable_visit_job
config.jobs["寻访任务"].dfunc = disable_visit_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")