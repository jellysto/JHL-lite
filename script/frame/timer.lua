timer = timer or {}
timers = timers or {}
timers.group = timers.group or {}
timer.seq = timer.seq or 0

function timer.add(...)
    local name,seconds,send,group,options
    if type(select(1, ...)) == "table" then
        local tinfo = select(1, ...)
        name = tinfo.name
        send = tinfo.send
        group = tinfo.group
        options = tinfo.options
        seconds = select(2, ...) or tinfo.seconds
    else
        name,seconds,send,group,options = ...
    end

    if name == nil or name == "" then
        name = "timer_"..unique_id()
    end
    if group == "" then
        group = nil
    end
    options = options or {}

    if timers[name] ~= nil then
        timer.delete(name)
    end
    -- timer.delete 会把变空的计时器组一并清掉，重建必须放在删除之后，
    -- 否则同名计时器重复添加（如任务 cd 重挂）时会索引 nil 组
    if group ~= nil then
        timers.group[group] = timers.group[group] or {}
    end
    -- 每个实例一个递增代号：一次性计时器的回调里若重新挂载了同名计时器，
    -- 回调末尾的自动删除会因代号不符而跳过，不会误删刚建的新计时器
    timer.seq = timer.seq + 1
    local gen = timer.seq

    timers[name] = {
        name = name,
        send = send,
        group = group,
        seconds = seconds,
        options = options,
        gen = gen
    }

    if not options.OneShot then
        timers[name].id = tempTimer(seconds, send, true)
    elseif type(send) == "function" then
        timers[name].id = tempTimer(seconds, function()
            send()
            timer.delete(name, gen)
        end)
    else
        send = send.." timer.delete('"..name.."', "..gen..")"
        timers[name].id = tempTimer(seconds, send)
    end
    if group ~= nil then
        timers.group[group][name] = timers[name].id
    end
    if options.Enable == false then
        timer.disable(name)
    else
        timer.enable(name)
    end
    return name
end

function timer.delete(name, gen)
    if gen ~= nil and (timers[name] == nil or timers[name].gen ~= gen) then
        -- 同名计时器已被重新挂载，这次是一份过期回调的自动删除，跳过
        return false
    end
    if not timer.is_exist(name) then
        return false
    end
    local rc = killTimer(timers[name].id)
    if timers[name] ~= nil and timers[name].group ~= nil and timers.group[timers[name].group] ~= nil then
        timers.group[timers[name].group][name] = nil
        if table.is_empty(timers.group[timers[name].group]) then
            timers.group[timers[name].group] = nil
        end
    end
    timers[name] = nil
    return rc
end

function timer.enable(name)
    if not timer.is_exist(name) then
        return false
    end
    local rc = enableTimer(timers[name].id)
    if rc == true then
        timers[name].enable = true
        return true
    else
        timers[name].enable = false
        return false
    end
end

function timer.disable(name)
    if not timer.is_exist(name) then
        return false
    end
    local rc = disableTimer(timers[name].id)
    if rc == true then
        timers[name].enable = false
        return true
    else
        timers[name].enable = true
        return false
    end
end

function timer.remain(name)
    if not timer.is_exist(name) then
        return 0
    end
    return remainingTime(timers[name].id)
end

function timer.is_exist(name)
    if timers[name] == nil then
        return false
    else
        return true
    end
end

function timer.is_enable(name)
    if timer.is_exist(name) == false then
        return false
    end
    if isActive(timers[name].id, "timer") == 0 then
        return false
    else
        return true
    end
end

function timer.enable_group(group)
    local rc = true
    for k,_ in pairs(timers.group[group] or {}) do
        -- 不能写成 rc = rc and timer.enable(k)：rc 一旦为 false 后面的成员就被跳过
        if not timer.enable(k) then
            rc = false
        end
    end
    return rc
end

function timer.disable_group(group)
    local rc = true
    for k,_ in pairs(timers.group[group] or {}) do
        if not timer.disable(k) then
            rc = false
        end
    end
    return rc
end

function timer.delete_group(group)
    local rc = true
    for k,_ in pairs(timers.group[group] or {}) do
        if not timer.delete(k) then
            rc = false
        end
    end
    return rc
end

function timer.get(name)
    if timer.is_exist(name) == false then
        return nil
    end
    local tinfo = table.deepcopy(timers[name])
    tinfo.remain = timer.remain(name)
    return tinfo
end