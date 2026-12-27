local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

local SEARCH_LOCATIONS = {
    "雅南山", "陵伽山", "紫山", "积石山", "大青山", "绿玉河", "燕然渡",
    "通天河", "末南山", "白龙堆", "巴达克山", "星子山", "龙泉谷",
    "兜衔山", "倚南山", "榆树泉", "随北山", "摩黎山", "新开泉"
}

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

config.jobs["巡山任务"] = config.jobs["巡山任务"] or {}

if automation.timer["xunshan_cd"] ~= nil then
    config.jobs["巡山任务"].active = false
    local seconds = math.max(0.001, automation.timer["xunshan_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["xunshan_cd"], seconds)
    automation.timer["xunshan_cd"] = nil
else
    config.jobs["巡山任务"].active = true
end

if config.jobs["巡山任务"].phase and config.jobs["巡山任务"].phase >= 2 then
    config.jobs["巡山任务"].phase = 1
    config.jobs["巡山任务"].enemy_name = nil
    config.jobs["巡山任务"].enemy_id = nil
end

function xunshan_cleanup()
    trigger.delete_group("xunshan_job")
    trigger.delete_group("xunshan_fight")
    trigger.delete_group("xunshan_win1")
    trigger.delete_group("xunshan_win2")
    var.xunshan_win = nil
    config.jobs["巡山任务"].enemy_name = nil
    config.jobs["巡山任务"].enemy_id = nil
end

function enable_xunshan_job()
    xunshan_cleanup()
    timer.delete_group("xunshan_job")
end

function disable_xunshan_job()
    xunshan_cleanup()
    timer.delete_group("xunshan_job")
end

function xunshan_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job ］")
    automation.idle = false
    if var.job == nil or var.job.name ~= "巡山任务" then
        var.job = { name = "巡山任务" }
        var.job.statistics = { name = "巡山任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
    else
        var.job.statistics = var.job.statistics or { name = "巡山任务" }
        var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
        var.job.statistics.exp = var.job.statistics.exp or state.exp
        var.job.statistics.pot = var.job.statistics.pot or state.pot
    end
    if config.jobs["巡山任务"].phase == nil then
        config.jobs["巡山任务"].phase = phase["任务获取"]
    end
    if config.jobs["巡山任务"].phase == phase["任务获取"] then
        local rc = xunshan_job_p1()
        if rc ~= nil then return xunshan_job_return(rc) end
    end
    if config.jobs["巡山任务"].phase == phase["任务执行"] then
        local rc = xunshan_job_p2()
        if rc ~= nil then return xunshan_job_return(rc) end
    end
    if config.jobs["巡山任务"].phase == phase["任务完成"] then
        return xunshan_job_return(xunshan_job_p3())
    end
    if config.jobs["巡山任务"].phase == phase["任务失败"] then
        return xunshan_job_return(xunshan_job_p4())
    end
end

function xunshan_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job_return ］参数：rc = "..tostring(rc))
    xunshan_cleanup()
    timer.delete_group("xunshan_job")
    if var.job == nil or var.job.name ~= "巡山任务" then
        return rc
    end
    statistics_append("巡山任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["巡山任务"] == nil
        and last ~= nil
        and last.name == "巡山任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["巡山任务"].active = false
            timer.delete("xunshan_cd")
            timer.add("xunshan_cd", 1800, "config.jobs['巡山任务'].active = true", "xunshan_cd", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

function xunshan_set_cooldown(seconds)
    config.jobs["巡山任务"].active = false
    timer.delete("xunshan_cd")
    timer.add("xunshan_cd", seconds, "config.jobs['巡山任务'].active = true", "xunshan_cd", {Enable=true, OneShot=true})
end

function xunshan_go_peng()
    if env.current.id[1] == 564 then
        return 0
    end
    return go(564)
end

function xunshan_find_peng()
    run("look")
    wait(0.3)
    for _, obj in ipairs(env.current.objs or {}) do
        if string.find(obj, "彭莹玉", 1, true) then
            local _, _, inner = string.find(obj, "%((.-)%)")
            if inner then return string.lower(inner) end
        end
    end
    return nil
end

function xunshan_get_enemy_id(enemy_name)
    local enemy_id
    local l = wait_line("look", 3, nil, nil,
        "^[> ]*.*?" .. enemy_name .. "\\(([A-Za-z][^)]*)\\)")
    if l and l[1] then
        enemy_id = string.lower(trim(l[1]))
        show("\n匹配到敌人：" .. enemy_name .. " (" .. enemy_id .. ")", "green")
    end
    return enemy_id
end

function xunshan_win_handler()
    if var.job == nil or var.job.name ~= "巡山任务" then return end
    var.xunshan_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    trigger.delete_group("xunshan_win1")
    trigger.delete_group("xunshan_win2")
    jia_min()
end

function xunshan_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job_p1 ］")
    local rc = xunshan_go_peng()
    if rc ~= 0 then return rc end
    local peng_id = xunshan_find_peng()
    if not peng_id then
        show("\n未找到彭莹玉，任务失败，冷却 3 分钟", "red")
        xunshan_set_cooldown(180)
        config.jobs["巡山任务"].phase = phase["任务获取"]
        config.jobs["巡山任务"].enemy_name = nil
        config.jobs["巡山任务"].enemy_id = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    end
    local l = wait_line("ask " .. peng_id .. " about job", 30, nil, nil,
        "^彭莹玉说道：快去吧。$|"..
        "^彭莹玉说道：你先前的工作还没有完成呢。$|"..
        "^彭莹玉说道：这位.*并非明教中人.*$|"..
        "^彭莹玉说道：这位.*功力不足.*$|"..
        "^彭莹玉说道：你身为明教弟子.*$|"..
        "^这里没有 .+ 这个人。$|"..
        "^但是很显然的，彭莹玉现在的状况没有办法给你任何答覆。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "快去吧") then
        show("\n领取巡山任务成功", "green")
        config.jobs["巡山任务"].phase = phase["任务执行"]
        return
    elseif string.match(l[0], "先前的工作还没有完成") then
        run("ask " .. peng_id .. " about abandon")
        wait(1)
        return xunshan_job_p1()
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return xunshan_job_p1()
    elseif string.match(l[0], "彭莹玉现在的状况没有办法给你任何答覆") then
        show("\n彭莹玉无法答覆，任务失败，冷却 3 分钟", "red")
        xunshan_set_cooldown(180)
        config.jobs["巡山任务"].phase = phase["任务获取"]
        config.jobs["巡山任务"].enemy_name = nil
        config.jobs["巡山任务"].enemy_id = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    else
        show("\n无法领取巡山任务：" .. l[0], "red")
        return xunshan_job_p4()
    end
end

function xunshan_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job_p2 ］")
    for _, location in ipairs(SEARCH_LOCATIONS) do
        show("\n前往：" .. location, "yellow")
        local rc = go(location)
        if rc ~= 0 then
            show("无法前往 " .. location .. "，跳过", "yellow")
        else
            local l = wait_line("search", 2, nil, nil, "^(.+)对着你怒吼：“居然被你发现了，那你就去死吧。”$")
            if l == false then
                show("未发现敌人，前往下一个地点", "yellow")
            elseif string.match(l[0], "对着你怒吼") then
                local enemy_name = l[1]
                show("\n发现入侵者：" .. enemy_name, "yellow")
                config.jobs["巡山任务"].enemy_name = enemy_name
                return xunshan_fight_enemy(enemy_name)
            end
        end
    end
    show("\n所有地点搜索完毕，未发现入侵者，任务失败", "red")
    return xunshan_job_p4()
end

function xunshan_fight_enemy(enemy_name)
    local enemy_id = xunshan_get_enemy_id(enemy_name)
    if not enemy_id then
        show("\n无法获取敌人ID，放弃任务", "red")
        return xunshan_job_p4()
    end
    config.jobs["巡山任务"].enemy_id = enemy_id
    show("\n敌人ID：" .. enemy_id, "green")
    trigger.delete_group("xunshan_fight")
    trigger.delete_group("xunshan_win1")
    trigger.delete_group("xunshan_win2")
    var.xunshan_win = false
    trigger.add("xunshan_win1", "xunshan_win_handler()", "xunshan_win1", {Enable=true}, 99,
        "^你大手一挥：“同志们辛苦了，将" .. enemy_name .. "带回去交给杨左使发落。”$")
    trigger.add("xunshan_win2", "xunshan_win_handler()", "xunshan_win2", {Enable=true}, 99,
        "^明教弟子上前将" .. enemy_name .. "捆了起来，用扁担挑着带回明教总坛，不时还被某个弟子抽几鞭子。$")
    local kill_resp = wait_line("kill " .. enemy_id, 30, nil, nil,
        "^你对著.*喝道：.*$|"..
        "^这里没有这个人。$|"..
        "^你现在正忙着呢。$|"..
        "^这里不准战斗。$")
    if kill_resp == false then
        trigger.delete_group("xunshan_fight")
        trigger.delete_group("xunshan_win1")
        trigger.delete_group("xunshan_win2")
        return xunshan_job_p4()
    elseif string.match(kill_resp[0], "这里没有这个人") then
        trigger.delete_group("xunshan_fight")
        trigger.delete_group("xunshan_win1")
        trigger.delete_group("xunshan_win2")
        show("\n敌人已消失，重新 search", "yellow")
        return xunshan_job_p2()
    elseif string.match(kill_resp[0], "这里不准战斗") then
        trigger.delete_group("xunshan_fight")
        trigger.delete_group("xunshan_win1")
        trigger.delete_group("xunshan_win2")
        show("\n该地点禁止战斗，放弃任务", "yellow")
        return xunshan_job_p4()
    end
    if var.job and enemy_name and enemy_name ~= "" then
        var.job.enemy_name = ".*?"..enemy_name
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
        recover(config.job_nl)
    end
    trigger.delete_group("xunshan_fight")
    trigger.delete_group("xunshan_win1")
    trigger.delete_group("xunshan_win2")
    if var.xunshan_win or fc == 0 then
        show("\n巡山任务完成！", "green")
        config.jobs["巡山任务"].phase = phase["任务完成"]
        return
    else
        show("\n战斗失败！", "red")
        return xunshan_job_p4()
    end
end

function xunshan_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job_p3 ］")
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    config.jobs["巡山任务"].phase = phase["任务获取"]
    config.jobs["巡山任务"].enemy_name = nil
    config.jobs["巡山任务"].enemy_id = nil
    var.job.statistics.result = "成功"
    return 0
end

function xunshan_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xunshan_job_p4 ］")
    local rc = xunshan_go_peng()
    if rc ~= 0 then return rc end
    local peng_id = xunshan_find_peng()
    if peng_id then
        wait_line("ask " .. peng_id .. " about abandon", 10, nil, nil,
            "^彭莹玉说道：.*$|"..
            "^这里没有 .+ 这个人。$|"..
            "^但是很显然的，彭莹玉现在的状况没有办法给你任何答覆。$")
    end
    config.jobs["巡山任务"].phase = phase["任务获取"]
    config.jobs["巡山任务"].enemy_name = nil
    config.jobs["巡山任务"].enemy_id = nil
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

config.jobs["巡山任务"].func = xunshan_job
config.jobs["巡山任务"].efunc = enable_xunshan_job
config.jobs["巡山任务"].dfunc = disable_xunshan_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")