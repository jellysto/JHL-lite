local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
}

local COOLDOWN = 3600

local HUASHAN_FORESTS = {
    1988, 1989, 1990, 1991, 1992, 1993, 1994, 1995, 1996,
    1998, 1999, 2000, 2001, 2002, 2003, 2004, 2005, 2006, 2007
}

config.jobs["蒙面人任务"] = config.jobs["蒙面人任务"] or {}

if automation.timer["mengmian_cd"] ~= nil then
    config.jobs["蒙面人任务"].active = false
    local seconds = math.max(0.001, automation.timer["mengmian_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["mengmian_cd"], seconds)
    automation.timer["mengmian_cd"] = nil
else
    config.jobs["蒙面人任务"].active = true
end

if config.jobs["蒙面人任务"].phase and config.jobs["蒙面人任务"].phase >= phase["任务完成"] then
    config.jobs["蒙面人任务"].phase = phase["任务获取"]
    config.jobs["蒙面人任务"].enemy_name = nil
    config.jobs["蒙面人任务"].enemy_id = nil
end
config.jobs["蒙面人任务"].progress = config.jobs["蒙面人任务"].progress or 0

function mengmian_cleanup()
    trigger.delete_group("mengmian_job")
    trigger.delete_group("mengmian_appear")
    trigger.delete_group("mengmian_fight")
    var.mengmian_win = nil
    var.mengmian_saw_shout = nil
    var.mengmian_enemy_name = nil
    config.jobs["蒙面人任务"].enemy_name = nil
    config.jobs["蒙面人任务"].enemy_id = nil
end

function enable_mengmian_job()
    mengmian_cleanup()
    timer.delete_group("mengmian_cd")
end

function disable_mengmian_job()
    mengmian_cleanup()
    timer.delete_group("mengmian_cd")
end

local function is_huashan_family()
    local fam = nil
    if profile and profile.family then
        fam = profile.family
    elseif state and state.profile and state.profile.family then
        fam = state.profile.family
    elseif var and var.profile and var.profile.family then
        fam = var.profile.family
    end
    if fam and string.find(tostring(fam), "华山派", 1, true) then
        return true
    end
    return false
end

local function get_token_target(is_huashan)
    if is_huashan == nil then
        is_huashan = is_huashan_family()
    end
    return is_huashan and 20 or 5
end

function mengmian_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ mengmian_job ］")
    automation.idle = false

    if var.job == nil or var.job.name ~= "蒙面人任务" then
        var.job = { name = "蒙面人任务" }
        var.job.statistics = { name = "蒙面人任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
    else
        var.job.statistics = var.job.statistics or { name = "蒙面人任务" }
        var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
        var.job.statistics.exp = var.job.statistics.exp or state.exp
        var.job.statistics.pot = var.job.statistics.pot or state.pot
    end

    var.job.is_huashan = is_huashan_family()
    config.jobs["蒙面人任务"].skip_statistics = nil

    if config.jobs["蒙面人任务"].phase == nil then
        config.jobs["蒙面人任务"].phase = phase["任务获取"]
        config.jobs["蒙面人任务"].progress = 0
    end

    if config.jobs["蒙面人任务"].phase == phase["任务获取"] then
        local rc = mengmian_job_p1()
        if rc ~= nil then return mengmian_job_return(rc) end
    end
    if config.jobs["蒙面人任务"].phase == phase["任务执行"] then
        local rc = mengmian_job_p2()
        if rc ~= nil then return mengmian_job_return(rc) end
    end
    if config.jobs["蒙面人任务"].phase == phase["任务完成"] then
        local rc, cooldown = mengmian_job_p3()
        return mengmian_job_return(rc, cooldown)
    end
end

function mengmian_job_return(rc, cooldown)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ mengmian_job_return ］参数：rc = "..tostring(rc))

    mengmian_cleanup()
    timer.delete_group("mengmian_cd")

    if var.job == nil or var.job.name ~= "蒙面人任务" then
        config.jobs["蒙面人任务"].skip_statistics = nil
        return rc
    end

    if not config.jobs["蒙面人任务"].skip_statistics then
        statistics_append("蒙面人任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["蒙面人任务"] == nil
            and last ~= nil
            and last.name == "蒙面人任务"
            and last.result == "成功" then
            if last.exp < 10 then
                config.jobs["蒙面人任务"].active = false
                timer.delete("mengmian_cd")
                timer.add("mengmian_cd", COOLDOWN, "config.jobs['蒙面人任务'].active = true", "mengmian_cd", {Enable=true, OneShot=true})
            end
        end
    else
        show("\n未达成交令牌阶段，本次不记入统计", "yellow")
    end
    config.jobs["蒙面人任务"].skip_statistics = nil

    if cooldown then
        mengmian_set_cooldown(cooldown)
    end

    var.job = nil
    return rc
end

function mengmian_set_cooldown(seconds)
    config.jobs["蒙面人任务"].active = false
    timer.delete("mengmian_cd")
    timer.add("mengmian_cd", seconds, "config.jobs['蒙面人任务'].active = true", "mengmian_cd", {Enable=true, OneShot=true})
end

function mengmian_win_handler()
    if var.job == nil or var.job.name ~= "蒙面人任务" then return end
    var.mengmian_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    jia_min()
end

function mengmian_shout_handler()
    if var.job == nil or var.job.name ~= "蒙面人任务" then return end
    var.mengmian_enemy_name = get_matches(1)
    var.mengmian_saw_shout = true
end

function mengmian_arm_appear_triggers()
    trigger.delete_group("mengmian_appear")
    var.mengmian_enemy_name = nil
    var.mengmian_saw_shout = false

    trigger.add("mengmian_shout", "mengmian_shout_handler()",
        "mengmian_appear", {Enable=true}, 90,
        "^(\\S+)对着你大吼：还想跑？纳命来吧！$")
end

function mengmian_disarm_appear_triggers()
    trigger.delete_group("mengmian_appear")
end

function mengmian_find_enemy_in_room(expected_cn)
    local fallback = nil
    for _, obj in ipairs(env.current.objs or {}) do
        local _, _, cn, en = string.find(obj, "「.-」([^%(]+)%((.-)%)")
        if cn and en and en ~= "" then
            if not expected_cn or cn == expected_cn then
                if string.find(obj, "<战斗中>", 1, true) then
                    return cn, string.lower(en)
                end
                if fallback == nil then
                    fallback = { cn, string.lower(en) }
                end
            end
        end
    end
    if fallback then
        return fallback[1], fallback[2]
    end
    return nil, nil
end

function mengmian_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ mengmian_job_p1 ］")

    config.jobs["蒙面人任务"].phase = phase["任务执行"]
    return
end

function mengmian_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ mengmian_job_p2 ］")

    if var.job == nil or var.job.name ~= "蒙面人任务" then
        var.job = { name = "蒙面人任务" }
        var.job.statistics = { name = "蒙面人任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
        var.job.is_huashan = is_huashan_family()
    end
    local is_huashan = var.job.is_huashan
    local token_target = get_token_target(is_huashan)

    mengmian_arm_appear_triggers()

    for _, room_id in ipairs(HUASHAN_FORESTS) do
        local progress = config.jobs["蒙面人任务"].progress or 0
        if progress >= token_target then break end

        var.mengmian_enemy_name = nil
        var.mengmian_saw_shout = false

        show("\n前往华山树林：" .. room_id, "yellow")

        local rc = go(room_id)

        if rc ~= 0 then
            show("\ngo 失败，跳过房间 " .. room_id, "yellow")
        else
            if not var.mengmian_saw_shout then
                local l = wait_line(nil, 0.3, nil, nil,
                    "^(\\S+)对着你大吼：还想跑？纳命来吧！$")
                if l ~= false then
                    var.mengmian_enemy_name = l[1]
                    var.mengmian_saw_shout = true
                end
            end

            if var.mengmian_saw_shout then
                local expected_cn = var.mengmian_enemy_name
                local enemy_cn, enemy_en = mengmian_find_enemy_in_room(expected_cn)
                if enemy_en then
                    show("\n发现蒙面人：" .. enemy_cn .. "(" .. enemy_en .. ")", "yellow")
                    config.jobs["蒙面人任务"].enemy_id = enemy_en
                    config.jobs["蒙面人任务"].enemy_name = enemy_cn
                    mengmian_fight_enemy(enemy_en, enemy_cn, is_huashan)
                else
                    show("\n事件已触发但未匹配到敌人对象（期望：" .. tostring(expected_cn) .. "）", "yellow")
                end
            end
        end
    end

    mengmian_disarm_appear_triggers()

    local progress = config.jobs["蒙面人任务"].progress or 0
    if progress >= token_target then
        if is_huashan then
            config.jobs["蒙面人任务"].phase = phase["任务完成"]
            return
        else
            config.jobs["蒙面人任务"].progress = 0
            mengmian_set_cooldown(COOLDOWN)
            var.job.statistics.result = "成功"
            config.jobs["蒙面人任务"].phase = phase["任务获取"]
            return 0
        end
    else
        show("\n未达到 " .. token_target .. " 个目标", "red")
        config.jobs["蒙面人任务"].skip_statistics = true
        config.jobs["蒙面人任务"].phase = phase["任务获取"]
        wait(1)
        return 1
    end
end

function mengmian_fight_enemy(enemy_id, enemy_name, is_huashan)
    local token_target = get_token_target(is_huashan)

    trigger.delete_group("mengmian_fight")
    var.mengmian_win = false
    if var.job then var.job.enemy_name = nil end
    if enemy_name then
        trigger.add("mengmian_win", "mengmian_win_handler()",
            "mengmian_fight", {Enable=true}, 99,
            "^" .. enemy_name .. "倒在地上，挣扎了几下就死了。$")
    end

    local kill_resp = wait_line("kill " .. enemy_id, 3, nil, nil,
        "^你对著.*喝道：.*$|"..
        "^这里没有这个人。$|"..
        "^你现在正忙着呢。$|"..
        "^这里不准战斗。$")

    if kill_resp == false then
        trigger.delete_group("mengmian_fight")
        return
    elseif string.match(kill_resp[0], "这里没有这个人") then
        trigger.delete_group("mengmian_fight")
        show("\n蒙面人已消失", "yellow")
        return
    elseif string.match(kill_resp[0], "这里不准战斗") then
        trigger.delete_group("mengmian_fight")
        show("\n该地点禁止战斗，跳过", "yellow")
        return
    elseif string.match(kill_resp[0], "你现在正忙着呢") then
        trigger.delete_group("mengmian_fight")
        wait(0.5)
        return mengmian_fight_enemy(enemy_id, enemy_name, is_huashan)
    end

    if var.job and enemy_name and enemy_name ~= "" then
        var.job.enemy_name = ".*?"..enemy_name
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
    end

    trigger.delete_group("mengmian_fight")

    if not (var.mengmian_win or fc == 0) then
        show("\n战斗失败！", "red")
        return
    end

    -- 击杀蒙面人可能同时引出其他敌人，继续战斗直到真正脱战
    local still_fighting = is_fighting()
    local extra_rounds = 0
    while still_fighting == 1 do
        extra_rounds = extra_rounds + 1
        if extra_rounds > 10 then
            show("\n仍有敌人缠斗，停止继续战斗", "red")
            break
        end
        show("\n仍有敌人，继续战斗", "yellow")
        var.fight = nil
        local extra_fc = fight()
        if extra_fc < 0 then break end
        still_fighting = is_fighting()
    end

    if still_fighting == 1 then
        show("\n仍未脱战，跳过后续流程", "red")
        return
    end
    wait_no_busy("halt")
    recover(config.job_nl)

    if is_huashan then
        local get_resp = wait_line("get ling pai from corpse", 5, nil, nil,
            "^你从.*尸体身上搜出一面青铜令牌。$|"..
            "^你附近没有这样东西。$|"..
            "^你身上没有这样东西。$")

        if get_resp and string.match(get_resp[0], "搜出一面青铜令牌") then
            config.jobs["蒙面人任务"].progress = (config.jobs["蒙面人任务"].progress or 0) + 1
            show("\n获得青铜令牌，当前 " .. config.jobs["蒙面人任务"].progress .. "/" .. token_target, "green")
        else
            show("\n没有获得令牌", "yellow")
        end
    else
        config.jobs["蒙面人任务"].progress = (config.jobs["蒙面人任务"].progress or 0) + 1
        show("\n击杀蒙面人，当前 " .. config.jobs["蒙面人任务"].progress .. "/" .. token_target, "green")
    end

    var.mengmian_win = nil
end

function mengmian_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ mengmian_job_p3 ］")

    if var.job == nil or var.job.name ~= "蒙面人任务" then
        var.job = { name = "蒙面人任务" }
        var.job.statistics = { name = "蒙面人任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
    end

    local rc = go(874)
    if rc ~= 0 then return rc end

    local succeed = false
    local partial = false
    local cooldown = nil

    while true do
        local give_resp = wait_line("give ling pai to yue buqun", 5, nil, nil,
            "^岳不群皱着眉头说道：这是邪派的青铜令，他们到底有何企图？$|"..
            "^岳不群说道：短时间内如此多敌人？$|"..
            "^岳不群向.*置问道：这令牌似乎不是你的。你是怎麽得来的？$|"..
            "^岳不群说道：你给我这东西做什麽？$|"..
            "^你身上没有这样东西。$|"..
            "^这里没有 .+ 这个人。$|"..
            "^你正忙着呢。$")

        if give_resp == false then
            break
        end

        local line = give_resp[0]

        if string.match(line, "正忙着") then
            show("\n正忙着，等待 1 秒后重试 give", "yellow")
            wait(1)

        elseif string.match(line, "这是邪派的青铜令") then
            succeed = true
            run_hp()
            wait(0.5)

        elseif string.match(line, "令牌似乎不是你的") then
            show("\n发现非本人令牌，丢弃 1 枚后继续 give", "yellow")
            run("drop 1 ling pai")
            wait(0.2)

        elseif string.match(line, "短时间内如此多敌人") then
            show("\n已达 JOBD 上限，令牌退回，本轮结束", "yellow")
            cooldown = COOLDOWN
            partial = true
            break

        elseif string.match(line, "你给我这东西做什麽") then
            show("\n岳不群不接受该物品，终止", "red")
            break

        else
            break
        end
    end

    if succeed and not partial then
        config.jobs["蒙面人任务"].progress = 0
        var.job.statistics.result = "成功"
    else
        var.job.statistics.result = "失败"
    end

    config.jobs["蒙面人任务"].phase = phase["任务获取"]
    mengmian_set_cooldown(COOLDOWN)
    return 0, cooldown
end

config.jobs["蒙面人任务"].func = mengmian_job
config.jobs["蒙面人任务"].efunc = enable_mengmian_job
config.jobs["蒙面人任务"].dfunc = disable_mengmian_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")