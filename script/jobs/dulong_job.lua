local JOB_NAME      = "毒龙任务"
local COOLDOWN      = 3600
local MAX_TIMES     = 3
local MIN_DULONG_LV = 120
local MIN_STORED_POT = 100000
local SLEEP_ROOM    = 1108
local BANK_ROOM     = 2399
local POT_EXTRA     = 20000

-- 不在 config/char 中注册，参照龙象破障任务按毒龙大法等级自动启用
if config.jobs[JOB_NAME] == nil then
    config.jobs[JOB_NAME] = { active = true, name = "dulong_job", enable = true }
end
local dulong_registered = false
for _, v in ipairs(config.jobs) do
    if v == JOB_NAME then
        dulong_registered = true
        break
    end
end
if not dulong_registered then
    table.insert(config.jobs, 2, JOB_NAME)
end
config.jobs[JOB_NAME].enable = true

if automation.timer["dulong_job_cd"] ~= nil then
    config.jobs[JOB_NAME].active = false
    local seconds = math.max(0.001, automation.timer["dulong_job_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["dulong_job_cd"], seconds)
    automation.timer["dulong_job_cd"] = nil
else
    config.jobs[JOB_NAME].active = true
end

local function dulong_job_has_skill()
    return skills.special["dulong-dafa"] ~= nil
        and skills.special["dulong-dafa"].level ~= nil
        and skills.special["dulong-dafa"].level >= MIN_DULONG_LV
end

local function dulong_job_has_enough_pot()
    return (tonumber(profile.pot) or 0) > MIN_STORED_POT
end

local function dulong_job_force_id(name)
    for k,v in pairs(skills.special) do
        if v.name == name then
            return k
        end
    end
    return nil
end

local ENABLE_PATTERN = "^你从现在起用(\\S+)作为基本内功的特殊技能。$|"..
                       "^你将从现在起用(\\S+)作为基本内功。$|"..
                       "^你.*作为基本内功.*$|"..
                       "^你目前还没有任何为 中断事件 的变量设定。$"

function dulong_job_done(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_done ］参数：rc = "..tostring(rc))
    if var.job ~= nil then
        if var.job.statistics ~= nil then
            var.job.statistics.pot = state.pot
            var.job.statistics.result = (rc == 0) and "成功" or "失败"
        end
        statistics_append(JOB_NAME)
        var.job = nil
    end
    var.dulong = nil
    return rc
end

function dulong_job_restore(rc, set_cd)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_restore ］参数：rc = "..tostring(rc)..", set_cd = "..tostring(set_cd))
    local st = var.dulong or {}
    if st.switched == true and st.ori_dulong ~= true then
        if st.force_id == nil then
            show("未记录原内功，无法恢复", "red")
            rc = -1
        else
            local l = wait_line("enable force "..st.force_id, 30, nil, 10, ENABLE_PATTERN)
            if l == false then
                show("恢复原内功失败："..tostring(st.force_name), "red")
                rc = -1
            elseif string.match(l[0], "中断事件") ~= nil then
                rc = -1
            end
        end
        if run_hp() < 0 then
            rc = -1
        end
        local l = wait_line("w;sleep", 45, nil, 10, "^\\s*你一觉醒来，只觉精力充沛。该活动一下了。\\s*$")
        if l == false then
            show("返回睡房休息超时", "red")
            rc = -1
        end
    end
    if set_cd == true then
        config.jobs[JOB_NAME].active = false
        timer.add("dulong_job_cd", COOLDOWN,
                  "config.jobs['"..JOB_NAME.."'].active = true", "dulong_job", { Enable = true, OneShot = true })
        show("毒龙任务结束，冷却 "..tostring(COOLDOWN).." 秒", "yellow")
    end
    return dulong_job_done(rc)
end

function dulong_job_handle(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_handle ］参数：rc = "..tostring(rc))
    if rc == nil then
        return
    end
    local switched = (var.dulong ~= nil and var.dulong.switched == true)
    if rc > 0 then
        if switched == true then
            return dulong_job_restore(0, true)
        end
        return dulong_job_done(0)
    end
    if switched == true then
        return dulong_job_restore(rc, false)
    end
    return dulong_job_done(rc)
end

function dulong_job_prepare_pot()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_prepare_pot ］")
    local need = (state.pot_max or 0) + POT_EXTRA - (state.pot or 0)
    if need <= 0 then
        return
    end
    local rc = go(BANK_ROOM)
    if rc ~= 0 then
        return rc
    end
    local l = wait_line("qu "..tostring(need), 30, nil, 10, "^你取出了(\\d+)点潜能。$")
    if l == false then
        return -1
    end
    state.pot = (state.pot or 0) + tonumber(l[1] or 0)
    if wait_line(nil, 30, nil, 10, "^你当前储存的潜能有\\d+点。$") == false then
        return -1
    end
end

function dulong_job_after_sleep()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_after_sleep ］")
    if run_hp() < 0 then
        return -1
    end
    run("e")
    wait(0.3)
end

function dulong_job_switch_force()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_switch_force ］")
    local rc = go(SLEEP_ROOM)
    if rc ~= 0 then
        return rc
    end
    local name = (((skills or {}).enable or {}).force or {}).name or "无"
    var.dulong.force_name  = name
    var.dulong.force_id    = dulong_job_force_id(name)
    var.dulong.ori_dulong  = (name == "毒龙大法")
    if var.dulong.ori_dulong == true then
        show("当前内功已是毒龙大法，跳过切换与休息", "green")
        return
    end
    if name == "九阳神功" then
        local l = wait_line("exert sangong", 30, nil, 10,
                            "^你的九阳神功运行完毕，将内力收回丹田。$|"..
                            "^你没有运用九阳神功。$|"..
                            "^你目前还没有任何为 中断事件 的变量设定。$")
        if l == false then
            return -1
        elseif string.match(l[0], "中断事件") ~= nil then
            return 1
        elseif string.match(l[0], "没有运用九阳神功") ~= nil then
            show("九阳神功未运用，视同散功成功", "yellow")
        end
        wait(3)
    end
    var.dulong.switched = true
    local l = wait_line("enable force dulong-dafa;sleep", 30, nil, 10, ENABLE_PATTERN)
    if l == false then
        return -1
    elseif string.match(l[0], "中断事件") ~= nil then
        return 1
    end
    l = wait_line(nil, 45, nil, 10, "^\\s*你一觉醒来，只觉精力充沛。该活动一下了。\\s*$")
    if l == false then
        show("等待 sleep 结束反馈超时", "red")
        return -1
    end
    return dulong_job_after_sleep()
end

function dulong_job_dazuo()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_dazuo ］")
    if run_hp() < 0 then
        return -1
    end
    local target
    if profile.family == "神龙教" then
        -- 神龙教只需内力 > 最大内力 1/3 且 > 1100，取两下限较大者再加 1 保证严格大于
        target = math.max(math.floor((state.nl_max or 0) / 3), 1100) + 1
    else
        target = math.floor((state.nl_max or 0) * 1.5) + 100
    end
    local rc = dazuo(target, "dulong")
    if rc < 0 then
        return -1
    elseif rc == 1 then
        return 1
    end
    if run_hp() < 0 then
        return -1
    end
    if state.nl < target then
        show("毒龙打坐未达标：内力 "..tostring(state.nl).."/"..tostring(target), "orange")
        return 1
    end
    show("毒龙任务打坐完成：内力 "..tostring(state.nl).."/"..tostring(target), "green")
end

function dulong_job_convert(times)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job_convert ］参数：times = "..tostring(times))
    times = times or 0
    if times >= MAX_TIMES then
        return
    end
    if wait_no_busy() < 0 then
        return -1
    end
    local before = state.exp or 0
    local l = wait_line("yun exps", 30, nil, 10,
                        "^\\s*你运用毒龙大法将(\\d+)潜能转换为(\\d+)经验。\\s*$|"..
                        "^你现在正忙着呢。$|"..
                        "^你正忙着呢。$|"..
                        "^你正忙着呢，先忍忍吧。$|"..
                        "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                        "^战斗中无法转换！$|"..
                        "^你的毒龙大法为还不够。$|"..
                        "^你现在不能要转换！$|"..
                        "^你的内力不够。$|"..
                        "^你的精力不够。$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$")
    if l == false then
        return -1
    end
    if string.match(l[0], "忙着") ~= nil or string.match(l[0], "上一个动作还没有完成") ~= nil then
        if wait_no_busy() < 0 then
            return -1
        end
        return dulong_job_convert(times)
    end
    if string.match(l[0], "中断事件") ~= nil or string.match(l[0], "战斗中无法转换") ~= nil then
        return 1
    end
    if string.match(l[0], "毒龙大法为还不够") ~= nil then
        show("毒龙大法等级不足，结束毒龙任务", "orange")
        return
    end
    if string.match(l[0], "不够") ~= nil or string.match(l[0], "你现在不能要转换") ~= nil then
        show("潜能或内力不足，结束本次毒龙转换："..l[0], "orange")
        return
    end
    if wait_no_busy() < 0 then
        return -1
    end
    if run_hp() < 0 then
        return -1
    end
    local gained = (state.exp or 0) - before
    show("本次获得 "..tostring(gained).." 经验。", "yellow")
    if gained <= 0 then
        return
    end
    return dulong_job_convert(times + 1)
end

function dulong_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_job ］")
    automation.idle = false
    if var.job ~= nil and var.job.name ~= JOB_NAME then
        return -1
    end
    var.job = var.job or { name = JOB_NAME }
    var.job.statistics = var.job.statistics or { name = JOB_NAME }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    var.dulong = {}
    if dulong_job_has_skill() == false then
        show("毒龙大法等级不足 "..tostring(MIN_DULONG_LV).." 级，跳过毒龙任务", "orange")
        config.jobs[JOB_NAME].active = false
        var.job.statistics = nil
        return dulong_job_done(0)
    end
    if dulong_job_has_enough_pot() == false then
        show("储存潜能不足 "..tostring(MIN_STORED_POT).."，跳过毒龙任务", "orange")
        config.jobs[JOB_NAME].active = false
        var.job.statistics = nil
        return dulong_job_done(0)
    end
    local rc = dulong_job_prepare_pot()
    if rc ~= nil then
        return dulong_job_handle(rc)
    end
    rc = dulong_job_switch_force()
    if rc ~= nil then
        return dulong_job_handle(rc)
    end
    rc = dulong_job_dazuo()
    if rc ~= nil then
        if rc > 0 then
            return dulong_job_restore(0, true)
        end
        return dulong_job_restore(rc, false)
    end
    rc = dulong_job_convert()
    if rc ~= nil then
        if rc > 0 then
            return dulong_job_restore(0, true)
        end
        return dulong_job_restore(rc, false)
    end
    return dulong_job_restore(0, true)
end

config.jobs[JOB_NAME] = config.jobs[JOB_NAME] or { name = "dulong_job", active = true, enable = true }
config.jobs[JOB_NAME].func = dulong_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
