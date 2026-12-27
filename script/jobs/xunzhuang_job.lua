local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

local BAITUO_ZONES = { "西域白驼山" }
local XINYI_NAME   = "辛遗"

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

config.jobs["巡庄任务"] = config.jobs["巡庄任务"] or {}

if automation.timer["xunzhuang_cd"] ~= nil then
    config.jobs["巡庄任务"].active = false
    local seconds = math.max(0.001,
        automation.timer["xunzhuang_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["xunzhuang_cd"], seconds)
    automation.timer["xunzhuang_cd"] = nil
else
    config.jobs["巡庄任务"].active = true
end

if config.jobs["巡庄任务"].phase and config.jobs["巡庄任务"].phase >= 2 then
    config.jobs["巡庄任务"].phase        = 1
    config.jobs["巡庄任务"].killer_name  = nil
    config.jobs["巡庄任务"].killer_id    = nil
    config.jobs["巡庄任务"].search_count = 0
end

function enable_xunzhuang_job()
    trigger.delete_group("xunzhuang_job")
end

function disable_xunzhuang_job()
    trigger.delete_group("xunzhuang_job")
end

function xunzhuang_win()
    var.xunzhuang_win = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
end

function xunzhuang_job()
    automation.idle = false
    var.job = var.job or { name = "巡庄任务" }
    var.job.statistics = var.job.statistics or { name = "巡庄任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    if config.jobs["巡庄任务"].phase == nil then
        config.jobs["巡庄任务"].phase = phase["任务获取"]
    end
    if config.jobs["巡庄任务"].phase == phase["任务获取"] then
        local rc = xunzhuang_job_p1()
        if rc ~= nil then return xunzhuang_job_return(rc) end
    end
    if config.jobs["巡庄任务"].phase == phase["任务执行"] then
        local rc = xunzhuang_job_p2()
        if rc ~= nil then return xunzhuang_job_return(rc) end
    end
    if config.jobs["巡庄任务"].phase == phase["任务完成"] then
        return xunzhuang_job_return(xunzhuang_job_p3())
    end
    if config.jobs["巡庄任务"].phase == phase["任务失败"] then
        return xunzhuang_job_return(xunzhuang_job_p4())
    end
end

function xunzhuang_job_return(rc)
    if var.job == nil then return rc end
    trigger.disable_group("xunzhuang_job")
    config.jobs["巡庄任务"].killer_name  = nil
    config.jobs["巡庄任务"].killer_id    = nil
    config.jobs["巡庄任务"].search_count = 0
    var.job.spare = nil
    statistics_append("巡庄任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["巡庄任务"] == nil
        and last ~= nil
        and last.name == "巡庄任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["巡庄任务"].active = false
            timer.add("xunzhuang_cd", 1800, "config.jobs['巡庄任务'].active = true", "xunzhuang_job", { Enable = true, OneShot = true })
        end
    end
    var.job = nil
    return rc
end

function xunzhuang_get_search_rooms(exclude_nojob)
    local rooms = get_room_id_by_zones(BAITUO_ZONES)
    if rooms == nil then
        return {}
    end
    if exclude_nojob == true and #rooms > 0 then
        rooms = get_room_id_by_tag("nojob", rooms, "exclude")
    end
    return rooms or {}
end

function xunzhuang_find_xinyi()
    run("look")
    wait(0.5)
    for _, obj in ipairs(env.current.objs or {}) do
        if string.find(obj, XINYI_NAME, 1, true) then
            local _, _, inner = string.find(obj, "%((.-)%)")
            if inner then return string.lower(inner) end
        end
    end
    local rooms = xunzhuang_get_search_rooms(false)
    for _, room in ipairs(rooms) do
        if go(room) == 0 then
            for _, obj in ipairs(env.current.objs or {}) do
                if string.find(obj, XINYI_NAME, 1, true) then
                    local _, _, inner = string.find(obj, "%((.-)%)")
                    if inner then return string.lower(inner) end
                end
            end
        end
    end
    return nil
end

function xunzhuang_get_enemy_id(enemy_name)
    local enemy_id
    local l = wait_line("look", 3, nil, nil,
        "^[> ]*.*?" .. enemy_name .. "\\(([A-Za-z][^)]*)\\)")
    if l and l[1] then
        enemy_id = string.lower(trim(l[1]))
        show("\n匹配到入侵者：" .. enemy_name .. " (" .. enemy_id .. ")", "green")
    end
    return enemy_id
end

function xunzhuang_job_p1()
    local xinyi_id = xunzhuang_find_xinyi()
    if not xinyi_id then
        show("\n未找到辛遗，任务失败", "yellow")
        return xunzhuang_job_p4()
    end
    run("follow " .. xinyi_id)
    wait(0.3)
    local l = wait_line("ask " .. xinyi_id .. " about 外敌入侵", 30, nil, nil,
        "^看起来(.+)想杀死你！$|"..
        "^辛遗说道：阁下是不是来入侵我白驼山庄的？$|"..
        "^辛遗说道：让我先喘口气.*$|"..
        "^辛遗说道：您说的是，这里可不能让外敌进入。$|"..
        "^这里没有 .+ 这个人。$|"..
        "^但是很显然的，辛遗现在的状况没有办法给你任何答覆。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    end
    if string.match(l[0], "想杀死你") then
        local killer_name = l[1]
        show("\n入侵者出现：" .. killer_name, "yellow")
        run("follow none")
        config.jobs["巡庄任务"].killer_name  = killer_name
        config.jobs["巡庄任务"].killer_id    = nil
        config.jobs["巡庄任务"].search_count = 0
        config.jobs["巡庄任务"].phase        = phase["任务执行"]
        return
    elseif string.match(l[0], "这里没有") then
        show("\n辛遗不在此处，重新寻找", "yellow")
        run("look")
        wait(1)
        return xunzhuang_job_p1()
    elseif string.match(l[0], "忙着呢") then
        if l[1] == "你" then run("halt") end
        wait(3)
        return xunzhuang_job_p1()
    elseif string.match(l[0], "辛遗现在的状况没有办法给你任何答覆") then
        return xunzhuang_job_p4()
    elseif string.match(l[0], "阁下是不是来入侵") then
        show("\n非白驼山弟子，无法执行巡庄任务", "yellow")
        return xunzhuang_job_p4()
    elseif string.match(l[0], "让我先喘口气") then
        show("\n辛遗还在惊吓中（上一次任务失败），进入 24小时冷却", "yellow")
        return xunzhuang_job_p4(86399)
    elseif string.match(l[0], "这里可不能让外敌进入") then
        show("\n此地禁止战斗，换个位置再问", "yellow")
        wait(2)
        return xunzhuang_job_p1()
    else
        show("\n未知响应，放弃任务", "yellow")
        return xunzhuang_job_p4()
    end
end

function xunzhuang_retry_p2()
    local job = config.jobs["巡庄任务"]
    job.search_count = (job.search_count or 0) + 1
    show("\n搜索重试 ("..tostring(job.search_count).."/3)", "yellow")
    if job.search_count >= 3 then
        show("\n多次未能锁定入侵者，任务失败", "yellow")
        return xunzhuang_job_p4()
    end
    return xunzhuang_job_p2()
end

function xunzhuang_job_p2()
    local killer_name = config.jobs["巡庄任务"].killer_name
    if not killer_name then
        show("\n入侵者名字为空，任务失败", "yellow")
        return xunzhuang_job_p4()
    end
    show("\n搜索入侵者：" .. killer_name, "yellow")
    for attempt = 1, 3 do
        local killer_id = xunzhuang_get_enemy_id(killer_name)
        if killer_id then
            config.jobs["巡庄任务"].killer_id = killer_id
            run("follow " .. killer_id)
            local kill_resp = wait_line("kill " .. killer_id, 15, nil, nil,
                "^你对著" .. killer_name .. "喝道：.*$|"..
                "^这里没有这个人。$|"..
                "^你现在正忙着呢。$|"..
                "^这里不准战斗。$")
            if kill_resp == false then
                return xunzhuang_retry_p2()
            elseif string.match(kill_resp[0], "这里没有这个人") then
                show("\n入侵者已消失，重新搜索", "yellow")
                return xunzhuang_retry_p2()
            elseif string.match(kill_resp[0], "这里不准战斗") then
                show("\n此处禁止战斗，任务失败", "yellow")
                return xunzhuang_job_p4()
            elseif string.match(kill_resp[0], "你现在正忙着呢") then
                wait(1)
                return xunzhuang_retry_p2()
            elseif string.match(kill_resp[0], "你对著") then
                trigger.delete_group("xunzhuang_fight")
                var.xunzhuang_win = false
                trigger.add("xunzhuang_win", "xunzhuang_win()", "xunzhuang_fight",
                    { Enable = true }, 99,
                    "^一个肥头大耳的家丁跑了过来，诡异的朝你一笑，熟练地拖走了" .. killer_name .. "的尸体。$|"..
                    "^通过击杀入侵来的名门正派，你获得.*实战经验！$")
                if var.job and killer_name and killer_name ~= "" then
                    var.job.enemy_name = ".*?"..killer_name
                end
                local fc = fight()
                if fc == 0 then
                    wait(1)
                    wait_no_busy("halt")
                    recover(config.job_nl)
                end
                trigger.disable_group("xunzhuang_fight")
                if var.xunzhuang_win or fc == 0 then
                    show("\n战斗胜利，巡庄任务完成！", "green")
                    config.jobs["巡庄任务"].phase = phase["任务完成"]
                    return
                else
                    show("\n战斗失败！", "red")
                    return xunzhuang_job_p4()
                end
            end
        else
            show("\n入侵者尚未出现，等待中……", "yellow")
            wait(1)
        end
    end
    show("\n多次未找到入侵者，任务失败", "yellow")
    return xunzhuang_job_p4()
end

function xunzhuang_job_p3()
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    var.job.statistics.result = "成功"
    config.jobs["巡庄任务"].phase        = phase["任务获取"]
    config.jobs["巡庄任务"].killer_name  = nil
    config.jobs["巡庄任务"].killer_id    = nil
    config.jobs["巡庄任务"].search_count = 0
    return 0
end

function xunzhuang_job_p4(cd_seconds)
    config.jobs["巡庄任务"].active = false
    timer.add("xunzhuang_cd", cd_seconds or 60,
        "config.jobs['巡庄任务'].active = true",
        "xunzhuang_job", { Enable = true, OneShot = true })
    config.jobs["巡庄任务"].phase        = phase["任务获取"]
    config.jobs["巡庄任务"].killer_name  = nil
    config.jobs["巡庄任务"].killer_id    = nil
    config.jobs["巡庄任务"].search_count = 0
    var.job.spare = nil
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

config.jobs["巡庄任务"].func  = xunzhuang_job
config.jobs["巡庄任务"].efunc = enable_xunzhuang_job
config.jobs["巡庄任务"].dfunc = disable_xunzhuang_job

show(string.format("%-.40s%-1s", "加载 " .. string.match(debug.getinfo(1).source, "script/(.*lua)$") .. " ..............................", " 成功"), "chartreuse")