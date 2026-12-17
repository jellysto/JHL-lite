global = global or { flood = 0, uid = {}, buffer = {}, regex = {} }
global.debug = { level = 0, none = 0, info = 1, trace = 2 , endless = {}}
automation = automation or {}
var = var or {}

function get_work_path()
    return HOME
end

function get_script_path()
    return SCRIPT
end

package.path = package.path..";"..
get_script_path().."base/?.lua;"..
get_script_path().."frame/?.lua;"..
get_script_path().."game/?.lua;"..
get_script_path().."gps/?.lua;"..
get_script_path().."control/?.lua;"..
get_script_path().."jobs/?.lua"

if loadstring == nil then
    function loadstring(msg)
        return load(msg)
    end
end

require "config"
require "client"
require "common"
require "gps"
require "info"
require "action"
require "admin"
require "statistics"

timer.add("decline", 1, "global.flood = math.max(0, (global.flood or 0) - 20)", nil, {Enable=true})

if io.exists(get_work_path().."char.cfg") then
    local ok,err = pcall(function()
        local chunk = loadfile(get_work_path().."char.cfg")
        if chunk == nil then
            error("char.cfg 语法解析失败")
        end
        chunk()
    end)
    if ok == false then
        config.load_failed = true
        show("char.cfg 加载失败，已禁止自动登录与挂机启动，请修复后重新加载脚本："..tostring(err), "red")
    end
else
    config.load_failed = true
    show("未找到 char.cfg（"..get_work_path().."char.cfg），已禁止自动登录与挂机启动", "red")
end

if io.exists(get_work_path().."log/global.tmp") then
    local ok,data = pcall(table.load, get_work_path().."log/global.tmp")
    if ok == true and type(data) == "table" then
        global.buffer = data
        os.remove(get_work_path().."log/global.tmp")
    else
        show("快照 log/global.tmp 读取失败，已跳过："..tostring(data), "red")
    end
end

if io.exists(get_work_path().."log/automation.tmp") then
    local ok,data = pcall(table.load, get_work_path().."log/automation.tmp")
    if ok == true and type(data) == "table" then
        automation = data
        os.remove(get_work_path().."log/automation.tmp")
    else
        show("快照 log/automation.tmp 读取失败，已跳过："..tostring(data), "red")
    end
end

automation.timer = automation.timer or {}
automation.items = automation.items or {}
automation.killer = automation.killer or { "猫也会心碎" }

local buff = {
    "invalid_ask_ping",
    "invalid_ask_yuluwan",
    "invalid_fu_yuluwan",
    "invalid_fu_sanhuangwan",
    "invalid_fu_daxueteng",
    "invalid_fu_renshenguo",
    "invalid_fu_xuelian",
}

local debuff = {
}

local jobcd = {
    "ftb_job_cd",
    "visit_cd",
    "songshan_job_cd",
    "hengshan_job_cd",
    "longxiang_pozhang_cd",
    "was_cd",
    "hujia_job_cd",
    "lingjiu_cd",
    "girl_cd",
    "xunzhuang_cd",
    "duoshou_cd",
    "duobao_cd",
    "kunlun_cd",
    "zhongzi_cd",
    "zhian_job_cd",
    "xunshan_cd",
    "baohu_cd",
    "mengmian_cd",
    "chujian_cd",
    "xuncheng_cd",
    "yapu_cd",
    "pingpan_job_cd",
    "dulong_job_cd",
    "feima_job_cd",
    "nianzhu_cd",
}

state.buff = automation.buff or state.buff
state.debuff = automation.debuff or state.debuff
automation.buff = nil
automation.debuff = nil

for _,v in ipairs(buff) do
    if automation.timer[v] == nil then
        state.buff[v] = nil
    else
        local seconds = math.max(0.001, automation.timer[v].remain - (time.epoch() - automation.epoch) / 1000 )
        timer.add(automation.timer[v], seconds)
        automation.timer[v] = nil
    end
end

for _,v in ipairs(debuff) do
    if automation.timer[v] == nil then
        state.debuff[v] = nil
    else
        local seconds = math.max(0.001, automation.timer[v].remain - (time.epoch() - automation.epoch) / 1000 )
        timer.add(automation.timer[v], seconds)
        automation.timer[v] = nil
    end
end

automation.skill = nil

for k,v in pairs(automation.items) do
    items[k] = v
end

if automation.carryon ~= nil then
    carryon = automation.carryon
    automation.carryon = nil
end

if automation.skills ~= nil then
    skills = automation.skills
    automation.skills = nil
end

global.debug.level = automation.debug or global.debug.level

automation.statistics = automation.statistics or {}
automation.statistics.date = automation.statistics.date or time.date("%Y%m%d%H")
automation.statistics.death = automation.statistics.death or {}
automation.statistics.idle = automation.statistics.idle or {}
automation.statistics.reset = automation.statistics.reset or {}
automation.statistics.connect = automation.statistics.connect or {}
automation.statistics.processing = automation.statistics.processing or {}

collectgarbage("collect")

function keepalive()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ keepalive ］")
    timer.add("keepalive", 30, "disconnect('keepalive') disconnect()", "automation", {Enable=true, OneShot=true})
    if connect("keepalive") == true then
        timer.delete("keepalive")
        timer.add("keepalive", 30, "keepalive()", "automation", {Enable=true, OneShot=true})
    end
end

function init()
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ init ］")
    trigger.add("init_hide_ga", "", nil, {Enable=true, Gag=true, StopEval=true}, 40, "^> $|^设定完毕。$|^从现在起你用\\S+点内力伤敌。$")
    for attempt = 1, 20 do
        if wait_line("unset brief;jiali max;jiajin max;look;score;hp;skills;enable;prepare;set;jiajin 1;jiali none", 30, nil, 10, "^从现在起你用零点内力伤敌。$", "^> $") ~= false then
            if run_i() < 0 then
                trigger.delete("init_hide_ga")
                return -1
            end
            trigger.delete("init_hide_ga")
            if locate() >= 0 then
                if wait_line("set 初始化完成", 30, nil, 10, "^你目前还没有任何为 初始化完成 的变量设定。$", "^> $") ~= false then
                    show("初始化成功", "green")
                    return 0
                end
            end
            break
        else
            show("初始化超时，执行 reconnect...（第 "..attempt.." 次）", "orange")
            reconnect()
            wait(10)
        end
    end
    trigger.delete("init_hide_ga")
    show("初始化失败", "red")
    return -1
end

function login()
    if config.load_failed == true then
        show("char.cfg 加载失败，已禁止登录初始化，请修复后重新加载脚本", "red")
        return
    end
    if automation.thread ~= nil then
        return
    end
    coroutine.wrap(
        function ()
            automation.thread = coroutine.running()
            init()
            automation.thread = nil
        end
    )()
end

function load_jobs()
    if automation.config_jobs ~= nil then
        for k, v in pairs(automation.config_jobs) do
            if type(config.jobs[k]) == "table" then
                for i, j in pairs(v) do
                    if i ~= "enable" then
                        config.jobs[k][i] = j
                    end
                end
            end
        end
        automation.config_jobs = nil
    end
    for job_name, job_config in pairs(config.jobs) do
        if job_config.enable == true then
            loadstring("require '" .. job_config.name .. "'")()
            if job_config.efunc ~= nil then
                job_config.efunc()
            end
        else
            if job_config.dfunc ~= nil then
                job_config.dfunc()
            end
        end
    end
end

-- 构造精简快照：只保留任务 cd、药效（buff/debuff）与统计信息，以及重建必需的 reconnect/epoch，
-- 其余任务状态一律不带（重建后由 init() 重新采集）。软重置、手动重置与 quit 重连共用。
-- keep_cd 为 false 时连任务 cd 与统计一并丢弃（reset -f）。
function snapshot_automation(reconnect, keep_cd)
    local timer_snapshot = {}
    if keep_cd ~= false then
        for _,v in ipairs(jobcd) do
            timer_snapshot[v] = timer.get(v)
        end
    end
    for _,v in ipairs(buff) do
        timer_snapshot[v] = timer.get(v)
    end
    for _,v in ipairs(debuff) do
        timer_snapshot[v] = timer.get(v)
    end
    -- 只保留用药冷却标记（值为 false 的条目）；运功类增益随 quit/重连失效，重建后由服务器状态重新采集
    local buff_snapshot = {}
    for k, v in pairs(state.buff or {}) do
        if v == false then
            buff_snapshot[k] = false
        end
    end
    local snapshot = {
        reconnect = reconnect,
        buff = buff_snapshot,
        debuff = state.debuff,
        timer = timer_snapshot,
        epoch = time.epoch(),
    }
    if keep_cd ~= false then
        snapshot.statistics = automation.statistics
    end
    return snapshot
end

function reset(fresh, keepcd)
    automation.config = nil
    -- 手动 reset 与软重置一致：只保留任务 cd、药效与统计，其余任务状态清空后由 init() 重新采集；
    -- reset -f（fresh）连任务 cd 与统计一并丢弃
    automation = snapshot_automation(automation.reconnect, fresh ~= true and keepcd ~= false)
    var = {}
    carryon.repository = {}
    table.save(get_work_path().."log/automation.tmp", automation)
    table.save(get_work_path().."log/global.tmp", (global.buffer or { "" }))
    if config.soft_reset == false then
        reset_env()
    else
        soft_reset()
    end
end

if automation.reconnect == nil then
    local recent_lines = get_lines(-3) or {}
    if #global.buffer == 0 or
       get_lines(-1)[1] == "请输入您的英文ID：" or
       get_lines(-1)[1] == "请重新输入您的ID：" or
       set.has(recent_lines, "英文ID识别( 新玩家请输入 new 进入人物建立单元 )") then
        show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
    else
        local login = true
        for _,v in ipairs(recent_lines) do
            if string.match(v, "^「江湖路」：您本次") then
                login = false
                break
            end
        end
        show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
        if login == true then
            coroutine.wrap(
                function ()
                    if config.load_failed == true then
                        show("char.cfg 加载失败，跳过自动登录", "red")
                        return
                    end
                    automation.thread = coroutine.running()
                    init()
                    automation.thread = nil
                end
            )()
        end
    end
else
    show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
    require "flow"
    coroutine.wrap(
        function ()
            if config.load_failed == true then
                show("char.cfg 加载失败，跳过自动挂机启动", "red")
                return
            end
            automation.thread = coroutine.running()
            if #global.buffer == 0 or
               get_lines(-1)[1] == "请输入您的英文ID：" or
               get_lines(-1)[1] == "请重新输入您的ID：" or
               set.has(get_lines(-3) or {}, "英文ID识别( 新玩家请输入 new 进入人物建立单元 )") then
                automation_reset_connect()
            else
                local fn = loadstring(automation.reconnect or "")
                if fn ~= nil then
                    fn()
                end
                if automation.reconnect == "automation.reconnect = nil" then
                    return
                end
            end
            trigger.delete_group("automation_reset")
            if init() < 0 then
                return automation_reset()
            end
            load_jobs()
            start()
        end
    )()
end

--keepalive()