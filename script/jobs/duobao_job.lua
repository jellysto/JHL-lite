local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["夺宝任务"] = config.jobs["夺宝任务"] or {}
config.jobs["夺宝任务"].exclude = config.jobs["夺宝任务"].exclude or {}   -- 新增排除列表

-- 冷却计时器处理
if automation.timer["duobao_cd"] ~= nil then
    config.jobs["夺宝任务"].active = false
    local seconds = math.max(0.001, automation.timer["duobao_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["duobao_cd"], seconds)
    automation.timer["duobao_cd"] = nil
else
    config.jobs["夺宝任务"].active = true
end

-- 初始化配置字段
if config.jobs["夺宝任务"].phase and config.jobs["夺宝任务"].phase >= 2 then
    config.jobs["夺宝任务"].phase = 1
    config.jobs["夺宝任务"].thief_name = nil
    config.jobs["夺宝任务"].dest_room_name = nil
    config.jobs["夺宝任务"].thief_id = nil
    config.jobs["夺宝任务"].search_count = 0
    config.jobs["夺宝任务"].exclude = {}   -- 新增清空排除列表
end

function enable_duobao_job()
    trigger.delete_group("duobao_fight")
end

function disable_duobao_job()
    trigger.delete_group("duobao_fight")
end

--===========================================================================
-- 主任务函数
function duobao_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job ］")
    automation.idle = false
    var.job = var.job or { name = "夺宝任务" }
    var.job.statistics = var.job.statistics or { name = "夺宝任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["夺宝任务"].phase == nil then
        config.jobs["夺宝任务"].phase = phase["任务获取"]
    end

    if config.jobs["夺宝任务"].phase == phase["任务获取"] then
        local rc = duobao_job_p1()
        if rc ~= nil then return duobao_job_return(rc) end
    end
    if config.jobs["夺宝任务"].phase == phase["任务执行"] then
        local rc = duobao_job_p2()
        if rc ~= nil then return duobao_job_return(rc) end
    end
    if config.jobs["夺宝任务"].phase == phase["任务完成"] then
        return duobao_job_return(duobao_job_p3())
    end
    if config.jobs["夺宝任务"].phase == phase["任务失败"] then
        return duobao_job_return(duobao_job_p4())
    end
end

function duobao_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("duobao_fight")
    config.jobs["夺宝任务"].thief_name = nil
    config.jobs["夺宝任务"].dest_room_name = nil
    config.jobs["夺宝任务"].thief_id = nil
    config.jobs["夺宝任务"].search_count = 0
    config.jobs["夺宝任务"].exclude = {}   -- 新增清空排除列表
    statistics_append("夺宝任务")
    map_adjust("门派接引", "启用", "过河", "大圣", "丐帮密道", "启用")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["夺宝任务"] == nil
        and last ~= nil
        and last.name == "夺宝任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["夺宝任务"].active = false
            timer.add("duobao_cd", 1800, "config.jobs['夺宝任务'].active = true", "duobao_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function duobao_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job_p1 ］")

    local rc = duobao_go_zhaixingzi()
    if rc ~= 0 then return rc end

    local l = wait_line("ask zhaixing zi about job", 30, nil, nil,
        "^这里没有 zhaixing zi 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$|"..
        "^但是很显然的，摘星子现在的状况没有办法给你任何答覆。$|"..
        "^摘星子说道：你TMD赶紧给我去把宝贝找回来，不然我杀了你。$|"..
        "^摘星子说道：你太让我失望了，给我滚，别让我再见到你。$|"..
        "^摘星子说道：你来的正好！(\\S+)这个奸细偷走我派宝贝现已逃往(\\S+)一带。$")

    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return duobao_job_p1()
    elseif l[0] == "摘星子说道：你TMD赶紧给我去把宝贝找回来，不然我杀了你。" or
           l[0] == "这里没有 zhaixing zi 这个人。" or 
           l[0] == "但是很显然的，摘星子现在的状况没有办法给你任何答覆。" then
        config.jobs["夺宝任务"].phase = phase["任务失败"]
        return duobao_job_p4()
    elseif l[0] == "摘星子说道：你太让我失望了，给我滚，别让我再见到你。" then
        wait(5)
        return duobao_job_p1()
    elseif string.match(l[0], "你来的正好") then
        -- 从整行二次提取，避免依赖捕获组
        local line = l[0]
        local thief_name, dest_room = string.match(line, "你来的正好！(.-)这个奸细偷走我派宝贝现已逃往(.-)一带。")
        if not thief_name or not dest_room then
            thief_name, dest_room = string.match(line, "你来的正好！(.+)这个奸细偷走我派宝贝现已逃往(.+)一带。")
        end
        if thief_name and dest_room then
            thief_name = thief_name:gsub("^%s*(.-)%s*$", "%1")
            dest_room = dest_room:gsub("^%s*(.-)%s*$", "%1")
            show("\n奸细：" .. thief_name .. "，地点：" .. dest_room, "yellow")
            config.jobs["夺宝任务"].thief_name = thief_name
            config.jobs["夺宝任务"].dest_room_name = dest_room
            config.jobs["夺宝任务"].search_count = 0
            config.jobs["夺宝任务"].exclude = {}   -- 新任务清空排除
            config.jobs["夺宝任务"].phase = phase["任务执行"]
            return
        else
            show("\n无法解析奸细或地点，放弃任务", "red")
            return duobao_job_p4()
        end
    end
end

-- ============ Phase 2: 搜索并击杀奸细 ============
function duobao_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job_p2 ］")

    local dest_core = config.jobs["夺宝任务"].dest_room_name
    local center_rooms = {}

    if not dest_core then
        show("\n目标地名为空，放弃任务", "yellow")
        return duobao_job_p4()
    end

    -- 尝试解析地名（可能包含“杭州”前缀，直接使用核心地名）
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
        return duobao_job_p4()
    end

    -- 构建搜索范围前先调整地图：切断跨区域跳跃边（门派接引、丐帮密道等），
    -- 避免 get_room_id_by_range 把范围扩散到门派内部或密道/渡口之外。
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")

    -- 收集中心房间4步范围内的房间（去重）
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

    local thief_name = config.jobs["夺宝任务"].thief_name
    local exclude = config.jobs["夺宝任务"].exclude or {}
    local found = false
    local pattern = "星宿奸细%s+" .. thief_name .. "%((.+)%)"  -- 匹配对象描述
    for _, room in ipairs(rooms) do
        local rc = go(room, "keep")
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            for _, obj in ipairs(env.current.objs or {}) do
                local id = string.match(obj, pattern)
                if id then
                    local thief_id = string.lower(id)
                    -- 检查是否在排除列表中
                    if set.has(exclude, thief_id) then
                        show("\n跳过已排除的奸细: "..thief_name.." ("..thief_id..")", "yellow")
                        -- 不设置found，继续遍历
                    else
                        config.jobs["夺宝任务"].thief_id = thief_id
                        show("\n找到奸细 " .. thief_name .. " ID: " .. thief_id, "green")
                        found = true
                        break
                    end
                end
            end
            if found then break end
        end
    end

    if not found then
        config.jobs["夺宝任务"].search_count = (config.jobs["夺宝任务"].search_count or 0) + 1
        if config.jobs["夺宝任务"].search_count >= 3 then
            show("\n搜索三次未找到奸细，放弃任务", "yellow")
            return duobao_job_p4()
        end
        wait(2)
        return duobao_job_p2()
    end

    -- 询问并击杀
    local thief_id = config.jobs["夺宝任务"].thief_id
    -- 提前设置战斗胜利触发器，防止 ask 触发战斗后胜利消息早于 kill 出现
    trigger.delete_group("duobao_fight")
    var.duobao_win = false
    trigger.add("duobao_win", "duobao_win_handler()", "duobao_fight", {Enable=true}, 99,
        "^你得意得说道：哼！10两就想打发我，就知道你不止这点，跟老子玩心眼，你还差点，嘿嘿。$")
    run("follow " .. thief_id)
    local l = wait_line("ask " .. thief_id .. " about baobei", 30, nil, nil,
        "^" .. thief_name .. "怒道：你敢骗我！左右是个死，大爷我跟你拼了！$|"..
        "^" .. thief_name .. "对着你翻了翻白眼，说道：你是谁呀？$|"..
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^这里没有 .+ 这个人。$")
    if l == false then 
        trigger.delete_group("duobao_fight")
        return duobao_job_p2()
    elseif l[0] == "你忙着呢，你等会儿在问话吧。" then
        trigger.delete_group("duobao_fight")
        wait(2)
        return duobao_job_p2()
    elseif l[0] == "对方正忙着呢，你等会儿在问话吧。" then
        trigger.delete_group("duobao_fight")
        wait(1)
        return duobao_job_p2()
    elseif string.match(l[0], "这里没有") then
        trigger.delete_group("duobao_fight")
        show("\n奸细已离开，重新搜索", "yellow")
        run("look")
        config.jobs["夺宝任务"].search_count = (config.jobs["夺宝任务"].search_count or 0) + 1
        if config.jobs["夺宝任务"].search_count >= 3 then
            return duobao_job_p4()
        end
        return duobao_job_p2()
    elseif string.match(l[0], "对着你翻了翻白眼，说道：你是谁呀？") then
        trigger.delete_group("duobao_fight")
        set.append(exclude, thief_id)
        run("follow none")
        show("\n奸细否认身份，排除 "..thief_name.." ("..thief_id..")，继续搜索", "yellow")
        return duobao_job_p2()
    elseif string.match(l[0], "左右是个死") then
        local kill_cmd = "kill " .. thief_id
        local kill_resp = wait_line(kill_cmd, 30, nil, nil,
            "^你对著"..thief_name.."喝道：「.*」$|"..
            "^这里没有这个人。$|"..
            "^你现在正忙着呢。$|"..
            "^这里不准战斗。$")
        if kill_resp == false then
            trigger.delete_group("duobao_fight")
            return duobao_job_p4()
        elseif string.match(kill_resp[0], "这里没有这个人") then
            trigger.delete_group("duobao_fight")
            show("\n奸细已消失，重新搜索", "yellow")
            return duobao_job_p2()
        elseif string.match(kill_resp[0], "你现在正忙着呢") then
            -- 可能已经进入战斗，直接继续执行 fight()
        elseif string.match(kill_resp[0], "这里不准战斗") then
            trigger.delete_group("duobao_fight")
            show("\n该地点禁止战斗，放弃任务", "yellow")
            return duobao_job_p4()
        elseif string.match(kill_resp[0], "你对著"..thief_name.."喝道") then
            -- 已确认进入战斗
        else
            trigger.delete_group("duobao_fight")
            show("\n未知响应，放弃任务", "yellow")
            return duobao_job_p4()
        end

        -- 执行战斗
        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end

        trigger.disable_group("duobao_fight")
        if var.duobao_win or fc == 0 then
            show("\n夺宝成功！", "green")
            config.jobs["夺宝任务"].phase = phase["任务完成"]
            return
        else
            show("\n夺宝失败！", "red")
            return duobao_job_p4()
        end
    end
end

function duobao_win_handler()
    var.duobao_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    jia_min()
end

-- ============ Phase 3: 交付任务 ============
function duobao_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job_p3 ］")

    local rc = duobao_go_zhaixingzi()
    if rc ~= 0 then return rc end

    local l = wait_line("give baobei to zhaixing zi", 30, nil, nil,
        "^摘星子拍了拍你的肩膀，然后掏出一两黄金给你。”$|"..
        "^你正忙着呢。$|"..
        "^这里没有这个人。$|"..
        "^你身上没有这样东西。$")
    if l == false then return -1
    elseif l[0] == "你身上没有这样东西。" or l[0] == "这里没有这个人。" then
        return duobao_job_p4()
    elseif l[0] == "你正忙着呢。" then
        wait(3)
        wait_no_busy("halt")
        return duobao_job_p3()
    else
        if string.match(l[0], "摘星子拍了拍你的肩膀") then
            if recover(config.job_nl) < 0 then return -1 end
            if run_score() < 0 then return -1 end
            feed("full")
            config.jobs["夺宝任务"].phase = phase["任务获取"]
            config.jobs["夺宝任务"].thief_name = nil
            config.jobs["夺宝任务"].dest_room_name = nil
            config.jobs["夺宝任务"].thief_id = nil
            config.jobs["夺宝任务"].exclude = {}
            var.job.statistics.result = "成功"
            return 0
        else
            return duobao_job_p4()
        end
    end
end

-- ============ Phase 4: 任务失败 ============
function duobao_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_job_p4 ］")

    local rc = duobao_go_zhaixingzi()
    if rc ~= 0 then return rc end

    local l = wait_line("ask zhaixing zi about 放弃", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^摘星子说道：你又没有任务在身呀。$|"..
        "^但是很显然的，摘星子现在的状况没有办法给你任何答覆。$|"..
        "^摘星子说道：这还差不多，给我滚下去吧，别让我再见到你。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then 
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return duobao_job_p4()
    else
        config.jobs["夺宝任务"].active = false
        timer.add("duobao_cd", 60, "config.jobs['夺宝任务'].active = true", "duobao_job", {Enable=true, OneShot=true})
        config.jobs["夺宝任务"].phase = phase["任务获取"]
        config.jobs["夺宝任务"].thief_name = nil
        config.jobs["夺宝任务"].dest_room_name = nil
        config.jobs["夺宝任务"].thief_id = nil
        config.jobs["夺宝任务"].search_count = 0
        config.jobs["夺宝任务"].exclude = {}
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
    end
    return 1
end

-- ============ 辅助函数 ============
function duobao_go_zhaixingzi()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ duobao_go_zhaixingzi ］")
    if env.current.id[1] ~= 2198 then
        return go(2198, "keep")
    else
        return 0
    end
end

-- 注册任务
config.jobs["夺宝任务"].func = duobao_job
config.jobs["夺宝任务"].efunc = enable_duobao_job
config.jobs["夺宝任务"].dfunc = disable_duobao_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")