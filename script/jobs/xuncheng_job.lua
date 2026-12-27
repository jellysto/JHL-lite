local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

local MAX_RETRY = 3

local SEARCH_LOCATIONS = {
    2304,  -- 朝阳门大街
    2305,  -- 王府大街
    2324,  -- 崇文门大街
    2323,  -- 十字路口
    2314,  -- 右安门大街
    2313,  -- 菜市口
    2315,  -- 宣武门大街
    2308,  -- 长安街
    2310,  -- 正阳门
    2336,  -- 阜成门大街
}

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

--============================================================
-- 任务注册与冷却恢复
--============================================================
config.jobs["巡城任务"] = config.jobs["巡城任务"] or {}

if automation.timer["xuncheng_cd"] ~= nil then
    config.jobs["巡城任务"].active = false
    local seconds = math.max(0.001,
        automation.timer["xuncheng_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["xuncheng_cd"], seconds)
    automation.timer["xuncheng_cd"] = nil
else
    config.jobs["巡城任务"].active = true
end

if config.jobs["巡城任务"].phase and config.jobs["巡城任务"].phase >= 2 then
    config.jobs["巡城任务"].phase = 1
end

function xuncheng_cleanup()
    trigger.delete_group("xuncheng_job")
    trigger.delete_group("xuncheng_fight")
    trigger.delete_group("xuncheng_win")
    var.xuncheng_win = nil
    var.xuncheng_enemy_name = nil
end

function enable_xuncheng_job()
    xuncheng_cleanup()
    timer.delete_group("xuncheng_job")
end

function disable_xuncheng_job()
    xuncheng_cleanup()
    timer.delete_group("xuncheng_job")
end

function xuncheng_go_laita()
    if env.current.id[1] == 2295 then
        return 0
    end
    return go(2295)
end

--============================================================
-- 主流程
--============================================================
function xuncheng_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xuncheng_job ］")
    automation.idle = false
    if var.job == nil or var.job.name ~= "巡城任务" then
        var.job = { name = "巡城任务" }
        var.job.statistics = { name = "巡城任务" }
        var.job.statistics.begin_time = time.epoch()
        var.job.statistics.exp = state.exp
        var.job.statistics.pot = state.pot
    end
    config.jobs["巡城任务"].cd_time = nil
    config.jobs["巡城任务"].skip_statistics = nil
    if config.jobs["巡城任务"].phase == nil then
        config.jobs["巡城任务"].phase = phase["任务获取"]
    end
    if config.jobs["巡城任务"].phase == phase["任务获取"] then
        local rc = xuncheng_job_p1()
        if rc ~= nil then return xuncheng_job_return(rc) end
    end
    if config.jobs["巡城任务"].phase == phase["任务执行"] then
        local rc = xuncheng_job_p2()
        if rc ~= nil then return xuncheng_job_return(rc) end
    end
    if config.jobs["巡城任务"].phase == phase["任务完成"] then
        return xuncheng_job_return(xuncheng_job_p3())
    end
    if config.jobs["巡城任务"].phase == phase["任务失败"] then
        return xuncheng_job_return(xuncheng_job_p4())
    end
end

function xuncheng_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ xuncheng_job_return ］参数：rc = "..tostring(rc))
    xuncheng_cleanup()
    timer.delete("xuncheng_cd")
    if var.job == nil or var.job.name ~= "巡城任务" then
        return rc
    end
    if not config.jobs["巡城任务"].skip_statistics then
        statistics_append("巡城任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["巡城任务"] == nil
            and last ~= nil
            and last.name == "巡城任务"
            and last.result == "成功" then
            if last.exp < 10 then
                local cur_cd = config.jobs["巡城任务"].cd_time or 0
                config.jobs["巡城任务"].cd_time = math.max(cur_cd, 1800)
                show("\n本次经验增加 < 10，触发 1800 秒冷却", "yellow")
            end
        end
    end
    config.jobs["巡城任务"].skip_statistics = nil
    local cd_time = config.jobs["巡城任务"].cd_time
    if cd_time and cd_time > 0 then
        config.jobs["巡城任务"].active = false
        timer.add("xuncheng_cd", cd_time,
            "config.jobs['巡城任务'].active = true",
            "xuncheng_job", {Enable=true, OneShot=true})
        show(string.format("\n巡城任务冷却 %d 秒", cd_time), "cyan")
    end
    config.jobs["巡城任务"].cd_time = nil
    config.jobs["巡城任务"].task_start_time = nil
    var.job = nil
    return rc
end

local function xuncheng_calc_cooldown()
    local start_time = config.jobs["巡城任务"].task_start_time or time.epoch()
    local elapsed = math.floor((time.epoch() - start_time) / 1000)
    return math.max(30, 90 - elapsed)
end

--============================================================
-- Phase 1：领取
--============================================================
function xuncheng_job_p1()
    local rc = xuncheng_go_laita()
    if rc ~= 0 then return rc end
    local l = wait_line("ask lai ta about 治安", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^赖塔现在的状况没有办法给你任何答覆。$|"..
        "^赖塔说道：(.+)$")
    if l == false then return -1 end
    if string.match(l[0], "这里没有") then
        show("\n找不到赖塔，任务失败", "red")
        return xuncheng_job_p4()
    end
    if string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return xuncheng_job_p1()
    end
    local say = l[1] or ""
    say = say:gsub("^「", ""):gsub("」$", "")
    if say:find("确定所有的地方治安都处理好了么") then
        show("\n有未完成进度，先放弃再重接", "yellow")
        run("ask lai ta about 放弃")
        wait(1)
        config.jobs["巡城任务"].skip_statistics = true
        config.jobs["巡城任务"].cd_time = 30
        config.jobs["巡城任务"].phase = phase["任务获取"]
        return 1
    elseif say:find("维护治安") or say:find("按图") or say:find("快去图上") then
        wait(0.5)
        show("\n领取巡城任务成功", "green")
        config.jobs["巡城任务"].task_start_time = time.epoch()
        config.jobs["巡城任务"].phase = phase["任务执行"]
        return
    elseif say:find("休息") or say:find("差不多就可以") then
        show("\n冷却中，30 秒后重试", "yellow")
        config.jobs["巡城任务"].skip_statistics = true
        config.jobs["巡城任务"].cd_time = 30
        config.jobs["巡城任务"].phase = phase["任务获取"]
        return 1
    elseif say:find("资格") or say:find("级别") or say:find("退下") then
        show("\n资格不足", "red")
        config.jobs["巡城任务"].phase = phase["任务失败"]
        return xuncheng_job_p4()
    else
        show("\n领取巡城任务："..say, "green")
        config.jobs["巡城任务"].task_start_time = time.epoch()
        config.jobs["巡城任务"].phase = phase["任务执行"]
        return
    end
end

--============================================================
-- Phase 2：依次巡查 10 个地点
--============================================================
function xuncheng_job_p2()
    for _, room_id in ipairs(SEARCH_LOCATIONS) do
        show("\n前往房间：" .. tostring(room_id), "yellow")
        local rc = go(room_id)
        if rc ~= 0 then
            -- 单个巡查点不可达/需调整，跳过，避免 -1 冒泡触发全局 reset
            show("无法前往房间 " .. tostring(room_id) .. "，跳过", "yellow")
        else
            local r = xuncheng_xuncha(room_id)
            if r == -1 then
                return -1
            elseif r ~= 0 then
                show("\n巡查或战斗失败，任务失败", "red")
                return xuncheng_job_p4()
            end
        end
    end
    show("\n所有地点巡查完毕，返回赖塔处交任务", "green")
    config.jobs["巡城任务"].phase = phase["任务完成"]
    return
end

--============================================================
-- 巡查单个地点
--============================================================
function xuncheng_xuncha(room_id)
    var.xuncheng_win = false
    var.xuncheng_enemy_name = nil
    trigger.delete_group("xuncheng_win")
    trigger.add("xuncheng_win", "xuncheng_win_handler()", "xuncheng_win", {Enable=true}, 99,
        "^你将.+打倒在地，手一挥，几个巡捕立刻上前将.*绑走。$")
    local l = wait_line("xuncha", 30, nil, nil,
        "^你正在这里巡查治安。$|"..
        "^这里不需要维护治安的地方$|"..
        "^有你在此震慑，宵小之辈不敢造次，治安变得良好。$|"..
        "^治安已经变得非常好了。$|"..
        "^你突然发现宵小之辈在人群中行不法之事")
    if l == false then
        trigger.delete_group("xuncheng_win")
        return 2
    end
    if string.match(l[0], "你正在这里巡查治安") or
       string.match(l[0], "这里不需要") or
       string.match(l[0], "治安变得良好") or
       string.match(l[0], "治安已经变得非常好了") then
        trigger.delete_group("xuncheng_win")
        show("\n该地点安全", "yellow")
        return 0
    end
    show("\n发现宵小之辈！等待敌人现身...", "yellow")
    local enemy_name
    local l2 = wait_line(nil, 6, nil, nil, "^看起来(.+)想杀死你！$")
    if l2 and l2[1] then
        enemy_name = trim(l2[1])
        show("\n敌人中文名：" .. enemy_name, "green")
    end
    if not enemy_name then
        trigger.delete_group("xuncheng_win")
        show("\n未能确定敌人，跳过", "yellow")
        return 0
    end
    local enemy_id = xuncheng_get_enemy_id(enemy_name)
    if not enemy_id then
        trigger.delete_group("xuncheng_win")
        show("\n无法获取敌人 ID，跳过", "yellow")
        return 0
    end
    return xuncheng_do_fight(enemy_name, enemy_id)
end

function xuncheng_get_enemy_id(enemy_name)
    local enemy_id
    local l = wait_line("look", 3, nil, nil,
        "^[> ]*.*?" .. enemy_name .. "\\(([A-Za-z][^)]*)\\)")
    if l and l[1] then
        enemy_id = string.lower(trim(l[1]))
        show("\n匹配到敌人：" .. enemy_name .. " (" .. enemy_id .. ")", "green")
    end
    return enemy_id
end

function xuncheng_do_fight(enemy_name, enemy_id)
    show("\n击杀目标：" .. enemy_name .. "(" .. enemy_id .. ")", "yellow")
    wait_line("kill " .. enemy_id, 10, nil, nil,
        "^你对著(.+)喝道：「.*」$|"..
        "^这里没有这个人。$|"..
        "^这里不准战斗。$|"..
        "^你现在正忙着呢。$")
    if var.job and enemy_name and enemy_name ~= "" then
        var.job.enemy_name = ".*?"..enemy_name
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
        recover(config.job_nl)
    end
    jia_min()
    trigger.delete_group("xuncheng_win")
    if var.xuncheng_win or fc == 0 then
        show("\n击杀成功", "green")
        return 0
    else
        show("\n战斗未完成", "red")
        return 1
    end
end

function xuncheng_win_handler()
    if var.job == nil or var.job.name ~= "巡城任务" then return end
    var.xuncheng_win = true
    if var.fight ~= nil then var.fight.stop = 0 end
    trigger.delete_group("xuncheng_win")
    jia_min()
end

--============================================================
-- Phase 3：交任务
--============================================================
function xuncheng_job_p3()
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    local rc = xuncheng_go_laita()
    if rc ~= 0 then return rc end
    for _ = 1, MAX_RETRY do
        local l = wait_line("give jian zhang to lai ta", 30, nil, nil,
            "^你正忙着呢。$|"..
            "^对方不接受这样东西。$|"..
            "^你身上没有这样东西。$|"..
            "^这里没有这个人。$|"..
            "^你正在使用肩章，请先放下再说。$|"..
            "^你完成了北京治安的工作。")
        if l == false then return xuncheng_job_p4() end
        if string.match(l[0], "你正忙着呢") then
            wait(2)
        elseif string.match(l[0], "正在使用肩章") then
            run("remove jian zhang")
            wait(2)
        elseif string.match(l[0], "对方不接受") then
            show("\n赖塔不接受物品", "yellow")
            return xuncheng_job_p4()
        elseif string.match(l[0], "你身上没有") or string.match(l[0], "这里没有") then
            return xuncheng_job_p4()
        elseif string.match(l[0], "完成了北京治安的工作") then
            if run_score() < 0 then return -1 end
            show("\n巡城任务完成", "green")
            xuncheng_cleanup()
            config.jobs["巡城任务"].phase = phase["任务获取"]
            if var.job.statistics ~= nil then
                var.job.statistics.result = "成功"
            end
            config.jobs["巡城任务"].cd_time = xuncheng_calc_cooldown()
            show(string.format("\n交任务后冷却 %d 秒", config.jobs["巡城任务"].cd_time), "cyan")
            return 0
        else
            return xuncheng_job_p4()
        end
    end
    show("\n多次重试失败", "yellow")
    return xuncheng_job_p4()
end

--============================================================
-- Phase 4：放弃
--============================================================
function xuncheng_job_p4()
    local rc = xuncheng_go_laita()
    if rc ~= 0 then return rc end
    local l = wait_line("ask lai ta about 放弃", 30, nil, nil,
        "^这里没有 .+ 这个人。$|"..
        "^赖塔说道：(.+)$|"..
        "^赖塔现在的状况没有办法给你任何答覆。$|"..
        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1 end
    if string.match(l[0], "忙着") then
        run("halt")
        wait(2)
        return xuncheng_job_p4()
    end
    run("drop jian zhang")
    xuncheng_cleanup()
    config.jobs["巡城任务"].phase = phase["任务获取"]
    if var.job and var.job.statistics then
        var.job.statistics.result = "失败"
    end
    config.jobs["巡城任务"].cd_time = xuncheng_calc_cooldown()
    show(string.format("\n放弃后冷却 %d 秒", config.jobs["巡城任务"].cd_time), "cyan")
    return 1
end

--============================================================
-- 注册
--============================================================
config.jobs["巡城任务"].func  = xuncheng_job
config.jobs["巡城任务"].efunc = enable_xuncheng_job
config.jobs["巡城任务"].dfunc = disable_xuncheng_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")