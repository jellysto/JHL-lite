local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["美女任务"] = config.jobs["美女任务"] or {}

-- 冷却计时器处理
if automation.timer["girl_cd"] ~= nil then
    config.jobs["美女任务"].active = false
    local seconds = math.max(0.001, automation.timer["girl_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["girl_cd"], seconds)
    automation.timer["girl_cd"] = nil
else
    config.jobs["美女任务"].active = true
end

-- 初始化
if config.jobs["美女任务"].phase and config.jobs["美女任务"].phase >= 2 then
    config.jobs["美女任务"].phase = 1
    config.jobs["美女任务"].npc_name = nil
    config.jobs["美女任务"].npc_id = nil
    config.jobs["美女任务"].dest_desc = nil
    config.jobs["美女任务"].dest_room_ids = nil
    config.jobs["美女任务"].search_count = 0
    config.jobs["美女任务"].carry = false
end

function enable_girl_job() trigger.delete_group("girl_job") end
function disable_girl_job() trigger.delete_group("girl_job") end

-- 晕倒触发器回调
function girl_faint()
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
end

--===========================================================================
function girl_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job ］")
    automation.idle = false
    var.job = var.job or { name = "美女任务" }
    var.job.statistics = var.job.statistics or { name = "美女任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["美女任务"].phase == nil then
        config.jobs["美女任务"].phase = phase["任务获取"]
    end

    if config.jobs["美女任务"].phase == phase["任务获取"] then
        local rc = girl_job_p1()
        if rc ~= nil then return girl_job_return(rc) end
    end
    if config.jobs["美女任务"].phase == phase["任务执行"] then
        local rc = girl_job_p2()
        if rc ~= nil then return girl_job_return(rc) end
    end
    if config.jobs["美女任务"].phase == phase["任务完成"] then
        return girl_job_return(girl_job_p3())
    end
    if config.jobs["美女任务"].phase == phase["任务失败"] then
        return girl_job_return(girl_job_p4())
    end
end

function girl_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("girl_job")
    trigger.disable_group("girl_fight")
    config.jobs["美女任务"].npc_name = nil
    config.jobs["美女任务"].npc_id = nil
    config.jobs["美女任务"].dest_desc = nil
    config.jobs["美女任务"].dest_room_ids = nil
    config.jobs["美女任务"].search_count = 0
    config.jobs["美女任务"].carry = false
    statistics_append("美女任务")
    if automation.statistics.processing["美女任务"] == nil and set.last(automation.statistics).result == "成功" then
        if set.last(automation.statistics).exp < 10 then
            config.jobs["美女任务"].active = false
            timer.add("girl_cd", 1800, "config.jobs['美女任务'].active = true", "girl_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取（精简匹配） ============
function girl_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job_p1 ］")

    local rc = girl_go_ma()
    if rc ~= 0 then return rc end

    local l = wait_line("ask ma guangzuo about girl", 30, nil, nil,
        "^你向马光佐打听有关「girl」的消息。$|"..
        "^这里没有 ma guangzuo 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return girl_job_p1()
    elseif l[0] == "这里没有 ma guangzuo 这个人。" then
        config.jobs["美女任务"].active = false
        timer.add("girl_cd", 180, "config.jobs['美女任务'].active = true", "girl_job", {Enable=true, OneShot=true})
        config.jobs["美女任务"].phase = phase["任务失败"]
        config.jobs["美女任务"].npc_name = nil
        config.jobs["美女任务"].npc_id = nil
        config.jobs["美女任务"].dest_desc = nil
        config.jobs["美女任务"].dest_room_ids = nil
        config.jobs["美女任务"].search_count = 0
        config.jobs["美女任务"].carry = false
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    elseif l[0] == "你向马光佐打听有关「girl」的消息。" then
        local got_name, got_dest = false, false
        local npc_name, dest_desc = nil, nil
        while not (got_name and got_dest) do
            local line = wait_line(nil, 10, nil, nil,
                "^马光佐说道：(\\S+)正在(\\S+)一带游山玩水。$|"..
                "^马光佐说道：上次的美女你请来了吗？$|"..
                "^马光佐说道：你替少庄主抓的美女呢？$|"..
                "^但是很显然的，马光佐现在的状况没有办法给你任何答覆。$|"..
                "^马光佐说道：少庄主最近身体不太好，你有这空闲还不如给少庄主弄点印度神油来。$")
            if line == false then
                show("\n等待任务信息超时", "red")
                return girl_job_p4()
            else
                -- 调试：显示匹配到的行
                show("\n匹配行: " .. line[0], "yellow")
                -- 异常处理
                if string.match(line[0], "上次的美女你请来了吗？") or
                   string.match(line[0], "你替少庄主抓的美女呢？") or
                   string.match(line[0], "马光佐现在的状况没有办法给你任何答覆。") then
                    show("\n检测到上次任务未完成，转入失败流程", "yellow")
                    config.jobs["美女任务"].phase = phase["任务失败"]
                    return girl_job_p4()
                elseif string.match(line[0], "印度神油") then
                    show("\n马光佐要求印度神油，等待后重试", "yellow")
                    wait(10)
                    return girl_job_p1()
                -- 正常任务信息收集
                elseif string.match(line[0], "一带游山玩水") then
                    if not got_name then
                        npc_name = line[1]
                        got_name = true
                        show("\n提取名字(来自‘正在’): " .. npc_name, "cyan")
                    end
                    if not got_dest then
                        dest_desc = line[2]
                        got_dest = true
                        show("\n提取地点: " .. dest_desc, "cyan")
                    end
                end
                -- 其他行忽略
            end
        end

        if not npc_name or not dest_desc then
            show("\n未获取完整任务信息（姓名或地点缺失），放弃", "red")
            return girl_job_p4()
        end

        show("\n目标美女：" .. npc_name .. "，地点：" .. dest_desc, "green")
        config.jobs["美女任务"].npc_name = npc_name
        config.jobs["美女任务"].dest_desc = dest_desc

        -- 解析地点
        local dest_rooms = {}
        if parse then
            local parsed = parse(dest_desc)
            if parsed and #parsed > 0 then
                dest_rooms = parsed
            end
        end
        if #dest_rooms == 0 and get_room_id_by_name then
            local id = get_room_id_by_name(dest_desc)
            if id then
                dest_rooms = {id}
            end
        end
        if #dest_rooms == 0 then
            show("\n无法解析地点 '"..dest_desc.."'，放弃任务", "red")
            return girl_job_p4()
        end
        config.jobs["美女任务"].dest_room_ids = dest_rooms
        config.jobs["美女任务"].search_count = 0
        config.jobs["美女任务"].phase = phase["任务执行"]
        return
    end
end

-- ============ Phase 2: 搜索并捕获（通过 id here 获取英文 ID） ============
function girl_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job_p2 ］")
    local npc_name = config.jobs["美女任务"].npc_name
    if not npc_name then return girl_job_p4() end
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
    local center_rooms = config.jobs["美女任务"].dest_room_ids or {}
    local rooms = {}
    for _, center in ipairs(center_rooms) do
        local range = get_room_id_by_range(4, center)
        if range then
            for _, r in ipairs(range) do
                if not set.has(rooms, r) then
                    set.append(rooms, r)
                end
            end
        end
    end
    if #rooms == 0 then rooms = center_rooms end

    local found = false
    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            send_cmd("id here")
            local l = nil
            local misses = 0
            local tries = 0
            -- 匹配格式：颜瑰巾               = yan guijin, yan
            local pattern = "^%s*" .. npc_name .. "%s*=%s*(.-)%s*,"
            while tries < 40 and misses < 4 do
                local raw = wait_line(nil, 0.4, nil, nil, ".*")
                tries = tries + 1
                if raw then
                    misses = 0
                    local line = raw[0] or raw
                    if type(line) ~= "string" then line = tostring(line) end
                    local id = string.match(line, pattern)
                    if id then
                        l = { [0] = line, [1] = npc_name, [2] = id }
                        break
                    end
                else
                    misses = misses + 1
                    if misses == 2 then
                        send_cmd("id here")
                    end
                end
            end

            if l then
                local id = l[2]
                config.jobs["美女任务"].npc_id = string.lower(id)
                show("\n找到目标 " .. npc_name .. " ID: " .. config.jobs["美女任务"].npc_id, "green")
                found = true
                break
            else
                show("\n当前房间未找到目标对象（id here 无匹配）", "yellow")
            end
        end
    end

    if not found then
        config.jobs["美女任务"].search_count = (config.jobs["美女任务"].search_count or 0) + 1
        if config.jobs["美女任务"].search_count >= 3 then
            show("\n搜索 "..npc_name.." 三次未果，放弃任务", "yellow")
            return girl_job_p4()
        end
        wait(2)
        return girl_job_p2()
    end

    -- ========== 后续逻辑 ==========
    local npc_id = config.jobs["美女任务"].npc_id
    if not npc_id then
        show("\n未获取到英文ID，放弃任务", "red")
        return girl_job_p4()
    end

    -- 添加晕倒触发器
    trigger.delete_group("girl_fight")
    trigger.add("girl_faint", "girl_faint()", "girl_fight", {Enable=true}, 99, "^"..npc_name.."脚下一个不稳，跌在地上昏了过去。$")

    -- 邀请
    local l = wait_line("look;yaoqing " .. npc_id, 30, nil, nil,
        "^看起来" .. npc_name .. "想杀死你！$|"..
        "^什么\\?$")
    if l == false then
        show("\n邀请未触发战斗，可能目标已离开或无法战斗", "red")
        trigger.disable_group("girl_fight")
        return girl_job_p4()
    elseif string.match(l[0], "^什么\\?$") then
        trigger.disable_group("girl_fight")
        config.jobs["美女任务"].search_count = (config.jobs["美女任务"].search_count or 0) + 1
        show("\n美女已离开，重新搜索 (尝试 "..config.jobs["美女任务"].search_count.."/3)", "yellow")
        run("id here")
        if config.jobs["美女任务"].search_count >= 3 then
            show("\n搜索次数已达上限，放弃任务", "yellow")
            return girl_job_p4()
        end
        return girl_job_p2()
    end

    -- 战斗
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
    else
        show("\n战斗失败，放弃任务", "red")
        trigger.disable_group("girl_fight")
        return girl_job_p4()
    end

    -- ★★★ 背人确认：将 get 命令直接放在 wait_line 的第一个参数，处理四种结果 ★★★
    local carry_success = false
    for attempt = 1, 5 do  -- 最多尝试 5 次
        local result = wait_line("get " .. npc_id, 3, nil, nil,
            "^你将" .. npc_name .. "扶了起来背在背上。$|" ..
            "^你附近没有这样东西。$|" ..
            "^" .. npc_name .. "对你而言太重了。$|" ..
            "^对方还没有完全昏迷，先等等吧。$")
        
        if result then
            local line = result[0]
            if string.match(line, "^你将" .. npc_name .. "扶了起来背在背上。$") then
                show("\n成功背起 " .. npc_name, "green")
                carry_success = true
                break
            elseif string.match(line, "^你附近没有这样东西。$") then
                show("\n背人失败：目标不在身边", "yellow")
                break  -- 目标已消失，放弃
            elseif string.match(line, "^" .. npc_name .. "对你而言太重了。$") then
                show("\n背人失败：太重了", "yellow")
                break  -- 无法背起，放弃
            elseif string.match(line, "^对方还没有完全昏迷，先等等吧。$") then
                show("\n目标尚未完全昏迷，等待 1 秒后重试 (" .. attempt .. "/5)", "yellow")
                wait(1)  -- 等待后继续尝试
                -- 不 break，继续下一次循环
            end
        else
            show("\n背人超时，尝试重试 (" .. attempt .. "/5)", "yellow")
        end
        -- 若不是失败情况，继续循环
    end

    if not carry_success then
        show("\n无法背起 " .. npc_name .. "，放弃任务", "red")
        return girl_job_p4()
    end

    config.jobs["美女任务"].carry = true
    config.jobs["美女任务"].phase = phase["任务完成"]
    return
end

-- ============ Phase 3: 交付（增加马不在和上次美女检测） ============
function girl_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job_p3 ］")
    if not config.jobs["美女任务"].carry then
        show("\n未背着美女，却进入交付阶段，重新获取", "yellow")
        config.jobs["美女任务"].phase = phase["任务获取"]
        return 0
    end

    local rc = girl_go_ma()
    if rc ~= 0 then return rc end

    local l = wait_line("ask ma guangzuo about girl", 30, nil, nil,
        "^但是很显然的，马光佐现在的状况没有办法给你任何答覆。$|"..
        "^马光佐说道：.+，你真懂少庄主的心思。$|"..
        "^马光佐说道：上次的美女你请来了吗？$|"..
        "^马光佐说道：你替少庄主抓的美女呢？$|"..
        "^这里没有 ma guangzuo 这个人。$")

    if l == false then return -1
    elseif string.match(l[0], "这里没有 ma guangzuo 这个人。") then
        show("\n马光佐不在，转入失败处理", "yellow")
        return girl_job_p4()
    elseif string.match(l[0], "马光佐说道：上次的美女你请来了吗？") or
           string.match(l[0], "马光佐说道：你替少庄主抓的美女呢？") or 
           string.match(l[0], "马光佐现在的状况没有办法给你任何答覆。") then
        show("\n交付失败：上次的美女未完成", "yellow")
        return girl_job_p4()
    elseif string.match(l[0], "你真懂少庄主的心思。") then
        show("\n交付成功", "green")
        config.jobs["美女任务"].carry = false
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["美女任务"].phase = phase["任务获取"]
        config.jobs["美女任务"].npc_name = nil
        config.jobs["美女任务"].npc_id = nil
        config.jobs["美女任务"].dest_desc = nil
        config.jobs["美女任务"].dest_room_ids = nil
        var.job.statistics.result = "成功"
        return 0
    else
        return girl_job_p4()
    end
end

-- ============ Phase 4: 失败（按灵鹫任务模式） ============
function girl_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_job_p4 ］")

    local rc = girl_go_ma()
    if rc ~= 0 then return rc end

    local l = wait_line("ask ma about 放弃", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^马光佐说道：我又没吩咐你去做事，这话从何说起？$|"..
        "^但是很显然的，马光佐现在的状况没有办法给你任何答覆。$|"..
        "^马光佐说道：你好像没有替少庄在办事吧。$|"..
        "^马光佐一脚正好踢中你的屁股！$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(5)
        return girl_job_p4()
    else
        config.jobs["美女任务"].active = false
        timer.add("girl_cd", 60, "config.jobs['美女任务'].active = true", "girl_job", {Enable=true, OneShot=true})
        config.jobs["美女任务"].phase = phase["任务获取"]
        config.jobs["美女任务"].npc_name = nil
        config.jobs["美女任务"].npc_id = nil
        config.jobs["美女任务"].dest_desc = nil
        config.jobs["美女任务"].dest_room_ids = nil
        config.jobs["美女任务"].search_count = 0
        config.jobs["美女任务"].carry = false
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
    end
    return 1
end

-- ============ 辅助 ============
function girl_go_ma()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ girl_go_ma ］")
    if env.current.id[1] ~= 925 then
        return go(925)
    else
        return 0
    end
end

-- 注册任务
config.jobs["美女任务"].func = girl_job
config.jobs["美女任务"].efunc = enable_girl_job
config.jobs["美女任务"].dfunc = disable_girl_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")