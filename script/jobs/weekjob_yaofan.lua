local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["要犯任务"] = config.jobs["要犯任务"] or {}

-- 冷却计时器处理
if automation.timer["yaofan_cd"] ~= nil then
    config.jobs["要犯任务"].active = false
    local seconds = math.max(0.001, automation.timer["yaofan_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["yaofan_cd"], seconds)
    automation.timer["yaofan_cd"] = nil
else
    config.jobs["要犯任务"].active = true
end

-- 初始化配置字段（删除 attempts 相关）
if config.jobs["要犯任务"].phase and config.jobs["要犯任务"].phase >= 2 then
    config.jobs["要犯任务"].phase = 1
    config.jobs["要犯任务"].xianren_name = nil
    config.jobs["要犯任务"].xianren_id = nil
    config.jobs["要犯任务"].week_limit = false
end

function enable_yaofan_job()
end

function disable_yaofan_job()
end

-- ============ 战斗胜利回调 ============
function yaofan_win()
    var.yaofan_win = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
end

-- ============================================================================
-- 辅助函数：提取对象字符串中的英文ID（格式：中文名 (英文ID)），并转为小写
function extract_id_from_obj(obj_str, target_name)
    local pattern = target_name .. "%s*%(([^)]+)%)"
    local id = string.match(obj_str, pattern)
    if id then
        return string.lower(id)
    end
    return nil
end

-- ============================================================================
-- 统一放弃当前要犯任务（向吴天德 ask fangqi）
-- 返回值：0 匹配到响应（含拒绝），1 超时
function yaofan_abandon_task()
    local resp = wait_line("ask wu tiande about fangqi", 5, nil, nil,
        "^吴天德一脚正好踢中你的屁股！$|" ..
        "^吴天德说道：你又没有公务在身，放弃什么？$|" ..
        "^吴天德说道：你个不争气的家伙，事关重大，你如此轻率，莫非你和要犯私下有联系不成。$")
    if resp == false then
        return 1   -- 超时
    else
        return 0   -- 匹配到任一响应
    end
end

-- ============================================================================
-- 主任务函数（修改：失败时重试，不结束任务）
function yaofan_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job ］")
    automation.idle = false
    var.job = var.job or { name = "要犯任务" }
    var.job.statistics = var.job.statistics or { name = "要犯任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["要犯任务"].phase == nil then
        config.jobs["要犯任务"].phase = phase["任务获取"]
    end

    if config.jobs["要犯任务"].phase == phase["任务获取"] then
        local rc = yaofan_job_p1()
        if rc ~= nil then return yaofan_job_return(rc) end
    end
    if config.jobs["要犯任务"].phase == phase["任务执行"] then
        local rc = yaofan_job_p2()
        if rc ~= nil then return yaofan_job_return(rc) end
    end
    if config.jobs["要犯任务"].phase == phase["任务完成"] then
        return yaofan_job_return(yaofan_job_p3())
    end
    if config.jobs["要犯任务"].phase == phase["任务失败"] then
        local rc = yaofan_job_p4()
        if rc == nil then
            -- 重试：返回 nil，让主循环继续调用 yaofan_job
            return nil
        else
            -- 周上限等情况才结束任务
            return yaofan_job_return(rc)
        end
    end
end

function yaofan_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job_return ］参数：rc = " .. tostring(rc))
    if var.job == nil then return rc end
    -- 重置任务状态（不再重置 attempts）
    config.jobs["要犯任务"].xianren_name = nil
    config.jobs["要犯任务"].xianren_id = nil

    -- 检查是否为周上限
    if config.jobs["要犯任务"].week_limit then
        config.jobs["要犯任务"].week_limit = false
        var.job.statistics.result = "失败"
        var.job = nil
        return rc
    end

    -- 正常情况：记录统计
    statistics_append("要犯任务")
    var.job = nil
    return rc
end

-- ============================================================================
-- Phase 1: 任务获取（移除 attempts，无限重试）
function yaofan_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job_p1 ］")

    if env.current.id[1] ~= 2147 then
        local rc = go(2147)
        if rc ~= 0 then return rc end
    end

    -- 确保累计计数器存在
    config.jobs["要犯任务"].week_limit_hit_count = config.jobs["要犯任务"].week_limit_hit_count or 0

    while true do
        local l = wait_line("ask wu tiande about job", 3, nil, nil,
            "^吴天德偷偷的告诉你：“此刀乃是信物，你带着它去寻找在(\\S+)的(\\S+)!$|" ..
            "^这里没有 .+ 这个人。$|" ..
            "^(\\S+)忙着呢，你等会儿在问话吧。$|" ..
            "^吴天德说道：你还没有去找线民吗？$|" ..
            "^吴天德说道：奸细你杀了吗？$|" ..
            "^吴天德说道：你本周已经缉拿了多名绿林匪徒了，该休息休息了！$")

        if l == false then
            wait(2)
        elseif string.match(l[0], "这里没有") then
            show("\n吴天德不在，放弃任务", "yellow")
            return yaofan_job_p4()   -- 失败后重试（p4 返回 nil）
        elseif string.match(l[0], "忙着") then
            if l[1] == "你" then run("halt") end
            wait(2)
        elseif string.match(l[0], "吴天德说道：你还没有去找线民吗？") or string.match(l[0], "吴天德说道：奸细你杀了吗？") then
            -- 先放弃当前任务，然后重新获取
            show("\n当前有未完成的任务，先放弃再重新接取", "yellow")
            local rc = yaofan_abandon_task()
            if rc == 0 then wait(1) end
        elseif string.match(l[0], "你本周已经缉拿了多名绿林匪徒了") then
            -- 累计计数（不要求连续）
            config.jobs["要犯任务"].week_limit_hit_count = config.jobs["要犯任务"].week_limit_hit_count + 1
            local hit = config.jobs["要犯任务"].week_limit_hit_count

            if hit >= 3 then
                show(string.format("\n本周要犯任务已达上限（累计%d次），休息一天", hit), "yellow")
                timer.delete("yaofan_cd")
                config.jobs["要犯任务"].active = false
                timer.add("yaofan_cd", 86399, "config.jobs['要犯任务'].active = true", "yaofan_job", { Enable = true, OneShot = true })
                config.jobs["要犯任务"].week_limit = true
                config.jobs["要犯任务"].week_limit_hit_count = 0   -- 触发后清零
                return 1
            else
                show(string.format("\n收到周上限提示（累计第%d次），未达3次，放弃任务重试", hit), "yellow")
                -- 放弃当前任务
                local rc = yaofan_abandon_task()
                if rc == 0 then wait(1) end
                -- 继续循环，保留计数器，允许后续继续累计
            end
        elseif string.match(l[0], "吴天德偷偷的告诉你") then
            local xianren_room = l[1]
            local xianren_name = l[2]
            if xianren_room and xianren_name then
                -- 黑名单检查
                local blacklist_zones = {"南阳", "桃花岛", "灵蛇岛", "神龙岛", "万兽山庄"}
                local is_black = false
                for _, zone in ipairs(blacklist_zones) do
                    if string.find(xianren_room, zone) then
                        is_black = true
                        break
                    end
                end
                if xianren_name == "袁紫衣" or xianren_name == "杨莲亭" then
                    is_black = true
                end
                if is_black then
                    show("\n线人 '" .. xianren_name .. "' 在 '" .. xianren_room .. "' 为黑名单，放弃任务", "yellow")
                    local rc = yaofan_abandon_task()
                    if rc == 0 then wait(1) end
                else
                    -- 检查线人是否存在
                    local npc_rooms = get_room_id_by_npc and get_room_id_by_npc(xianren_name) or {}
                    if #npc_rooms == 0 then
                        show("\n线人NPC '" .. xianren_name .. "' 不存在于地图，放弃任务", "yellow")
                        local rc = yaofan_abandon_task()
                        if rc == 0 then wait(1) end
                    else
                        -- 成功获取任务，重置累计计数（新任务周期开始）
                        config.jobs["要犯任务"].week_limit_hit_count = 0
                        config.jobs["要犯任务"].xianren_name = xianren_name
                        config.jobs["要犯任务"].phase = phase["任务执行"]
                        return
                    end
                end
            end
        end
    end
end

-- ============================================================================
-- Phase 2: 任务执行（找线人 -> 获取犯人信息 -> 击杀犯人）
function yaofan_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job_p2 ］")

    local xianren_name = config.jobs["要犯任务"].xianren_name
    if not xianren_name then
        show("\n线人信息缺失，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    local room_ids = get_room_id_by_npc and get_room_id_by_npc(xianren_name) or {}
    if #room_ids == 0 then
        show("\n无法找到线人 '" .. xianren_name .. "' 的房间，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    local xianren_found = false
    local any_success = false
    for _, rid in ipairs(room_ids) do
        local rc = go(rid)
        if rc < 0 then
            return rc
        elseif rc == 0 then
            any_success = true
            for _, obj in ipairs(env.current.objs or {}) do
                if string.find(obj, xianren_name) then
                    local id = extract_id_from_obj(obj, xianren_name)
                    if id then
                        config.jobs["要犯任务"].xianren_id = id
                        xianren_found = true
                        show(string.format("\n找到线人：%s (%s)", xianren_name, id), "green")
                        break
                    end
                end
            end
            if xianren_found then break end
        end
    end

    -- 如果所有房间都不可达，则放弃并重新获取
    if not any_success then
        show("\n所有线人房间均不可达，放弃任务重新获取", "yellow")
        local rc = yaofan_abandon_task()
        if rc == 0 then wait(2) end
        config.jobs["要犯任务"].phase = phase["任务获取"]
        return nil   -- 返回 nil 让主循环重新执行 p1
    end

    if not xianren_found then
        show("\n在指定房间未找到线人 '" .. xianren_name .. "'，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    local give_cmd = "give knife to " .. config.jobs["要犯任务"].xianren_id
    local give_resp = wait_line(give_cmd, 10, nil, nil,
        "^你以一个非常隐秘的动作把手中的小刀塞给了" .. xianren_name .. "。$|" ..
        "^你身上没有这样东西。$|" ..
        "^这里没有这个人。$")
    if give_resp == false then
        return -1
    elseif string.match(give_resp[0], "身上没有这样东西") or string.match(give_resp[0], "这里没有这个人。") then
        show("\n无法给予小刀，可能线人已离开或小刀丢失，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    local hint = wait_line(nil, 15, nil, nil,
        "^" .. xianren_name .. "给了你一个隐晦的提示，你明白了，犯人是(\\S+)，正在(\\S+)一带活动。$")
    if hint == false then
        show("\n线人未给出提示，放弃任务", "yellow")
        return yaofan_job_p4()
    end
    local fanren_name, fanren_room = hint[1], hint[2]
    if not fanren_name or not fanren_room then
        show("\n无法解析犯人信息，放弃任务", "yellow")
        return yaofan_job_p4()
    end
    show(string.format("\n获取犯人信息：%s 在 %s", fanren_name, fanren_room), "green")

    local target_room_ids = get_room_id_by_name and get_room_id_by_name(fanren_room) or {}
    if #target_room_ids == 0 then
        local parsed = parse and parse(fanren_room) or {}
        target_room_ids = parsed
    end
    if #target_room_ids == 0 then
        show("\n无法解析犯人地点 '" .. fanren_room .. "'，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    local search_rooms = {}
    for _, center in ipairs(target_room_ids) do
        local range = get_room_id_by_range and get_room_id_by_range(3, center) or {}
        for _, r in ipairs(range) do
            if not set.has(search_rooms, r) then
                table.insert(search_rooms, r)
            end
        end
    end
    if #search_rooms == 0 then
        search_rooms = target_room_ids
    end

    local fanren_found = false
    local fanren_id
    for _, rid in ipairs(search_rooms) do
        local rc = go(rid)
        if rc < 0 then
            return rc
        elseif rc == 0 then
            for _, obj in ipairs(env.current.objs or {}) do
                if string.find(obj, fanren_name) then
                    local id = extract_id_from_obj(obj, fanren_name)
                    if id then
                        fanren_id = id
                        fanren_found = true
                        show(string.format("\n找到犯人：%s (%s)", fanren_name, id), "green")
                        break
                    end
                end
            end
            if fanren_found then break end
        end
    end

    if not fanren_found then
        show("\n未找到犯人 '" .. fanren_name .. "'，放弃任务", "yellow")
        return yaofan_job_p4()
    end

    if prepare_skills() < 0 then
        return -1
    end
    if wield(config.fight["要犯任务"].weapon or config.fight["通用"].weapon) ~= 0 then
        return -1
    end

    run("follow " .. fanren_id)
    local kill_cmd = "kill " .. fanren_id
    local kill_resp
    for _ = 1, 10 do
        kill_resp = wait_line(kill_cmd, 10, nil, nil,
            "^你对著" .. fanren_name .. "喝道：「.*」$|" ..
            "^这里没有这个人。$|" ..
            "^你现在正忙着呢。$|" ..
            "^这里不准战斗。$")
        if kill_resp == false or not string.match(kill_resp[0], "你现在正忙着呢") then
            break
        end
        wait(0.5)
    end
    if kill_resp == false then
        return -1
    elseif string.match(kill_resp[0], "这里没有这个人") then
        show("\n犯人已消失，放弃任务", "yellow")
        return yaofan_job_p4()
    elseif string.match(kill_resp[0], "你现在正忙着呢") then
        show("\n持续忙碌，放弃任务", "yellow")
        return yaofan_job_p4()
    elseif string.match(kill_resp[0], "这里不准战斗") then
        show("\n该地点禁止战斗，放弃任务", "yellow")
        return yaofan_job_p4()
    elseif string.match(kill_resp[0], "你对著" .. fanren_name .. "喝道") then
        trigger.delete_group("yaofan_fight")
        var.yaofan_win = false
        trigger.add("yaofan_win1", "yaofan_win()", "yaofan_fight", { Enable = true }, 99,
            "^轰隆一声，" .. fanren_name .. "拉响了身上的炸药包自爆。$")

        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end

        trigger.disable_group("yaofan_fight")
        if var.yaofan_win or fc == 0 then
            show("\n击杀要犯成功！", "green")
            config.jobs["要犯任务"].phase = phase["任务完成"]
            return
        else
            show("\n击杀要犯失败！", "red")
            return yaofan_job_p4()
        end
    else
        show("\n未知响应，放弃任务", "yellow")
        return yaofan_job_p4()
    end
end

-- ============================================================================
-- Phase 3: 任务完成
function yaofan_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job_p3 ］")
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    config.jobs["要犯任务"].phase = phase["任务获取"]
    var.job.statistics.result = "成功"
    return 0
end

-- ============================================================================
-- Phase 4: 任务失败（无限重试，直接返回 nil）
function yaofan_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yaofan_job_p4 ］")
    if env.current.id[1] ~= 2147 then
        local rc = go(2147)
        if rc ~= 0 then return rc end
    end
    if env.current.id[1] == 2147 then
        local rc = yaofan_abandon_task()
        if rc == 0 then wait(1) end
    end

    -- 重置任务状态（准备重试）
    config.jobs["要犯任务"].phase = phase["任务获取"]
    config.jobs["要犯任务"].xianren_name = nil
    config.jobs["要犯任务"].xianren_id = nil

    -- 无限重试，返回 nil
    return nil
end

-- ============================================================================
-- 注册任务
config.jobs["要犯任务"].func = yaofan_job
config.jobs["要犯任务"].efunc = enable_yaofan_job
config.jobs["要犯任务"].dfunc = disable_yaofan_job

show(string.format("%-.40s%-1s", "加载 " .. string.match(debug.getinfo(1).source, "script/(.*lua)$") .. " ..............................", " 成功"), "chartreuse")