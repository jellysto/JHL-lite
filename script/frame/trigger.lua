trigger = trigger or {}
triggers = triggers or { update = true}
triggers.group = triggers.group or {}
triggers.pended = triggers.pended or {}
triggers.fire = triggers.fire or {}
if triggers.serial == nil then
    triggers.serial = 0
    for _,bucket in pairs(triggers.fire) do
        for name in pairs(bucket) do
            if triggers[name] ~= nil then
                triggers.serial = math.max(triggers.serial, triggers[name].serial or 0)
            end
        end
    end
end
if #triggers.fire == 0 then
    for i=1,100 do
        set.append(triggers.fire, {})
    end
end

function trigger_process(text)
    while #global.buffer >= 100 do
        set.remove(global.buffer, 1)
    end
    set.append(global.buffer, text)
    local orders = {}
    for order,bucket in pairs(triggers.fire) do
        if type(order) == "number" and table.is_empty(bucket) == false then
            set.append(orders, order)
        end
    end
    table.sort(orders)
    for _,order in ipairs(orders) do
        local bucket = triggers.fire[order]
        local names = table.keys(bucket)
        table.sort(names, function(a,b)
            return (triggers[a] and triggers[a].serial or 0) < (triggers[b] and triggers[b].serial or 0)
        end)
        for _,name in ipairs(names) do
            if trigger.is_exist(name) == true then
                triggers.update = false
                if trigger_process_exec(name) == true then
                    triggers.update = true
                    trigger_process_pending()
                    return true
                end
                triggers.update = true
                trigger_process_pending()
            end
        end
    end
    return true
end

function trigger_process_pending()
    for _,v in ipairs(triggers.pended) do
        local ok, err = pcall(v[1], v[2], v[3], v[4], v[5], v[6], v[7])
        if ok == false and show ~= nil then
            show("触发器挂起回调错误: "..tostring(err), "red")
        end
    end
    triggers.pended = {}
end

function trigger_process_exec(name)
    if trigger.is_exist(name) == false then
        return
    end

    if triggers[name].options.Multi == true then
        global.regex = regex.match(set.concat(get_lines(-triggers[name].multilines), "\n"), triggers[name].pattern)
    else
        global.regex = regex.match(get_lines(-1)[1], triggers[name].pattern)
    end
    if global.regex == nil then
        return false
    end

    if triggers[name].options.Gag == true then
        gag()
    end

    local exec = triggers[name].exec

    local rc
    if triggers[name].options.StopEval == true then
        rc = true
    end

    if triggers[name].options.OneShot == true then
        trigger.delete(name)
    end

    if exec == nil then
        return rc
    end
    local ok, err = pcall(exec)
    if ok == false then
        global.trigger_error = (global.trigger_error or 0) + 1
        show("触发器［"..tostring(name).."］执行错误: "..tostring(err), "red")
        if global.trigger_error >= 10 then
            global.trigger_error = 0
            automation_reset()
        end
    else
        global.trigger_error = 0
    end
    return rc
end

function unique_id()
    local id = time.epoch()
    if global.uid[1] ~= id then
        global.uid = { id }
        id = tostring(id)
    else
        id = tostring(id)..tostring(#global.uid)
        set.append(global.uid, 0)
    end
    return id
end

function trigger.add(name, send, group, options, order, pattern)
    if name == "group" or
       name == "fire" or
       name == "pended" or
       name == "update" or
       name == "serial" or
       name == "exec_cache" then
        return nil
    end
    if name == nil or name == "" then
        name = "trigger_"..unique_id()
    end

    options = options or {}
    if options.Enable == nil then
        options.Enable = true
    end
    if type(order) ~= "number" or order < 1 or order > 100 or order ~= math.floor(order) then
        order = 100
    end

    if triggers.update == false then
        set.append(triggers.pended, {trigger.add, name, send, group, options, order, pattern})
        return nil
    end

    if trigger.is_exist(name) == true then
        trigger.delete(name)
    end

    triggers.serial = triggers.serial + 1
    triggers[name] = {
        name = name,
        pattern = pattern,
        send = send,
        options = options,
        group = group,
        order = order,
        serial = triggers.serial
    }

    if type(send) == "function" then
        triggers[name].exec = send
    elseif type(send) == "string" then
        triggers.exec_cache = triggers.exec_cache or {}
        local exec = triggers.exec_cache[send]
        if exec == nil then
            local err
            exec,err = loadstring(send)
            if exec == nil and show ~= nil then
                show(string.format("触发器［%s］编译失败：%s", tostring(name), tostring(err)), "red")
            end
            triggers.exec_cache[send] = exec or false
        elseif exec == false then
            exec = nil
        end
        triggers[name].exec = exec
    end

    if options.Multi ~= nil then
        triggers[name].multilines = #string.split(pattern, "\\n")
    end

    if group ~= nil then
        triggers.group[group] = triggers.group[group] or {}
        triggers.group[group][name] = true
    end

    if options.Enable == true then
        triggers.fire[order][name] = true
    end

    return name
end

function trigger.delete(name)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.delete, name})
        return nil
    end

    if trigger.is_exist(name) == false then
        return false
    end

    trigger.disable(name)
    if triggers[name].group ~= nil then
        triggers.group[triggers[name].group][name] = nil
        if table.is_empty(triggers.group[triggers[name].group]) then
            triggers.group[triggers[name].group] = nil
        end
    end
    triggers[name] = nil
    return true
end

function trigger.enable(name)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.enable, name})
        return nil
    end

    if trigger.is_exist(name) == false then
        return false
    end

    if trigger.is_enable(name) == true then
        return true
    end

    triggers.fire[triggers[name].order][name] = true
    triggers[name].options.Enable = true
    return true
end

function trigger.disable(name)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.disable, name})
        return nil
    end

    if trigger.is_exist(name) == false then
        return false
    end

    if trigger.is_enable(name) == false then
        return true
    end

    triggers.fire[triggers[name].order][name] = nil
    triggers[name].options.Enable = false
    return true
end

function trigger.is_exist(name)
    if triggers[name] == nil then
        return false
    else
        return true
    end
end

function trigger.is_enable(name)
    if trigger.is_exist(name) == false then
        return false
    end

    if triggers.fire[triggers[name].order][name] == nil then
        return false
    else
        return true
    end
end

function trigger.enable_group(group)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.enable_group, group})
        return nil
    end

    if triggers.group[group] == nil then
        return false
    end

    for k,_ in pairs(triggers.group[group]) do
        trigger.enable(k)
    end
    return true
end

function trigger.disable_group(group)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.disable_group, group})
        return nil
    end

    if triggers.group[group] == nil then
        return false
    end

    for k,_ in pairs(triggers.group[group]) do
        trigger.disable(k)
    end
    return true
end

function trigger.delete_group(group)
    if triggers.update == false then
        set.append(triggers.pended, {trigger.delete_group, group})
        return nil
    end

    if triggers.group[group] == nil then
        return false
    end

    for k,_ in pairs(triggers.group[group]) do
        trigger.delete(k)
    end
    return true
end