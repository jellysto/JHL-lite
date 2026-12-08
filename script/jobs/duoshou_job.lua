local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["夺兽任务"] = config.jobs["夺兽任务"] or {}
config.jobs["夺兽任务"].exclude = config.jobs["夺兽任务"].exclude or {}

-- 冷却计时器处理
if automation.timer["duoshou_cd"] ~= nil then
    config.jobs["夺兽任务"].active = false
    local seconds = math.max(0.001, automation.timer["duoshou_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["duoshou_cd"], seconds)
    automation.timer["duoshou_cd"] = nil
else
    config.jobs["夺兽任务"].active = true
end

-- 初始化配置字段
if config.jobs["夺兽任务"].phase and config.jobs["夺兽任务"].phase >= 2 then
    config.jobs["夺兽任务"].phase = 1
    config.jobs["夺兽任务"].dest_room_name = nil
    config.jobs["夺兽任务"].npc_name = nil
    config.jobs["夺兽任务"].npc_id = nil
    config.jobs["夺兽任务"].search_count = 0
end

function enable_duoshou_job()
    trigger.delete_group("duoshou_job")
end

function disable_duoshou_job()
    trigger.delete_group("duoshou_job")
end

-- ============ 战斗胜利回调 ============
function duoshou_win()
    var.duoshou_win = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
    run("leave")
end

--===========================================================================
-- 主任务函数
function duoshou_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job ］")
    automation.idle = false
    var.job = var.job or { name = "夺兽任务" }
    var.job.statistics = var.job.statistics or { name = "夺兽任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["夺兽任务"].phase == nil then
        config.jobs["夺兽任务"].phase = phase["任务获取"]
    end

    if config.jobs["夺兽任务"].phase == phase["任务获取"] then
        local rc = duoshou_job_p1()
        if rc ~= nil then return duoshou_job_return(rc) end
    end
    if config.jobs["夺兽任务"].phase == phase["任务执行"] then
        local rc = duoshou_job_p2()
        if rc ~= nil then return duoshou_job_return(rc) end
    end
    if config.jobs["夺兽任务"].phase == phase["任务完成"] then
        return duoshou_job_return(duoshou_job_p3())
    end
    if config.jobs["夺兽任务"].phase == phase["任务失败"] then
        return duoshou_job_return(duoshou_job_p4())
    end
end

function duoshou_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("duoshou_job")
    config.jobs["夺兽任务"].dest_room_name = nil
    config.jobs["夺兽任务"].npc_name = nil
    config.jobs["夺兽任务"].npc_id = nil
    config.jobs["夺兽任务"].search_count = 0
    -- 清空排除列表
    config.jobs["夺兽任务"].exclude = {}
    statistics_append("夺兽任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["夺兽任务"] == nil
        and last ~= nil
        and last.name == "夺兽任务"
        and last.result == "成功" then
        if last.exp < 10 then
            -- 成功且经验<10时不额外冷却（由服务器控制）
            config.jobs["夺兽任务"].active = false
            timer.add("duoshou_cd", 1800, "config.jobs['夺兽任务'].active = true", "duoshou_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function duoshou_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job_p1 ］")

    local rc = duoshou_go_tanzi()
    if rc ~= 0 then return rc end

    while true do
        local l = wait_line("ask wanshou tanzi about job", 30, nil, nil,
            "^万兽山庄探子对你说道：“你来的正好，我已经打听到了一个偷猎者所在。”$|"..
            "^万兽山庄探子说道：你还是先完成手头的任务吧。$|"..
            "^但是很显然的，万兽山庄探子现在的状况没有办法给你任何答覆。$|"..
            "^万兽山庄探子说道：现在没有什么事情要做，你先去休息吧。$|"..
            "^万兽山庄探子说道：你的任务已经完成了，快回去向大庄主汇报\\(report\\)吧。$|"..
            "^这里没有 .+ 这个人。$|"..
            "^(\\S+)忙着呢，你等会儿在问话吧。$")

        if l == false then return -1
        elseif string.match(l[0], "忙着") then
            if l[1] == "你" then run("halt") end
            wait(1)
        elseif string.match(l[0], "这里没有")  then
            config.jobs["夺兽任务"].active = false
            timer.add("duoshou_cd", 180, "config.jobs['夺兽任务'].active = true", "duoshou_job", {Enable=true, OneShot=true})
            config.jobs["夺兽任务"].phase = phase["任务失败"]
            config.jobs["夺兽任务"].dest_room_name = nil
            config.jobs["夺兽任务"].npc_name = nil
            config.jobs["夺兽任务"].npc_id = nil
            config.jobs["夺兽任务"].search_count = 0
            if var.job.statistics ~= nil then
                var.job.statistics.result = "失败"
            end
            return 1
        elseif string.match(l[0], "你的任务已经完成了")  then
            return duoshou_job_p3()
        elseif l[0] == "万兽山庄探子说道：你还是先完成手头的任务吧。" then
            return duoshou_job_p4()
        elseif l[0] == "万兽山庄探子说道：现在没有什么事情要做，你先去休息吧。" or
               l[0] == "但是很显然的，万兽山庄探子现在的状况没有办法给你任何答覆。" then
            wait(5)
        elseif l[0] == "万兽山庄探子对你说道：“你来的正好，我已经打听到了一个偷猎者所在。”" then
            local loc = wait_line(nil, 10, nil, nil,
                "^他正在(.+)一带，你快去把幼兽抢回来。$")
            if loc == false then return -1 end
            local dest_room = loc[1]
            show("\n目标地点：" .. dest_room, "yellow")
            config.jobs["夺兽任务"].dest_room_name = dest_room
            config.jobs["夺兽任务"].search_count = 0
            config.jobs["夺兽任务"].phase = phase["任务执行"]
            return
        end
    end
end

-- ============ Phase 2: 搜索偷猎者并战斗（修改部分） ============
function duoshou_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job_p2 ］")

    local dest_core = config.jobs["夺兽任务"].dest_room_name
    local center_rooms = {}

    if not dest_core then
        show("\n目标地名为空，放弃任务", "yellow")
        return duoshou_job_p4()
    end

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
        return duoshou_job_p4()
    end

    -- 构建搜索范围前先调整地图：切断跨区域跳跃边（门派接引、丐帮密道等），
    -- 避免 get_room_id_by_range 把范围扩散到门派内部或密道/渡口之外。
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

    local pattern = "%S+偷猎者 (%S+)%((.+)%)"
    local found = false
    local npc_name, npc_id

    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            for _, obj in ipairs(env.current.objs or {}) do
                local name, id = string.match(obj, pattern)
                if name and id then
                    -- 检查是否在排除列表中
                    if set.has(config.jobs["夺兽任务"].exclude, string.lower(id)) then
                        show("\n跳过已排除的偷猎者: "..name.." ("..id..")", "yellow")
                    else
                        npc_name = name
                        npc_id = string.lower(id)
                        config.jobs["夺兽任务"].npc_name = npc_name
                        config.jobs["夺兽任务"].npc_id = npc_id
                        show("\n找到偷猎者: "..npc_name.." ("..npc_id..")", "green")
                        found = true
                        break
                    end
                end
            end
            if found then break end
        end
    end

    if not found then
        config.jobs["夺兽任务"].search_count = (config.jobs["夺兽任务"].search_count or 0) + 1
        if config.jobs["夺兽任务"].search_count >= 3 then
            show("\n搜索三次未找到偷猎者，放弃任务", "yellow")
            return duoshou_job_p4()
        end
        wait(2)
        return duoshou_job_p2()
    end

    local l = wait_line("ask "..npc_id.." about hunter", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^"..npc_name.."说道：\\S+居然追大爷我追到天涯海角来了，你到底想怎么样？$|"..
        "^"..npc_name.."说道：我又不认识你，你问这个干嘛？")
    if l == false then
        return duoshou_job_p2()
    elseif string.match(l[0], "这里没有") then
        show("\n偷猎者已离开，重新搜索", "yellow")
        run("look")
        config.jobs["夺兽任务"].search_count = (config.jobs["夺兽任务"].search_count or 0) + 1
        if config.jobs["夺兽任务"].search_count >= 3 then
            show("\n搜索三次未找到偷猎者，放弃任务", "yellow")
            return duoshou_job_p4()
        end
        return duoshou_job_p2()
    elseif l[0] == "你忙着呢，你等会儿在问话吧。" then
        show("\n偷猎者或玩家忙碌，等待后重新搜索", "yellow")
        wait(2)
        config.jobs["夺兽任务"].search_count = (config.jobs["夺兽任务"].search_count or 0) + 1
        if config.jobs["夺兽任务"].search_count >= 3 then
            show("\n连续多次忙碌，放弃任务", "yellow")
            return duoshou_job_p4()
        end
        return duoshou_job_p2()
    elseif l[0] == "对方正忙着呢，你等会儿在问话吧。" then
        show("\n偷猎者正忙着，等待后重新对话", "yellow")
        wait(2)
        config.jobs["夺兽任务"].search_count = (config.jobs["夺兽任务"].search_count or 0) + 1
        if config.jobs["夺兽任务"].search_count >= 3 then
            show("\n偷猎者连续忙碌，放弃任务", "yellow")
            return duoshou_job_p4()
        end
        return duoshou_job_p2()
    elseif string.match(l[0], "居然追大爷我追到天涯海角来了") then
        if prepare_skills() < 0 then
            return -1
        end
        if wield(config.fight["夺兽任务"].weapon or config.fight["通用"].weapon) < 0 then
            return -1
        end

        run("howl;follow "..npc_id)
        local kill_cmd = "kill "..npc_id
        local kill_resp = wait_line(kill_cmd, 30, nil, nil,
            "^你对著"..npc_name.."喝道：「.*」$|"..
            "^这里没有这个人。$|"..
            "^你现在正忙着呢。$|"..
            "^这里不准战斗。$")
        if kill_resp == false then
            return -1
        elseif string.match(kill_resp[0], "这里没有这个人") then
            show("\n偷猎者已消失，重新搜索", "yellow")
            return duoshou_job_p2()
        elseif string.match(kill_resp[0], "你现在正忙着呢") then
            wait(0.5)
            return duoshou_job_p2()
        elseif string.match(kill_resp[0], "这里不准战斗") then
            show("\n该地点禁止战斗，放弃任务", "yellow")
            return duoshou_job_p4()
        elseif string.match(kill_resp[0], "你对著"..npc_name.."喝道") then
            trigger.delete_group("duoshou_fight")
            var.duoshou_win = false
            trigger.add("duoshou_win", "duoshou_win()", "duoshou_fight", {Enable=true}, 99,
                "^你的任务已经完成了，快回去汇报\\(report\\)吧。$")
            run("attack "..npc_id)
            local fc = fight()
            if fc == 0 then
                wait(1)
                wait_no_busy("halt")
                recover(config.job_nl)
            end

            trigger.disable_group("duoshou_fight")
            if var.duoshou_win or fc == 0 then
                show("\n夺兽成功！", "green")
                config.jobs["夺兽任务"].phase = phase["任务完成"]
                return
            else
                show("\n夺兽失败！", "red")
                return duoshou_job_p4()
            end
        else
            show("\n未知响应，放弃任务", "yellow")
            return duoshou_job_p4()
        end
    elseif string.match(l[0], "我又不认识你") then
        -- 偷猎者否认，加入排除列表，重新搜索
        set.append(config.jobs["夺兽任务"].exclude, npc_id)
        show("\n偷猎者否认，排除 "..npc_name.." ("..npc_id..")，继续搜索", "yellow")
        return duoshou_job_p2()
    else
        show("\n偷猎者反应异常，放弃任务", "yellow")
        return duoshou_job_p4()
    end
    -- ====== 修改结束 ======
end

-- ============ Phase 3: 交付任务 ============
function duoshou_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job_p3 ］")

    if env.current.id[1] ~= 2734 then
        local rc = go(2734)
        if rc ~= 0 then return rc end
    end

    local l = wait_line("report", 30, nil, nil,
        "^史伯威对着你鼓起掌来，干得好。$|"..
        "^你工作还没有完成就来汇报，我看你应该把自己给动物们当口粮才对。$|"..
        "^什么\\?$|"..
        "^你正忙着呢。$")
    if l == false then return -1
    elseif l[0] == "你工作还没有完成就来汇报，我看你应该把自己给动物们当口粮才对。" or l[0] == "什么?" then
        show("\n交付失败，可能任务已失效，进入放弃流程", "yellow")
        return duoshou_job_p4()
    elseif l[0] == "你正忙着呢。" then
        wait(3)
        wait_no_busy("halt")
        return duoshou_job_p3()
    else
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["夺兽任务"].phase = phase["任务获取"]
        config.jobs["夺兽任务"].dest_room_name = nil
        config.jobs["夺兽任务"].npc_name = nil
        config.jobs["夺兽任务"].npc_id = nil
        config.jobs["夺兽任务"].search_count = 0
        var.job.statistics.result = "成功"
        return 0
    end
end

-- ============ Phase 4: 任务失败 ============
function duoshou_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_job_p4 ］")

    local rc = duoshou_go_tanzi()
    if rc ~= 0 then return rc end

    local l = wait_line("ask wanshou tanzi about fangqi", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^万兽山庄探子说道：你又没有任务在身，放弃什么？$|"..
        "^但是很显然的，万兽山庄探子现在的状况没有办法给你任何答覆。$|"..
        "^万兽山庄探子说道：你怎么能如此辜负庄主的期望。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(3)
        return duoshou_job_p4()
    else
        config.jobs["夺兽任务"].active = false
        timer.add("duoshou_cd", 31, "config.jobs['夺兽任务'].active = true", "duoshou_job", {Enable=true, OneShot=true})
        config.jobs["夺兽任务"].phase = phase["任务获取"]
        config.jobs["夺兽任务"].dest_room_name = nil
        config.jobs["夺兽任务"].npc_name = nil
        config.jobs["夺兽任务"].npc_id = nil
        config.jobs["夺兽任务"].search_count = 0
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    end
end

-- ============ 辅助函数 ============
function duoshou_go_tanzi()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duoshou_go_tanzi ］")
    if env.current.id[1] ~= 2713 then
        return go(2713)
    else
        return 0
    end
end

-- 注册任务
config.jobs["夺兽任务"].func = duoshou_job
config.jobs["夺兽任务"].efunc = enable_duoshou_job
config.jobs["夺兽任务"].dfunc = disable_duoshou_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")