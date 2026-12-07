local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["种子任务"] = config.jobs["种子任务"] or {}

-- 冷却计时器处理
if automation.timer["zhongzi_cd"] ~= nil then
    config.jobs["种子任务"].active = false
    local seconds = math.max(0.001, automation.timer["zhongzi_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["zhongzi_cd"], seconds)
    automation.timer["zhongzi_cd"] = nil
else
    config.jobs["种子任务"].active = true
end

-- 初始化配置字段
if config.jobs["种子任务"].phase and config.jobs["种子任务"].phase >= 2 then
    config.jobs["种子任务"].phase = 1
    config.jobs["种子任务"].npc_name = nil
    config.jobs["种子任务"].dest = nil
    config.jobs["种子任务"].dest_room_name = nil
    config.jobs["种子任务"].npc_id = nil
    config.jobs["种子任务"].search_count = 0
    config.jobs["种子任务"].excluded_npcs = {}
end

function enable_zhongzi_job()
    trigger.delete_group("zhongzi_job")
end

function disable_zhongzi_job()
    trigger.delete_group("zhongzi_job")
end

--===========================================================================
-- 主任务函数
function zhongzi_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job ］")
    automation.idle = false
    var.job = var.job or { name = "种子任务" }
    var.job.statistics = var.job.statistics or { name = "种子任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["种子任务"].phase == nil then
        config.jobs["种子任务"].phase = phase["任务获取"]
    end

    if config.jobs["种子任务"].phase == phase["任务获取"] then
        local rc = zhongzi_job_p1()
        if rc ~= nil then return zhongzi_job_return(rc) end
    end
    if config.jobs["种子任务"].phase == phase["任务执行"] then
        local rc = zhongzi_job_p2()
        if rc ~= nil then return zhongzi_job_return(rc) end
    end
    if config.jobs["种子任务"].phase == phase["任务完成"] then
        return zhongzi_job_return(zhongzi_job_p3())
    end
    if config.jobs["种子任务"].phase == phase["任务失败"] then
        return zhongzi_job_return(zhongzi_job_p4())
    end
end

function zhongzi_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("zhongzi_job")
    config.jobs["种子任务"].dest            = nil
    config.jobs["种子任务"].npc_name        = nil
    config.jobs["种子任务"].dest_room_name  = nil
    config.jobs["种子任务"].npc_id          = nil
    config.jobs["种子任务"].search_count    = 0
    config.jobs["种子任务"].excluded_npcs   = {}
    var.job.spare                           = nil
    statistics_append("种子任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["种子任务"] == nil
        and last ~= nil
        and last.name == "种子任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["种子任务"].active = false
            timer.add("zhongzi_cd", 1800, "config.jobs['种子任务'].active = true", "zhongzi_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function zhongzi_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job_p1 ］")

    local rc = zhongzi_go_ban()
    if rc ~= 0 then return rc end

    local l = wait_line("ask ban shuxian about job", 30, nil, nil,
        "^你向班淑娴打听有关「job」的消息。$|"..
        "^这里没有 ban shuxian 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return zhongzi_job_p1()
    elseif l[0] == "这里没有 ban shuxian 这个人。" then
        config.jobs["种子任务"].phase = phase["任务失败"]
        return zhongzi_job_p4()
    elseif l[0] == "你向班淑娴打听有关「job」的消息。" then
        local dest_room
        local got_all = false
        while not got_all do
            local msg = wait_line(nil, 10, nil, nil,
                "^班淑娴说道：近闻在(.+)一带有江湖异士携带着名贵花种，你速往寻找此人，看他是否能为我昆仑瑶圃贡献一二。$|"..
                "^班淑娴说道：你重任在身，还是先完成当前的任务比较好。$|"..
                "^班淑娴说道：这件事已经有人在做了，你认真练习武功才是正事。$|"..
                "^但是很显然的，班淑娴现在的状况没有办法给你任何答覆。$")
            if msg == false then
                return zhongzi_job_p4()
            elseif string.match(msg[0], "近闻在") then
                dest_room = msg[1]
                show("\n目标地点位于：" .. dest_room, "yellow")
                local msg1 = wait_line(nil, 10, nil, nil,
                    "^班淑娴说道：若对方不愿，你也要想法将种子带回，至于你如何获取，概与我昆仑派无干。$")
                if msg1 == false then
                    return zhongzi_job_p4()
                end
                local msg2 = wait_line(nil, 10, nil, nil,
                    "^班淑娴说道：快去吧。$")
                if msg2 == false then
                    return zhongzi_job_p4()
                end
                got_all = true
                break
            elseif msg[0] == "班淑娴说道：你重任在身，还是先完成当前的任务比较好。" or
                   msg[0] == "班淑娴说道：这件事已经有人在做了，你认真练习武功才是正事。" then
                return zhongzi_job_p4()
            elseif msg[0] == "但是很显然的，班淑娴现在的状况没有办法给你任何答覆。" then
                wait(5)
                return zhongzi_job_p1()
            end
        end

        if not dest_room then
            return zhongzi_job_p4()
        end
        config.jobs["种子任务"].dest_room_name = dest_room
        config.jobs["种子任务"].dest           = nil
        config.jobs["种子任务"].search_count   = 0
        config.jobs["种子任务"].excluded_npcs  = {}
        config.jobs["种子任务"].phase          = phase["任务执行"]
        return
    end
end

-- ============ Phase 2 区域构建（参照 ftb_job_get_area） ============
function zhongzi_job_get_area(dest)
    if dest == nil or #dest == 0 then
        return
    end
    config.jobs["种子任务"].dest = { dest[1] }
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
    for _, v in ipairs(dest) do
        local path = get_path(config.jobs["种子任务"].dest[1], v)
        if path and path[v] and path[v].cost > 10 then
            var.job.spare = var.job.spare or {}
            set.append(var.job.spare, v)
        else
            local range = get_room_id_by_range(4, v)
            if range and #range > 0 then
                config.jobs["种子任务"].dest =
                    set.union(config.jobs["种子任务"].dest, range)
            end
        end
    end
    config.jobs["种子任务"].dest =
        get_room_id_by_tag("nojob", config.jobs["种子任务"].dest, "exclude")
end

-- ============ Phase 2: 搜索并战斗 NPC ============
function zhongzi_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job_p2 ］")

    local dest_core = config.jobs["种子任务"].dest_room_name
    if not dest_core then
        show("\n目标地名为空，放弃任务", "yellow")
        return zhongzi_job_p4()
    end

    -- 首次进入或切换备用点时，dest 为空则重新构建
    if config.jobs["种子任务"].dest == nil then
        local center_rooms = {}
        if get_room_id_by_name then
            local ids = get_room_id_by_name(dest_core)
            if ids and #ids > 0 then
                center_rooms = ids
            end
        end
        if #center_rooms == 0 and parse then
            local parsed = parse(dest_core)
            if parsed and #parsed > 0 then
                center_rooms = parsed
            end
        end
        if #center_rooms == 0 then
            show("\n无法解析地名 '" .. dest_core .. "'，放弃任务", "yellow")
            return zhongzi_job_p4()
        end
        zhongzi_job_get_area(center_rooms)
    end

    local rooms = config.jobs["种子任务"].dest or {}
    if #rooms == 0 then
        show("\n无可搜索房间，放弃任务", "yellow")
        return zhongzi_job_p4()
    end

    local found = false
    local npc_name = nil
    local npc_id = nil
    local pattern = "江湖异士%s*(.-)%((.+)%)"
    local excluded = config.jobs["种子任务"].excluded_npcs or {}

    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc < 0 then
            return rc
        elseif rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            for _, obj in ipairs(env.current.objs or {}) do
                local name, id = string.match(obj, pattern)
                if name and id then
                    -- 修改点：保留完整 ID，仅去除首尾空白并转小写
                    local full_id = string.match(id, "^%s*(.-)%s*$")
                    local temp_id = string.lower(full_id)

                    if set.has(excluded, temp_id) then
                        show("\n跳过已排除的 NPC "..name.." ID: "..full_id, "yellow")
                    else
                        npc_name = name
                        npc_id = temp_id
                        config.jobs["种子任务"].npc_id = npc_id
                        config.jobs["种子任务"].npc_name = npc_name
                        show("\n找到 "..npc_name.." ID: "..npc_id, "green")
                        found = true
                        break
                    end
                end
            end
            if found then break end
        end
    end

    if not found then
        config.jobs["种子任务"].search_count = (config.jobs["种子任务"].search_count or 0) + 1
        if config.jobs["种子任务"].search_count >= 3 then
            return zhongzi_job_p4()
        end
        -- 尝试切换到远距离备用点
        if var.job.spare ~= nil and #var.job.spare > 0 then
            local spare = var.job.spare
            var.job.spare = nil
            zhongzi_job_get_area(spare)
        end
        wait(2)
        return zhongzi_job_p2()
    end

    -- 询问 seed 触发战斗对话
    local l = wait_line("ask "..npc_id.." about seed", 30, nil, nil,
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^这里没有 .+ 这个人。$|"..
        "^"..npc_name..".*说道：来吧，打赢我就给你名贵花种子。$|"..
        "^"..npc_name.."对着你翻了翻白眼，说道：你是谁呀？$")
    if l == false then
        return zhongzi_job_p2()
    elseif string.match(l[0], "这里没有") then
        show("\nNPC "..npc_name.." 已离开，重新搜索", "yellow")
        run("look")
        config.jobs["种子任务"].search_count = (config.jobs["种子任务"].search_count or 0) + 1
        if config.jobs["种子任务"].search_count >= 3 then
            show("\n搜索三次未找到"..npc_name.."，放弃任务", "yellow")
            return zhongzi_job_p4()
        end
        return zhongzi_job_p2()
    elseif string.match(l[0], "忙着") then
        wait(2)
        return zhongzi_job_p2()
    elseif string.match(l[0], "你是谁呀") then
        -- 加入排除列表
        if not set.has(excluded, npc_id) then
            set.append(excluded, npc_id)
        end
        config.jobs["种子任务"].excluded_npcs = excluded
        show("\nNPC "..npc_name.." 不是目标，加入排除列表", "yellow")
        return zhongzi_job_p2()
    end

    -- 直接 follow + kill（参照昆仑任务战斗流程）
    run("follow "..npc_id)

    local kill_resp = wait_line("kill "..npc_id, 30, nil, nil,
        "^你对著"..npc_name.."喝道：「.*」$|"..
        "^这里没有这个人。$|"..
        "^你现在正忙着呢。$|"..
        "^这里不准战斗。$")

    if kill_resp == false then
        return zhongzi_job_p2()
    elseif string.match(kill_resp[0], "这里没有这个人") then
        show("\n敌人已消失，重新搜索", "yellow")
        config.jobs["种子任务"].search_count = (config.jobs["种子任务"].search_count or 0) + 1
        if config.jobs["种子任务"].search_count >= 3 then
            show("\n搜索三次未找到"..npc_name.."，放弃任务", "yellow")
            return zhongzi_job_p4()
        end
        return zhongzi_job_p2()
    elseif string.match(kill_resp[0], "你现在正忙着呢") then
        wait(1)
        return zhongzi_job_p2()
    elseif string.match(kill_resp[0], "这里不准战斗") then
        show("\n此地禁止战斗，放弃任务，进入失败处理", "yellow")
        wait(1)
        return zhongzi_job_p4()
    elseif string.match(kill_resp[0], "你对著"..npc_name.."喝道") then
        trigger.delete_group("zhongzi_fight")
        var.zhongzi_win = false
        trigger.add("zhongzi_get_seed", "zhongzi_get_seed()", "zhongzi_fight", {Enable=true}, 99,
            "^只见一粒种子飞了过来，你伸手一接，手中已多了一粒.*$")

        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end

        trigger.disable_group("zhongzi_fight")
        if var.zhongzi_win or fc == 0 then
            show("\n战斗胜利！", "green")
            config.jobs["种子任务"].phase = phase["任务完成"]
            return
        else
            show("\n战斗失败！", "red")
            return zhongzi_job_p4()
        end
    else
        show("\n未知响应，放弃任务", "yellow")
        return zhongzi_job_p4()
    end
end

function zhongzi_get_seed()
    var.zhongzi_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    jia_min()
end

-- ============ Phase 3: 交付任务 ============
function zhongzi_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job_p3 ］")

    local rc = zhongzi_go_ban()
    if rc ~= 0 then return rc end

    local l = wait_line("give seed to ban shuxian", 30, nil, nil,
        "^你给班淑娴一.*种子。$|"..
        "^班淑娴说道：你做的很好，我昆仑瑶圃又增光辉，辛苦了。$|"..
        "^你正忙着呢。$|"..
        "^这里没有这个人。$|"..
        "^你身上没有这样东西。$")
    if l == false then return -1
    elseif l[0] == "你身上没有这样东西。" or l[0] == "这里没有这个人。" then
        return zhongzi_job_p4()
    elseif l[0] == "你正忙着呢。" then
        wait(3)
        wait_no_busy("halt")
        return zhongzi_job_p3()
    else
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["种子任务"].phase          = phase["任务获取"]
        config.jobs["种子任务"].npc_name       = nil
        config.jobs["种子任务"].dest           = nil
        config.jobs["种子任务"].dest_room_name = nil
        config.jobs["种子任务"].npc_id         = nil
        config.jobs["种子任务"].excluded_npcs  = {}
        var.job.spare                          = nil
        var.job.statistics.result = "成功"
        return 0
    end
end

-- ============ Phase 4: 任务失败 ============
function zhongzi_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_job_p4 ］")

    local rc = zhongzi_go_ban()
    if rc ~= 0 then return rc end

    local l = wait_line("ask ban shuxian about 放弃", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^班淑娴说道：你又没有任务在身呀。$|"..
        "^但是很显然的，班淑娴现在的状况没有办法给你任何答覆。$|"..
        "^班淑娴说道：你先下去吧，连这点事情都办不好，枉为我昆仑弟子。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(5)
        return zhongzi_job_p4()
    else
        config.jobs["种子任务"].active = false
        timer.add("zhongzi_cd", 151, "config.jobs['种子任务'].active = true", "zhongzi_job", {Enable=true, OneShot=true})
        config.jobs["种子任务"].phase          = phase["任务获取"]
        config.jobs["种子任务"].npc_name       = nil
        config.jobs["种子任务"].dest           = nil
        config.jobs["种子任务"].dest_room_name = nil
        config.jobs["种子任务"].npc_id         = nil
        config.jobs["种子任务"].search_count   = 0
        config.jobs["种子任务"].excluded_npcs  = {}
        var.job.spare                          = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
    end
    return 1
end

-- ============ 辅助函数 ============
function zhongzi_go_ban()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ zhongzi_go_ban ］")
    if env.current.id[1] ~= 2893 then
        return go(2893)
    else
        return 0
    end
end

-- 注册任务
config.jobs["种子任务"].func = zhongzi_job
config.jobs["种子任务"].efunc = enable_zhongzi_job
config.jobs["种子任务"].dfunc = disable_zhongzi_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")