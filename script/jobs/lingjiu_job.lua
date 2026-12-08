local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["灵鹫任务"] = config.jobs["灵鹫任务"] or {}

-- 冷却计时器处理
if automation.timer["lingjiu_cd"] ~= nil then
    config.jobs["灵鹫任务"].active = false
    local seconds = math.max(0.001, automation.timer["lingjiu_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["lingjiu_cd"], seconds)
    automation.timer["lingjiu_cd"] = nil
else
    config.jobs["灵鹫任务"].active = true
end

-- 初始化配置字段
if config.jobs["灵鹫任务"].phase and config.jobs["灵鹫任务"].phase >= 2 then
    config.jobs["灵鹫任务"].phase = 1
    config.jobs["灵鹫任务"].npc_name = nil
    config.jobs["灵鹫任务"].dest_room_name = nil
    config.jobs["灵鹫任务"].npc_id = nil
    config.jobs["灵鹫任务"].search_count = 0
end

function enable_lingjiu_job()
    trigger.delete_group("lingjiu_job")
end

function disable_lingjiu_job()
    trigger.delete_group("lingjiu_job")
end

--===========================================================================
-- 主任务函数
function lingjiu_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job ］")
    automation.idle = false
    var.job = var.job or { name = "灵鹫任务" }
    var.job.statistics = var.job.statistics or { name = "灵鹫任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["灵鹫任务"].phase == nil then
        config.jobs["灵鹫任务"].phase = phase["任务获取"]
    end

    if config.jobs["灵鹫任务"].phase == phase["任务获取"] then
        local rc = lingjiu_job_p1()
        if rc ~= nil then return lingjiu_job_return(rc) end
    end
    if config.jobs["灵鹫任务"].phase == phase["任务执行"] then
        local rc = lingjiu_job_p2()
        if rc ~= nil then return lingjiu_job_return(rc) end
    end
    if config.jobs["灵鹫任务"].phase == phase["任务完成"] then
        return lingjiu_job_return(lingjiu_job_p3())
    end
    if config.jobs["灵鹫任务"].phase == phase["任务失败"] then
        return lingjiu_job_return(lingjiu_job_p4())
    end
end

function lingjiu_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("lingjiu_job")
    config.jobs["灵鹫任务"].npc_name = nil
    config.jobs["灵鹫任务"].dest_room_name = nil
    config.jobs["灵鹫任务"].npc_id = nil
    config.jobs["灵鹫任务"].search_count = 0
    statistics_append("灵鹫任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["灵鹫任务"] == nil
        and last ~= nil
        and last.name == "灵鹫任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["灵鹫任务"].active = false
            timer.add("lingjiu_cd", 1800, "config.jobs['灵鹫任务'].active = true", "lingjiu_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function lingjiu_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job_p1 ］")

    local rc = lingjiu_go_tonglao()
    if rc ~= 0 then return rc end

    local l = wait_line("ask tong lao about job", 30, nil, nil,
        "^你向天山童姥打听有关「job」的消息。$|"..
        "^这里没有 tong lao 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return lingjiu_job_p1()
    elseif l[0] == "这里没有 tong lao 这个人。" then
        config.jobs["灵鹫任务"].phase = phase["任务失败"]
        return lingjiu_job_p4()
    elseif l[0] == "你向天山童姥打听有关「job」的消息。" then
        local npc_name, dest_room
        local got_all = false
        while not got_all do
            -- 匹配“一带的”后面的连续非空白字符作为地名（前面可能有区域名也可能无）
            local msg = wait_line(nil, 10, nil, nil,
                "^天山童姥说道：听说最近.+一带的(\\S+)大出风头。$|"..        -- 始终存在“一带的”
                "^天山童姥说道：你还没有完成我给你的工作，又来问什么？$|"..
                "^天山童姥说道：你刚回来不久，应该下去休息一下了，不累的话，练功打坐也成。$|"..
                "^但是很显然的，天山童姥现在的状况没有办法给你任何答覆。$|"..
                "^天山童姥说道：前次的任务都没完成还有脸来讨要新任务，给我快快滚了出去。$")
            if msg == false then
                return lingjiu_job_p4()
            elseif string.match(msg[0], "听说最近") then
                dest_room = msg[1]   -- 直接得到核心地名（如“玉门”或“缥缈峰山脚”）
                show("\n目标地点位于：" .. dest_room, "yellow")
                local msg1 = wait_line(nil, 10, nil, nil,"^天山童姥说道：你去把(\\S+)收服，编入三十六洞七十二岛之下！$")
                if msg1 == false then
                    return lingjiu_job_p4()
                end
                if string.match(msg1[0], "你去把") then
                    npc_name = msg1[1]
                    show("\n目标中文名字：" .. npc_name, "cyan")
                    local msg2 = wait_line(nil, 10, nil, nil,"^天山童姥说道：快去！！$")
                    if msg2 == false then
                        return lingjiu_job_p4()
                    end
                    if string.match(msg2[0], "天山童姥说道：快去！！") then
                        got_all = true
                        break
                    end
                end
            elseif msg[0] == "天山童姥说道：你还没有完成我给你的工作，又来问什么？" or 
                   msg[0] == "天山童姥说道：前次的任务都没完成还有脸来讨要新任务，给我快快滚了出去。" then
                return lingjiu_job_p4()
            elseif msg[0] == "天山童姥说道：你刚回来不久，应该下去休息一下了，不累的话，练功打坐也成。" or 
                   msg[0] == "但是很显然的，天山童姥现在的状况没有办法给你任何答覆。" then
                wait(5)
                return lingjiu_job_p1()
            end
        end

        if not npc_name or not dest_room then
            return lingjiu_job_p4()
        end
        config.jobs["灵鹫任务"].npc_name = npc_name
        config.jobs["灵鹫任务"].dest_room_name = dest_room
        config.jobs["灵鹫任务"].search_count = 0
        config.jobs["灵鹫任务"].phase = phase["任务执行"]
        return
    end
end

-- ============ Phase 2: 搜索并收服 NPC ============
function lingjiu_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job_p2 ］")

    local dest_core = config.jobs["灵鹫任务"].dest_room_name
    local center_rooms = {}

    -- 第一步：检查目标地名是否存在
    if not dest_core then
        show("\n目标地名为空，放弃任务", "yellow")
        return lingjiu_job_p4()
    end

    -- 第二步：尝试通过房间名称直接获取 ID（优先），直接使用整个列表
    if get_room_id_by_name then
        local ids = get_room_id_by_name(dest_core)
        if ids and #ids > 0 then
            center_rooms = ids
        end
    end

    -- 第三步：如果上面未得到结果，尝试使用 parse 解析（同样直接使用列表）
    if #center_rooms == 0 and parse then
        local parsed = parse(dest_core)
        if parsed and #parsed > 0 then
            center_rooms = parsed
        end
    end

    -- 第四步：若仍无法解析，放弃任务
    if #center_rooms == 0 then
        show("\n无法解析地名 '" .. dest_core .. "'，放弃任务", "yellow")
        return lingjiu_job_p4()
    end

    -- 收集中心房间 4 步范围内的房间（去重）
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
    local rooms = {}
    for _, center in ipairs(center_rooms) do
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
        rooms = center_rooms
    end

    local npc_name = config.jobs["灵鹫任务"].npc_name
    local found = false
    local pattern = "三十六洞七十二岛走卒「.-」(%S+)%((.+)%)"
    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            for _, obj in ipairs(env.current.objs or {}) do
                local name, id = string.match(obj, pattern)
                if name and name == npc_name then
                    local npc_id = string.lower(id)
                    config.jobs["灵鹫任务"].npc_id = npc_id
                    show("\n找到 "..npc_name.." ID: "..npc_id, "green")
                    found = true
                    break
                end
            end
            if found then break end
        end
    end

    if not found then
        config.jobs["灵鹫任务"].search_count = (config.jobs["灵鹫任务"].search_count or 0) + 1
        if config.jobs["灵鹫任务"].search_count >= 3 then
            return lingjiu_job_p4()
        end
        wait(2)
        return lingjiu_job_p2()
    end

    -- 收服 NPC
    -- 提前设置战斗胜利触发器，防止 ask 触发战斗后胜利消息早于触发器出现
    local npc_id = config.jobs["灵鹫任务"].npc_id
    trigger.delete_group("lingjiu_fight")
    var.lingjiu_win = false
    trigger.add("lingjiu_give_xiangshu", "lingjiu_give_xiangshu()", "lingjiu_fight", {Enable=true}, 99,
        "^"..npc_name.."当下拟了一份降书双手呈上，交给了你！$")
    local l = wait_line("look;ask "..npc_id.." about 归顺", 30, nil, nil,
        "^你向"..npc_name.."打听有关「归顺」的消息。$|"..
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^这里没有 .+ 这个人。$")
    if l == false then 
        trigger.delete_group("lingjiu_fight")
        return lingjiu_job_p2()
    elseif l[0] == "你忙着呢，你等会儿在问话吧。" or 
           l[0] == "对方正忙着呢，你等会儿在问话吧。" then
        trigger.delete_group("lingjiu_fight")
        wait(2)
        return lingjiu_job_p2()
    elseif string.match(l[0], "这里没有") then
        trigger.delete_group("lingjiu_fight")
        show("\nNPC "..npc_name.." 已离开，重新搜索", "yellow")
        run("look")
        config.jobs["灵鹫任务"].search_count = (config.jobs["灵鹫任务"].search_count or 0) + 1
        if config.jobs["灵鹫任务"].search_count >= 3 then
            show("\n搜索三次未找到"..npc_name.."，放弃任务", "yellow")
            return lingjiu_job_p4()
        end
        show("\nNPC "..npc_name.." 确实不在，重新搜索", "yellow")
        return lingjiu_job_p2()
    elseif string.match(l[0], "打听有关「归顺」的消息") then
        -- 已确认进入战斗，触发器已在前面设置好
        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end
        trigger.disable_group("lingjiu_fight")
        if var.lingjiu_win or fc == 0 then
            show("\n收服成功！", "green")
            config.jobs["灵鹫任务"].phase = phase["任务完成"]
            return
        else
            show("\n收服失败！", "red")
            return lingjiu_job_p4()
        end
    else
        trigger.delete_group("lingjiu_fight")
        show("\n未知响应，放弃任务", "yellow")
        return lingjiu_job_p4()
    end
end

function lingjiu_give_xiangshu()
    var.lingjiu_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    jia_min()
end

-- ============ Phase 3: 交付任务 ============
function lingjiu_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job_p3 ］")

    local rc = lingjiu_go_tonglao()
    if rc ~= 0 then return rc end

    local l = wait_line("give xiang shu to tong lao", 30, nil, nil,
        "^你给天山童姥一封降书。$|"..
        "^天山童姥说道：很好！这帮乌合之众纳入我灵鹫宫管辖，还多需时日加以调教！$|"..
        "^你正忙着呢。$|"..
        "^这里没有这个人。$|"..
        "^你身上没有这样东西。$")
    if l == false then return -1
    elseif l[0] == "你身上没有这样东西。" or l[0] == "这里没有这个人。" then
        return lingjiu_job_p4()
    elseif l[0] == "你正忙着呢。" then
        wait(3)
        wait_no_busy("halt")
        return lingjiu_job_p3()
    else
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["灵鹫任务"].phase = phase["任务获取"]
        config.jobs["灵鹫任务"].npc_name = nil
        config.jobs["灵鹫任务"].dest_room_name = nil
        config.jobs["灵鹫任务"].npc_id = nil
        var.job.statistics.result = "成功"
        return 0
    end
end

-- ============ Phase 4: 任务失败 ============
function lingjiu_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_job_p4 ］")

    local rc = lingjiu_go_tonglao()
    if rc ~= 0 then return rc end

    local l = wait_line("ask tong lao about 放弃", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^天山童姥说道：我又没吩咐你去做事，这话从何说起？$|"..
        "^但是很显然的，天山童姥现在的状况没有办法给你任何答覆。$|"..
        "^天山童姥说道：哼，看你也完不成我的任务。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then 
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(5)
        return lingjiu_job_p4()
    else
        config.jobs["灵鹫任务"].active = false
        timer.add("lingjiu_cd", 200, "config.jobs['灵鹫任务'].active = true", "lingjiu_job", {Enable=true, OneShot=true})
        config.jobs["灵鹫任务"].phase = phase["任务获取"]
        config.jobs["灵鹫任务"].npc_name = nil
        config.jobs["灵鹫任务"].dest_room_name = nil
        config.jobs["灵鹫任务"].npc_id = nil
        config.jobs["灵鹫任务"].search_count = 0
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
    end
    return 1
end

-- ============ 辅助函数 ============
function lingjiu_go_tonglao()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ lingjiu_go_tonglao ］")
    if env.current.id[1] ~= 2171 then
        return go(2171)
    else
        return 0
    end
end

-- 注册任务
config.jobs["灵鹫任务"].func = lingjiu_job
config.jobs["灵鹫任务"].efunc = enable_lingjiu_job
config.jobs["灵鹫任务"].dfunc = disable_lingjiu_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")