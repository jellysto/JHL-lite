trigger = trigger or {}
triggers = triggers or { update = true}
triggers.group = triggers.group or {}
triggers.pended = triggers.pended or {}
triggers.fire = triggers.fire or {}
if #triggers.fire == 0 then
    for i=1,100 do
        set.append(triggers.fire, {})
    end
end

function trigger_process(text)
    if text == "0" or string.match(text, "^0[^0-9]") ~= nil then
        text = string.sub(text, 2)
    end
    while #global.buffer >= 100 do
        set.remove(global.buffer, 1)
    end
    set.append(global.buffer, text)
    for _,v in ipairs(triggers.fire) do
        triggers.update = false
        for i,_ in pairs(v) do
            if trigger_process_exec(i) == true then
                triggers.update = true
                trigger_process_pending()
                return true
            end
        end
        triggers.update = true
        trigger_process_pending()
    end
    return true
end

function trigger_process_pending()
    for _,v in ipairs(triggers.pended) do
        v[1](v[2], v[3], v[4], v[5], v[6], v[7])
    end
    triggers.pended = {}
end

function trigger_process_exec(name)
    if trigger.is_exist(name) == false then
        return
    end

    if triggers[name].options.Multi == true then
        local lines = get_lines(-triggers[name].multilines)
        global.regex = regex.match(set.concat(lines, "\n"), triggers[name].pattern)
        if global.regex == nil then
            local stripped = {}
            for _,v in ipairs(lines) do
                if string.sub(v, 1, 1) == "0" then
                    v = string.sub(v, 2)
                end
                set.append(stripped, v)
            end
            global.regex = regex.match(set.concat(stripped, "\n"), triggers[name].pattern)
        end
    else
        local line = get_lines(-1)[1]
        global.regex = regex.match(line, triggers[name].pattern)
        if global.regex == nil and string.sub(line, 1, 1) == "0" then
            global.regex = regex.match(string.sub(line, 2), triggers[name].pattern)
        end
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
    exec()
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
       name == "update" then
        return nil
    end
    if name == nil or name == "" then
        name = "trigger_"..unique_id()
    end

    options = options or {}
    if options.Enable == nil then
        options.Enable = true
    end
    -- 空串组视同无组，避免建出 triggers.group[""] 这种取不到的组
    if group == "" then
        group = nil
    end
    -- order 必须是 1..100 的整数：小数/NaN 会索引 triggers.fire[n] 的 nil 档位
    order = order or 100
    if type(order) ~= "number" or order ~= order then
        order = 100
    else
        order = math.floor(order)
    end
    if order < 1 or order > 100 then
        order = 100
    end

    if triggers.update == false then
        set.append(triggers.pended, {trigger.add, name, send, group, options, order, pattern})
        return nil
    end

    if trigger.is_exist(name) == true then
        trigger.delete(name)
    end

    triggers[name] = {
        name = name,
        pattern = pattern,
        send = send,
        options = options,
        group = group,
        order = order
    }

    if type(send) == "function" then
        triggers[name].exec = send
    elseif type(send) == "string" then
        local exec,err = loadstring(send)
        if exec == nil and show ~= nil then
            show(string.format("触发器［%s］编译失败：%s", tostring(name), tostring(err)), "red")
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
    if triggers[name].group ~= nil and triggers.group[triggers[name].group] ~= nil then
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