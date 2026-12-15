require "skills"

global.phase = {
    ["挂起"] = 0,
    ["空闲"] = 1,
    ["准备"] = 2,
    ["任务"] = 3,
    ["练功"] = 4,
}

config.lian.weapon = {
    force   = "",
    dodge   = "",
    strike  = "",
    cuff    = "",
    hand    = "",
    finger  = "",
    claw    = "",
    kick    = "",
}

local noisy_rooms = {
    ["德陵"] = 1591,
    ["西夏王陵"] = 1591,
    ["林中空地"] = 1591,
    ["落日林"] = 1591,
    ["佛山镇街"] = 107,
    ["林中小路"] = 620,
    ["黄土路"] = 620,
    ["丝绸之路"] = 1347,
    ["碎石沙路"] = 1347,
    ["楼兰废墟"] = 1347,
    ["星宿海"] = 1356,
    ["冰洞"] = 1413,
    ["风洞"] = 1416,
    ["草庵"] = 52,
    ["山谷"] = 52,
    ["石笋"] = 52,
    ["乱石岗"] = 52,
}

local lian_weapon = {
    sword  = "雷乘剑:leicheng jian",
    blade  = "青龙刀:qinglong dao",
    hammer = "打铁锤:datie chui",
    staff  = "修罗杖:xiuluo zhang",
    club   = "盘龙棍:panlong gun",
    stick  = "金刚棒:jingang bang",
    whip   = "打神鞭:dashen bian",
    axe    = "开山斧:kaishan fu",
    pike   = "狼牙枪:langya qiang",
    stroke = "封候笔:feng houbi",
    hook   = "离别钩:libie gou",
}

trigger.add("reduce_exp", "reduce_exp(tonumber(get_matches(1)))", "automation", {Enable=true}, 100, "^你的经验下降了(\\d+)点。$")

function reduce_exp(exp)
    state.exp = state.exp - exp
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.exp = var.job.statistics.exp - exp
    end
end

function automation_reset(func)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset ］参数："..tostring(func))
    automation.reconnect = func or "automation.reconnect = nil"
    set.append(automation.statistics.reset, time.epoch())
    if var.job ~= nil then
        statistics_append(var.job.name)
        if var.job.name == "飞马镖局" and config.jobs["飞马镖局"].phase == 2 then
            config.jobs["飞马镖局"].biaoche = nil
            config.jobs["飞马镖局"].dest = nil
            config.jobs["飞马镖局"].phase = 4
        end
    end
    reset(nil, true)
end

function automation_reset_faint()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_faint ］")
    automation.reconnect = nil
    automation.idle = false
    local l = wait_line(nil,
                        180, {StopEval=true}, 9,
                        "^慢慢地一阵眩晕感传来，你终于又有了知觉....$|"..
                        "^鬼门关 - $")
    if l == false then
        return -1
    elseif l[0] == "慢慢地一阵眩晕感传来，你终于又有了知觉...." then
        if run_hp() < 0 then
            return automation_reset()
        end
        return 0
    else
        return automation_reset_die()
    end
end

function automation_reset_die(retry)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_die ］")
    retry = retry or 0
    automation.reset_die_begin = automation.reset_die_begin or time.epoch()
    if retry >= 20 or time.epoch() - automation.reset_die_begin > 180000 then
        automation.reset_die_begin = nil
        show("复活流程重试超限，执行整包重置", "red")
        return automation_reset()
    end
    var.go = nil
    automation.reconnect = nil
    automation.idle = false
    local l = wait_line(nil,
                        60, nil, 10,
                        "^鬼卒将你的「阴司路引」收了起来，伸手指了指关门，好象是叫你进去。$|"..
                        "^你被吓了一大跳，连滚代爬地跑进关内去了。$|"..
                        "^但见阴天子把手一招，飘来了牛头马面，架起你就往内殿而去。$|"..
                        "^武庙 - $")
    if l == false then
        return automation_reset_die(retry + 1)
    elseif l[0] == "鬼卒将你的「阴司路引」收了起来，伸手指了指关门，好象是叫你进去。" then
        wait_line("north;north", 60, nil, 10, "^阴司第\\S+殿 - |^轮回殿 - ")
        return automation_reset_die(retry + 1)
    elseif l[0] == "你被吓了一大跳，连滚代爬地跑进关内去了。" then
        wait_line("north", 60, nil, 10, "^阴司第\\S+殿 - |^轮回殿 - ")
        return automation_reset_die(retry + 1)
    elseif l[0] == "但见阴天子把手一招，飘来了牛头马面，架起你就往内殿而去。" then
        wait_line(nil, 60, nil, 10, "^阴司第\\S+殿 - |^轮回殿 - ")
        return automation_reset_die(retry + 1)
    else
        set.append(automation.statistics.death, time.epoch())
        if wait_line("score;hp;skills;enable;prepare", 30, nil, 10, "^以下是你目前组合中的特殊拳术技能。$|^你现在没有组合任何特殊拳术技能。$", "^> $") == false then
            return automation_reset()
        end
    end
    automation.reset_die_begin = nil
    return 0
end

function automation_reset_connect(retry)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_connect ］")
    retry = retry or 0
    automation.reset_connect_begin = automation.reset_connect_begin or time.epoch()
    if retry >= 20 or time.epoch() - automation.reset_connect_begin > 180000 then
        automation.reset_connect_begin = nil
        show("登录流程重试超限，执行整包重置", "red")
        return automation_reset()
    end
    if get_lines(-1)[1] == "请输入您的英文ID：" or
       get_lines(-1)[1] == "请重新输入您的ID：" then
        local last_line = get_lines(-1)[1]
        run(config.userid)
        local deadline = time.epoch() + 30000
        while get_lines(-1)[1] == last_line and time.epoch() < deadline do
            wait(0.1)
        end
        return automation_reset_connect(retry + 1)
    end
    if string.match(get_lines(-1)[1], "请您输入密码：") then
        local l = wait_line(config.passwd..";yes",
                            30, nil, 5,
                            "^您目前的权限是：.*，您设定为.*显示。$|^重新连线完毕。$|"..
                            "^对不起，密码错误！$|"..
                            "^您要将另一个连线中的相同人物赶出去，取而代之吗？\\(Yes/No\\)")
        if l == false or l[0] == "对不起，密码错误！" then
            return automation_reset_connect(retry + 1)
        elseif l[0] == "您要将另一个连线中的相同人物赶出去，取而代之吗？(Yes/No)" then
            if wait_line("y", 30, nil, 5, "^您目前的权限是：.*，您设定为.*显示。$|^重新连线完毕。$") == false then
                return automation_reset_connect(retry + 1)
            end
        end
        set.append(automation.statistics.connect, time.epoch())
        automation.reset_connect_begin = nil
        automation.reconnect = nil
        return 0
    end
    wait(0.1)
    return automation_reset_connect(retry + 1)
end

function automation_reset_arm()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_arm ］")
    automation.reconnect = nil
    automation.idle = false
    automation.arm_quit_started = nil
    timer.delete("arm_recover")
    return automation_reset_connect()
end

function arm_recover()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ arm_recover ］")
    if automation.recover_running then
        return
    end
    automation.recover_running = true
    coroutine.wrap(function ()
        automation.recover_running = nil
        automation.thread = nil
        automation.arm_quit_started = nil
        show("quit 未生效，执行强制恢复：断开 → 重连 → 登录 → 初始化", "orange")
        disconnect()
        wait(2)
        reconnect()
        wait(3)
        if automation_reset_connect() < 0 then
            show("强制恢复：登录失败", "red")
            return
        end
        if init() < 0 then
            show("强制恢复：初始化失败", "red")
            return automation_reset()
        end
        load_jobs()
        start()
    end)()
end

-- 臂力/轻功异常共用的恢复入口：写精简快照（只留 cd、药效与统计）→ quit → 断开 → 重连 → 登录 → 初始化
function quit_and_recover()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ quit_and_recover ］")
    automation.arm_quit_started = true
    automation.reconnect = "automation_reset_arm()"
    wait(2)
    table.save(get_work_path().."log/automation.tmp", snapshot_automation("automation_reset_arm()"))
    table.save(get_work_path().."log/global.tmp", (global.buffer or { "" }))
    timer.add("arm_recover", 30, "arm_recover()", nil, {Enable=true, OneShot=true})
    run("quit")
    return -1
end

function check_arm()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ check_arm ］")
    if automation.arm_quit_started then
        return -1
    end
    if run_score() < 0 then
        return 0
    end
    if profile == nil or profile.talent == nil
       or profile.name == nil or profile.name == "" then
        return 0
    end
    local str    = tonumber(profile.talent.str)    or 0
    local str_in = tonumber(profile.talent.str_in) or 0
    --show(string.format("check_arm: 后天臂力=%s, 先天臂力=%s", tostring(str), tostring(str_in)), "gray")
    if str < str_in or str <= 0 then
        show(string.format("检测到后天臂力异常 (后天=%s, 先天=%s)，quit 并重连...",
             tostring(str), tostring(str_in)), "orange")
        return quit_and_recover()
    end
    return 0
end

-- jifa dodge（enable 有效等级）异常检查：<=0 时 quit 并重连。
-- 复用 arm 的 quit/recover 机制（arm_quit_started / automation_reset_arm / arm_recover），
-- 因为两者的恢复流程完全一致（quit → 断开 → 重连 → 登录 → 初始化）。
function check_dodge()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ check_dodge ］")
    if automation.arm_quit_started then
        return -1
    end
    if run_enable() < 0 then
        return 0
    end
    if skills == nil or skills.enable == nil or skills.enable["dodge"] == nil then
        return 0
    end
    local dodge = tonumber(skills.enable["dodge"].level) or 0
    if dodge <= 0 then
        show(string.format("检测到轻功有效等级异常 (jifa dodge=%s)，quit 并重连...",
             tostring(dodge)), "orange")
        return quit_and_recover()
    end
    return 0
end

function automation_reset_heal()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_heal ］")
    automation.reconnect = nil
    automation.idle = false
    local l = wait_line(nil,
                        120, nil, 10,
                        "^纪晓芙正在运功为你疗伤，忽觉自己内息後继乏力，祗得暂缓疗伤，站起身来。$|"..
                        "^运功良久，你感觉经脉顺畅，内伤尽去，神元气足地站了起来。$")
    if l == false then
        return automation_reset()
    elseif l[0] == "纪晓芙正在运功为你疗伤，忽觉自己内息後继乏力，祗得暂缓疗伤，站起身来。" then
        if one_step() ~= 0 then
            return automation_reset()
        end
    end
    return 0
end

function automation_reset_killer()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_killer ］")
    automation.reconnect = nil
    automation.idle = false
    trigger.add("automation_reset_killer_win", "automation_reset_killer_win()", "automation_reset", {Enable=true}, 10, "^日月神教使者突然卖一破绽，跳出战圈，逃了！$|"..
                                                                                                                       "^日月神教使者悻然说道：算你够狠！老子先不奉陪了！咱们走着瞧！$|"..
                                                                                                                       "^日月神教使者倒在地上，挣扎了几下就死了。$|"..
                                                                                                                       "^猫也会心碎指着\\S+赞叹道：“\\S+是古往今来绿林第一大强盗！$")
    trigger.add("automation_reset_faint", "automation_reset('automation_reset_faint()')", "automation_reset", {Enable=true}, 30, "^你的眼前一黑，接著什么也不知道了....$")
    trigger.add("automation_reset_die", "automation_reset('automation_reset_die()')", "automation_reset", {Enable=true}, 10, "^鬼门关 - $")
    if wait_no_busy("halt") < 0 then
        return -1
    end
    local rc = fight()
    if rc < 0 then
        return automation_reset("automation_reset_killer()")
    end
    return 0
end

function automation_reset_killer_win()
    if var.fight ~= nil then
        var.fight.stop = 0
    end
end

function automation_reset_escape()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_reset_escape ］")
    automation.reconnect = nil
    automation.idle = false
    trigger.add("automation_reset_faint", "automation_reset('automation_reset_faint()')", "automation_reset", {Enable=true}, 30, "^你的眼前一黑，接著什么也不知道了....$")
    trigger.add("automation_reset_die", "automation_reset('automation_reset_die()')", "automation_reset", {Enable=true}, 10, "^鬼门关 - $")
    if wait_no_busy("halt") < 0 then
        return -1
    end
    if one_step() ~= 0 then
        return automation_reset()
    end
    return 0
end

function automation_idle()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ automation_idle ］")
    if automation.idle == true then
        set.append(automation.statistics.idle, time.epoch())
        automation_reset()
    end
    automation.idle = true
end

function start()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ start ］")
    automation.arm_quit_started = nil
    timer.delete("arm_recover")
    if config.jobs["龙象破障"] then
        config.jobs["龙象破障"].active = false
    end
    if config.jobs["毒龙任务"] then
        config.jobs["毒龙任务"].active = false
    end
    var.job = nil
    minimal_resources()
    automation.thread = automation.thread or coroutine.running()
    trigger.enable("others_come")
    trigger.enable("others_leave")
    trigger.enable("hide_busy")
    timer.add("automation_idle", 180, "automation_idle()", "automation", {Enable=true})
    trigger.add("automation_reset_faint", "automation_reset('automation_reset_faint()')", "automation", {Enable=true}, 30, "^你的眼前一黑，接著什么也不知道了....$")
    trigger.add("automation_reset_die", "automation_reset('automation_reset_die()')", "automation", {Enable=true}, 10, "^鬼门关 - $")
    trigger.add("automation_reset_connect", "automation_reset('automation_reset_connect()')", "automation", {Enable=true}, 10, "^一道闪电从天降下，直朝你劈去……结果没打中！$|^英文ID识别\\( 新玩家请输入 new 进入人物建立单元 \\)$")
    trigger.add("automation_reset_heal", "automation_reset('automation_reset_heal()')", "automation", {Enable=true}, 10, "^纪晓芙坐了下来运起内功，将手掌贴在你背心，缓缓地将真气输入你的体内....")
    trigger.add("automation_reset_killer", "automation_reset('automation_reset_killer()')", "automation", {Enable=true}, 10, "^看起来(?:"..set.concat(automation.killer, "|")..")想杀死你！$|"..
                                                                                                                             "^日月神教使者对着你大吼：(?:跟我回去参见教主！|还想跑？快跟大爷回去晋见本神教教主！)$")
    if config.beat_killer == false then
        trigger.add("automation_reset_escape", "automation_reset('automation_reset_escape()')", "automation", {Enable=true, StopEval=true}, 9, "^看起来猫也会心碎想杀死你！$")
    end
    if profile.master == "金轮法王" then
        if profile.longxiang == nil then
            profile.longxiang = { progress = 0, pozhang = 0 }
        end
        local l = wait_line("set pozhang",
                            30, nil, nil,
                            "^你目前还没有任何为 pozhang 的变量设定。$|"..
                            "^您目前 pozhang 的变量设定为：\\s+(\\d+)$")
        if l == false then
            return -1
        elseif l[0] == "你目前还没有任何为 pozhang 的变量设定。" then
            run("set pozhang 0")
        end
        profile.longxiang.pozhang = tonumber(l[1] or 0)
        require "longxiang_pozhang"
    elseif config.jobs["龙象破障"] ~= nil then
        config.jobs["龙象破障"] = nil
        table.delete(config.jobs, "龙象破障")
    end
    local dulong_dafa = ((skills or {}).special or {})["dulong-dafa"]
    local dulong_pot = tonumber(profile.pot) or 0
    local dulong_nl_max = tonumber(state.nl_max) or 0
    if config.job_dulong == true and dulong_nl_max > 1000 and dulong_dafa ~= nil and dulong_dafa.level ~= nil and dulong_dafa.level >= 120 and dulong_pot > 100000 then
        require "dulong_job"
    elseif config.jobs["毒龙任务"] ~= nil then
        config.jobs["毒龙任务"] = nil
        table.delete(config.jobs, "毒龙任务")
    end
    run("halt")
    if env.current and env.current.name == "鬼门关" then
        show("检测到在鬼门关，执行复活流程...", "yellow")
        local rc = automation_reset_die()
        if rc < 0 then
            show("复活流程失败，尝试重置", "red")
            return -1
        end
        show("复活成功，继续挂机", "green")
    end
    if flow() < 0 then
        if automation.arm_quit_started then
            show("已发送 quit，等待登录后恢复挂机...", "yellow")
            return -1
        end
        automation_reset()
    else
        return 0
    end
end

function flow()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow ］")
    var.flow = var.flow or { loop = 0 }
    global.jid = automation.jid or 1
    if config.jobs["门派任务"].enable and config.jobs["门派任务"].phase == nil then
        config.jobs["门派任务"].active = true
    end
    automation.phase = global.phase['空闲']
    local has_enabled_job = false
    for _, v in ipairs(config.jobs) do
        if config.jobs[v] and config.jobs[v].enable then
            has_enabled_job = true
            break
        end
    end
    if not has_enabled_job then
        show("所有任务已被禁用，进入纯练功模式...", "yellow")
        for _, v in ipairs(config.jobs) do
            if config.jobs[v] then
                config.jobs[v].active = false
            end
        end
        local prepare_fails = 0
        while true do
            automation.idle = false
            local enabled_now = false
            for _, v in ipairs(config.jobs) do
                if config.jobs[v] and config.jobs[v].enable then
                    enabled_now = true
                    break
                end
            end
            if enabled_now then
                show("检测到已启用的任务，回到任务流程...", "yellow")
                return flow()
            end
            local rc = flow_prepare_job()
            if rc == -1 then
                prepare_fails = prepare_fails + 1
                if prepare_fails >= 20 then
                    show("纯练功模式准备连续失败，执行重置", "red")
                    return -1
                end
                wait(5)
            else
                prepare_fails = 0
                rc = flow_full_skill()
                if rc == 1 then
                    automation.phase = global.phase["挂起"]
                    flow_suspend()
                elseif rc == -1 then
                    wait(5)
                else
                    wait(1)
                end
            end
        end
        return 0
    end
    repeat
        automation.idle = false
        local rc = flow_prepare_job()
        if rc ~= nil and rc < 0 then
            return rc
        elseif rc == 1 then
            -- 准备阶段判定无法疗伤或气血过低：本轮先练功恢复，下一轮再回来做任务
            rc = flow_full_skill()
            if rc == -1 then
                return -1
            elseif rc == 1 then
                automation.phase = global.phase["挂起"]
                flow_suspend()
            end
        else
            rc = flow_do_job()
            if rc ~= nil and rc < 0 then
                return -1
            elseif rc ~= 0 then
                local last_rc = rc or 1
                rc = flow_full_skill()
                if rc == -1 then
                    return -1
                end
                if rc == 1 and last_rc == 1 then
                    automation.phase = global.phase["挂起"]
                    flow_suspend()
                end
            end
        end
    until false
end

function flow_prepare_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow_prepare_job ］")
    automation.phase = global.phase["准备"]
    if not automation.last_arm_check or time.epoch() - automation.last_arm_check >= 60 * 1000 then
        automation.last_arm_check = time.epoch()
        if check_arm() < 0 then
            return -1
        end
    end
    if not automation.last_dodge_check or time.epoch() - automation.last_dodge_check >= 60 * 1000 then
        automation.last_dodge_check = time.epoch()
        if check_dodge() < 0 then
            return -1
        end
    end
    if prepare_skills() < 0 then
        return -1
    end
    if table.is_empty(carryon.repository) then
        local go_success = false
        local retries = 0
        local max_retries = 20
        while not go_success and retries < max_retries do
            local rc = go(290)
            if rc == 0 then
                go_success = true
                break
            end
            retries = retries + 1
            show("前往存物室失败 (尝试 " .. retries .. "/" .. max_retries .. ")，尝试随机移动...", "yellow")
            run("look")
            wait(1)
            local exits = env.current.exits
            if type(exits) == "string" then
                exits = string.split(exits, "[和 、]+")
            end
            local valid_exits = {}
            for _, d in ipairs(exits) do
                if is_dir(d) then
                    table.insert(valid_exits, d)
                end
            end
            if #valid_exits == 0 then
                show("当前房间无有效出口，无法移动", "red")
                return -1
            end
            local dir = valid_exits[math.random(1, #valid_exits)]
            show("随机走向 " .. dir, "yellow")
            run(dir)
            local l = wait_line(nil, 5, nil, nil, "^\\S+\\s+-\\s+$")
            if l == false then
                wait(1)
            end
            wait(2)
        end
        if not go_success then
            show("多次尝试后仍无法到达存物室，放弃", "red")
            return -1
        end
        if run_list() < 0 then
            return -1
        end
    end
    if run_i() < 0 then
        return -1
    end
    if prepare_items() < 0 then
        return -1
    end
    local pots
    if config.save_pots == true then
        if state.pot > state.pot_max + 1000 then
            pots = 0
        end
    else
        if state.pot > 100000 then
            pots = 90000
        end
    end
    if pots ~= nil then
        if go(955) ~= 0 then
            return -1
        else
            run("ask shizhe about gift;yulu 3;yulu 3")
            wait(0.2)
        end
        if go(2399) ~= 0 then
            return -1
        end
        local l = wait_line("cun",
                            30, nil, nil,
                            "^你存储了(\\d+)点潜能。$")
        if l == false then
            return -1
        end
        state.pot = state.pot - tonumber(l[1])
        if pots > 0 then
            l = wait_line("qu "..tostring(pots),
                          30, nil, nil,
                          "^你取出了(\\d+)点潜能。$")
            if l == false then
                return -1
            end
            state.pot = state.pot + tonumber(l[1])
        end
        if wait_line(nil, 30, nil, nil, "^你当前储存的潜能有\\d+点。$") == false then
            return -1
        end
    end
    if noisy_rooms[env.current.name] ~= nil then
        if go(noisy_rooms[env.current.name]) ~= 0 then
            return -1
        end
    end
    var.flow = var.flow or {}
    local rc = recover(config.job_nl)
    if rc < 0 then
        return -1
    elseif rc == 1 then
        var.flow.recover_retry = (var.flow.recover_retry or 0) + 1
        if var.flow.recover_retry > 5 then
            -- 疗伤反复失败（多为节流期、平一指 CD 或仓库无药）：本轮不再带着不满的血去做任务，
            -- 返回 1 让上层转练功（练功走 yun_regenerate/yun_recover，不受疗伤节流影响）。
            -- 计数不清零，后续每轮只再试一次疗伤，避免每轮都空跑 5 遍准备流程。
            show("疗伤未能完成，暂停任务转练功", "orange")
            return 1
        end
        wait(0.5)
        return flow_prepare_job()
    else
        var.flow.recover_retry = 0
    end
    -- 气血过低时不接任务、不进战斗，先去练功把血补回来（避免带伤送死）
    local min_qx = config.fight_min_qx
    if type(min_qx) ~= "number" then
        min_qx = 60
    end
    if (state.qx_max or 0) > 0 and (state.qx_pct or 0) < min_qx then
        show("气血过低（"..tostring(state.qx_pct).."%），暂停任务转练功", "orange")
        return 1
    end
    return
end

function flow_do_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow_do_job ］")
    automation.phase = global.phase["任务"]
    var.flow = var.flow or { loop = 0 }
    var.flow.iteration = (var.flow.iteration or 0) + 1
    if var.flow.iteration > 50 then
        show("警告: flow_do_job 迭代次数超过 50，强制退出", "red")
        var.flow.iteration = 0
        var.flow.loop = 0
        return 1
    end
    while true do
        local current_job = config.jobs[global.jid]
        local rc = nil
        if current_job and config.jobs[current_job].enable == true and config.jobs[current_job].active == true then
            if config.jobs[current_job].limit == nil then
                rc = config.jobs[current_job].func()
            elseif (statistics("classify", 1, current_job) or 0) < config.jobs[current_job].limit then
                rc = config.jobs[current_job].func()
            end
            if (rc or 0) < 0 then
                return -1
            end
        end
        if rc == 0 then
            global.jid = 1
            automation.jid = nil
            automation.idle = false
            var.flow.loop = 0
            var.flow.iteration = 0
            if config.skill_prior == true then
                return
            end
            return 0
        end
        if privilege_job(current_job) == true then
            global.jid = 1
        else
            if global.jid == #config.jobs then
                global.jid = 0
            end
            if global.jid + 1 == (automation.jid or 1) then
                global.jid = 0
                automation.jid = nil
                var.flow.loop = var.flow.loop + 1
                if var.flow.loop == 3 then
                    var.flow.loop = 0
                    global.jid = 1
                    var.flow.iteration = 0
                    return 1
                end
            end
            global.jid = global.jid + 1
        end
    end
end

function flow_full_skill()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow_full_skill ］")
    automation.phase = global.phase["练功"]
    if break_event() == true then
        flow_full_skill_checkhp()
        return 1
    end
    automation.skill = true
    local rc = zuanyan()
    if rc < 0 then
        return -1
    elseif rc == 1 or break_event() == true then
        rc = flow_full_skill_checkhp()
        return rc or 1
    end
    rc = lian()
    if rc < 0 then
        return -1
    elseif rc == 1 or break_event() == true then
        rc = flow_full_skill_checkhp()
        return rc or 1
    end
    if automation.skill == true then
        return 1
    end
    return flow_full_skill()
end

function flow_full_skill_checkhp()
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow_full_skill_checkhp ］")
    if automation.skill ~= true then
        if run_enable() < 0 or run_prepare() < 0 then
            return -1
        end
    end
    automation.skill = nil
    return 0
end

function flow_suspend()
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ flow_suspend ］")
    if timer.is_exist("flow_suspend") == false then
        timer.add("flow_suspend", 90, "automation.phase = global.phase['空闲']", nil, {Enable=true, OneShot=true})
    end
    for _,v in ipairs(config.jobs) do
        local jc = config.jobs[v]
        if jc ~= nil and jc.active == true then
            if jc.limit == nil or statistics("classify", 1, v) < jc.limit then
                return
            end
        end
    end
    wait(1)
    if automation.phase == global.phase["空闲"] then
        return
    end
    return flow_suspend()
end

function plan()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ plan ］")
    local list = plan_fight_weapon()
    list = plan_lian_weapon(list)
    if items[config.fight.armor] == nil then
        show("未定义 "..config.fight.armor, "orange")
        return -1
    else
        if items[config.fight.armor].treasure == true and carryon.inventory[config.fight.armor] == nil then
            config.fight.armor = items[config.fight.armor].spare
        end
    end
    list[config.fight.armor] = 1
    for _,v in ipairs(config.fight.others or {}) do
        if items[v] == nil then
            show("未定义 "..v, "orange")
            return -1
        end
        list[v] = 1
    end
    if profile.family == "日月神教" then
        list["黑木令:heimu ling"] = 1
    end
    if profile.family == "明教" then
        list["铁焰令:tieyan ling"] = 1
    end
    if profile.family == "天鹰教" then
        list["天鹰令:tianying ling"] = 1
    end
    if profile.family == "御林军" then
        list["侍卫腰牌:yaopai"] = 1
    end
    if profile.family == "万兽山庄" then
        list["皮帽:wanshou pimao"] = 1
    end
    if table.is_empty(carryon.repository) then
        list["饱腹玉:baofu yu"] = 1
        list["炼心石:lianxin shi"] = 1
    else
        if carryon.repository["饱腹玉"] ~= nil or is_own("饱腹玉:baofu yu") == true then
            list["饱腹玉:baofu yu"] = 1
        else
            list["食盒:shi he"] = 1
            list["牛皮酒袋:jiudai"] = 1
            list["汽锅鸡:qiguo ji"] = 10
        end
        if carryon.repository["炼心石"] ~= nil or is_own("炼心石:lianxin shi") == true then
            list["炼心石:lianxin shi"] = 1
        end
    end
    local need_feed = state.food < 100 or state.drink < 100 or state.food * state.drink == 0
    local box = false
    for k,v in pairs(carryon.container) do
        if v.water == nil then
            local need_get = need_feed
            if not need_get then
                for iname, iitem in pairs(v) do
                    if type(iname) == "string" and type(iitem) == "table" then
                        if list[iname] == nil then
                            need_get = true
                            break
                        end
                    end
                end
            end
            if need_get then
                box = true
                repeat
                    local l = wait_line("get all from "..k,
                              30, nil, nil,
                              "^你上一个动作还没有完成！$|"..
                              "^> $")
                    if l == false then
                        return -1
                    elseif l[0] == "你上一个动作还没有完成！" then
                        if wait_no_busy("halt") < 0 then
                            return -1
                        end
                    else
                        break
                    end
                until false
            end
        end
    end
    if box == true then
        if run_i() < 0 then
            return -1
        end
    end
    local trash = {}
    for k,v in pairs(carryon.inventory) do
        if list[k] == nil and string.match(k, "的头:head$") == nil then
            if items[k] == nil or items[k].reserve ~= true then
                trash[k] = v.count
            end
        end
    end
    local money = 10000
    for k,v in pairs(list) do
        local have = 0
        if carryon.inventory[k] ~= nil then
            have = carryon.inventory[k].count or 0
        end
        if k == "汽锅鸡:qiguo ji" then
            for ckey, c in pairs(carryon.container or {}) do
                if type(c) == "table" then
                    for iname, iitem in pairs(c) do
                        if type(iname) == "string"
                           and (iname == "汽锅鸡:qiguo ji" or iname == "汽锅鸡")
                           and type(iitem) == "table" then
                            have = have + (iitem.count or 0)
                        end
                    end
                end
            end
        end
        if have > v then
            if carryon.inventory[k] ~= nil then
                local excess = have - v
                local drop_from_inventory = math.min(carryon.inventory[k].count or 0, excess)
                if drop_from_inventory > 0 then
                    trash[k] = drop_from_inventory
                end
            end
            list[k] = nil
        elseif have > 0 or carryon.inventory[k] ~= nil then
            list[k] = v - have
            if k == "汽锅鸡:qiguo ji" and list[k] < 8 then
                list[k] = nil
            end
        end
        if (list[k] or 0) > 0 then
            money = money + ((set.max(items[k].price or {}) or 0) * list[k])
        end
        if list[k] == 0 then
            list[k] = nil
        end
    end
    return list,trash,money - carryon.money
end

function prepare_items()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ prepare_items ］")
    local rc = prepare_items_obtain()
    if rc ~= nil then
        return rc
    end
    local jiudai_box = carryon.container["jiudai 1"]
    if is_own("牛皮酒袋:jiudai") == true and jiudai_box ~= nil and (jiudai_box.water == false or (jiudai_box.stage or 0) < 5) then
        if go(959) ~= 0 then
            return -1
        end
        local l = wait_line("fill jiudai",
                            30, nil, nil,
                            "^你将手中的牛皮酒袋放入水槽，灌满了水。$")
        if wait_no_busy() < 0 then
            return -1
        end
    end
    for _,v in ipairs(config.fight.others or {}) do
        run("wear "..items[v].id)
    end
    if run_hp() < 0 then
        return -1
    end
    if state.food < 100 or state.drink < 100 or state.food * state.drink == 0 then
        if feed("full") < 0  then
            return -1
        end
    end
    if is_own("食盒:shi he") == true then
        local qiguo = carryon.inventory["汽锅鸡:qiguo ji"]
        if qiguo ~= nil and (qiguo.count or 0) > 0 then
            local box_key
            for ckey, _ in pairs(carryon.container or {}) do
                if type(ckey) == "string" and string.match(ckey, "^shi he") then
                    box_key = ckey
                    break
                end
            end
            box_key = box_key or "shi he 1"
            if pack(box_key, {["汽锅鸡:qiguo ji"] = qiguo.count}) < 0 then
                return -1
            end
        end
    end
    return 0
end

function prepare_items_obtain(visited)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ prepare_items_obtain ］")
    visited = visited or {}
    local obtain, trash, expense = plan()
    if type(obtain) ~= "table" then
        return -1
    end
    trash["铁焰令:tieyan ling"] = nil
    trash["天鹰令:tianying ling"] = nil
    trash["黑木令:heimu ling"] = nil
    trash["侍卫腰牌:yaopai"] = nil
    trash["皮帽:wanshou pimao"] = nil
    if automation.statistics.processing["嵩山任务"] ~= nil then
        trash["面罩:mian zhao"] = nil
    end
    if drop(trash) < 0 then
        return -1
    end
    if expense > 0 then
        if draw(expense) ~= 0 then
            return -1
        end
    elseif expense < -110000 then
        if deposit(math.abs(expense + 10000)) < 0 then
            return -1
        end
    end
    local rc = aquire(obtain)
    if rc ~= 0 then
        local fallback_map = {}
        local has_fallback = false
        for k, v in pairs(obtain) do
            if items[k] ~= nil and items[k].group == "weapon" and items[k].spare ~= nil
               and visited[items[k].spare] ~= true then
                fallback_map[k] = items[k].spare
                has_fallback = true
            end
        end
        if has_fallback then
            for old_w, new_w in pairs(fallback_map) do
                visited[new_w] = true
            end
            for _, job_cfg in pairs(config.fight) do
                if type(job_cfg) == "table" and job_cfg.weapon ~= nil then
                    for i = 1, #job_cfg.weapon do
                        local w = job_cfg.weapon[i]
                        if fallback_map[w] ~= nil then
                            job_cfg.weapon[i] = fallback_map[w]
                        end
                    end
                end
            end
            for old_w, new_w in pairs(fallback_map) do
                local old_type = items[old_w] and items[old_w].type
                if old_type ~= nil and config.lian.weapon[old_type] == old_w then
                    config.lian.weapon[old_type] = new_w
                end
            end
            return prepare_items_obtain(visited)
        else
            return -1
        end
    end
    return
end

function plan_fight_weapon()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ plan_fight_weapon ］")
    local list = {}
    for k,v in pairs(config.fight) do
        if  v.weapon ~= nil and (k == "通用" or (config.jobs[k] or {}).enable == true) then
            local fight_weapon = {}
            if v.weapon[1] == "" then
                fight_weapon["圣阿武契的战书:santa glove"] = 1
            else
                if fight_weapon["圣阿武契的战书:santa glove"] == nil then
                    if v.performs ~= nil then
                        fight_weapon["圣阿武契的战书:santa glove"] = 1
                    end
                end
                if items[v.weapon[1]] ~= nil then
                    if items[v.weapon[1]].treasure == true then
                        if carryon.inventory[v.weapon[1]]
                           or carryon.repository[items[v.weapon[1]].name] ~= nil
                           or is_own(v.weapon[1]) == true then
                            fight_weapon[v.weapon[1]] = items[v.weapon[1]].count or 1
                            if v.weapon[1] == "金轮:jin lun" then
                                fight_weapon["打铁锤:datie chui"] = 1
                            else
                                fight_weapon[items[v.weapon[1]].spare] = 1
                            end
                        else
                            v.weapon[1] = items[v.weapon[1]].spare
                        end
                    end
                    if items[v.weapon[1]].treasure ~= true then
                        if items[v.weapon[1]].id == "fa lun" then
                            fight_weapon[v.weapon[1]] = 5
                            fight_weapon["打铁锤:datie chui"] = 1
                        else
                            if string.match(v.weapon[1], "personal ") then
                                fight_weapon[v.weapon[1]] = 1
                                fight_weapon[items[v.weapon[1]].spare] = 1
                            else
                                fight_weapon[v.weapon[1]] = 2
                            end
                        end
                    end
                else
                    show("未定义 "..v.weapon[1], "orange")
                    return -1
                end
                if (v.weapon[2] or "") ~= "" then
                    if fight_weapon[v.weapon[2]] ~= nil then
                        if v.weapon[2] ~= "金轮:jin lun" and
                           v.weapon[2] ~= "铜轮:fa lun" and
                           v.weapon[2] ~= "法轮:fa lun" then
                            fight_weapon[v.weapon[2]] = fight_weapon[v.weapon[2]] + 1
                        end
                    else
                        if items[v.weapon[2]] ~= nil then
                            if items[v.weapon[2]].treasure == true then
                                if carryon.inventory[v.weapon[2]] ~= nil
                                   or carryon.repository[items[v.weapon[2]].name] ~= nil
                                   or is_own(v.weapon[2]) == true then
                                    fight_weapon[v.weapon[2]] = items[v.weapon[2]].count or 1
                                    if v.weapon[2] == "金轮:jin lun" then
                                        fight_weapon["打铁锤:datie chui"] = 1
                                    else
                                        fight_weapon[items[v.weapon[2]].spare] = 1
                                    end
                                else
                                    v.weapon[2] = items[v.weapon[2]].spare
                                    if v.weapon[1] == "铜轮:fa lun" and v.weapon[1] == v.weapon[2] then
                                        v.weapon[2] = "法轮:fa lun"
                                    end
                                end
                            end
                            if items[v.weapon[2]].treasure ~= true then
                                if items[v.weapon[2]].id == "fa lun" then
                                    fight_weapon[v.weapon[2]] = 5
                                    fight_weapon["打铁锤:datie chui"] = 1
                                else
                                    if string.match(v.weapon[2], "personal ") then
                                        fight_weapon[v.weapon[2]] = 1
                                        fight_weapon[items[v.weapon[2]].spare] = 1
                                    else
                                        fight_weapon[v.weapon[2]] = 2
                                    end
                                end
                            end
                        else
                            show("未定义 "..v.weapon[2], "orange")
                            return -1
                        end
                    end
                end
            end
            for i,j in pairs(fight_weapon) do
                list[i] = math.max(j, (list[j] or 0))
                if config.lian.weapon[items[i].type] == nil then
                    config.lian.weapon[items[i].type] = i
                end
            end
        end
    end
    return list
end

function plan_lian_weapon(list)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ plan_lian_weapon ］参数：list = "..table.tostring(list))
    for _,v in ipairs(config.lian) do
        if set.has({"sword", "blade", "hammer", "stick", "club", "axe", "whip", "pike", "staff", "hook", "stroke"}, v) then
            if config.lian.weapon[v] == nil then
                config.lian.weapon[v] = lian_weapon[v]
            end
            list[config.lian.weapon[v]] = math.max(1, (list[config.lian.weapon[v]] or 0))
        end
    end
    return list
end

function prepare_skills()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ prepare_skills ］")
    local cfg,skill_id = {},{}
    if io.exists(get_work_path().."skills.cfg") then
        cfg = table.load(get_work_path().."skills.cfg")
    end
    if table.is_empty(cfg) then
        if sync_skills() < 0 then
            return -1
        else
            return 0
        end
    end
    local check_enable = false
    for k,v in pairs(skills.enable) do
        if cfg[k] ~= nil then
            if cfg[k][2] ~= v.name then
                check_enable = true
                run("enable "..k.." "..cfg[k][1])
            end
            skill_id[k] = cfg[k][1]
            cfg[k] = nil
        end
    end
    local prepare = set.pop(cfg)
    for k,v in pairs(cfg) do
        check_enable = true
        run("enable "..k.." "..v[1])
        skill_id[k] = cfg[k][1]
    end
    local current_prepare = table.keys(skills.prepare)
    if not set.eq(current_prepare, prepare) then
        if #set.inter(current_prepare, prepare) < #current_prepare then
            run("prepare none")
        else
            prepare = set.compl(prepare, current_prepare)
        end
        if #prepare > 0 then
            prepare[1] = skill_id[prepare[1]]
            if prepare[2] ~= nil then
                prepare[2] = skill_id[prepare[2]]
            end
            run("prepare "..set.concat(prepare, " "))
        end
        if run_prepare() < 0 then
            return -1
        end
    end
    if check_enable == true then
        if run_enable() < 0 then
            return -1
        end
    end
    return 0
end

function sync_skills()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ sync_skills ］")
    if run_enable() < 0 then
        return -1
    end
    if run_prepare() < 0 then
        return -1
    end
    local special = {}
    for k,v in pairs(skills.special) do
        special[v.name] = k
    end
    local cfg = {{}}
    for k,v in pairs(skills.enable) do
        if v.name ~= "无" then
            cfg[k] = {special[v.name], v.name}
        end
    end
    for k,v in pairs(skills.prepare) do
        set.append(cfg[1], k)
    end
    table.save(get_work_path().."skills.cfg", cfg)
    return 0,cfg
end

function privilege_job(job)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ privilege_job ］参数：job = "..tostring(job))
    local current_index = set.index_of(config.jobs, job)
    if not current_index then return false end
    for k, v in ipairs(config.jobs) do
        if k >= current_index then
            break
        end
        if config.jobs[v].enable and config.jobs[v].active then
            if (config.jobs[v].limit == nil) or
                (statistics("classify", 1, v) < config.jobs[v].limit) then
                 return true
            end
        end
    end
    return false
end

function break_event()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ break_event ］")
    if automation.phase ~= nil then
        if automation.phase == global.phase["练功"] then
            if config.jobs["门派任务"] and config.jobs["门派任务"].active == true then
                return true
            end
            if config.skill_prior == false then
                for _, v in ipairs(config.jobs) do
                    local jc = config.jobs[v]
                    if jc and jc.enable == true and jc.active == true then
                        if jc.limit == nil or statistics("classify", 1, v) < jc.limit then
                            return true
                        end
                    end
                end
            end
        end
        if automation.phase == global.phase["任务"] then
            if var.job ~= nil then
                if var.job.bevent == true then
                    return true
                end
                if config.jobs[global.jid] == "门派任务" then
                    if (config.jobs["门派任务"].phase or 0) == 2 then
                        return true
                    end
                    if (config.jobs["门派任务"].phase or 0) >= 4 then
                        return true
                    end
                end
                if config.jobs[global.jid] == "飞马镖局" then
                    if (config.jobs["飞马镖局"].phase or 0) >= 3 then
                        return true
                    end
                    if var.job.enemy.count > 0 or var.job.addenemy.count > 0 then
                        return true
                    end
                    if config.jobs["飞马镖局"].path[config.jobs["飞马镖局"].biaoche].next == nil then
                        return true
                    end
                end
            end
        end
    end
    return false
end

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")