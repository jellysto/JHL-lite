trigger = trigger or {}
triggers = triggers or { update = true}
triggers.group = triggers.group or {}
triggers.pended = triggers.pended or {}
triggers.fire = triggers.fire or {}
triggers.serial = triggers.serial or 0
for name,t in pairs(triggers) do
    if type(t) == "table" and t.serial ~= nil then
        triggers.serial = math.max(triggers.serial, t.serial)
    end
end
if #triggers.fire == 0 then
    for i=1,100 do
        set.append(triggers.fire, {})
    end
end

local names_pool = {}

local TRIGGER_EXEC_CACHE_MAX = 256

local function exec_cache_put(command, exec)
    triggers.exec_cache = triggers.exec_cache or {}
    triggers.exec_cache_keys = triggers.exec_cache_keys or {}
    if triggers.exec_cache[command] == nil then
        triggers.exec_cache_keys[#triggers.exec_cache_keys + 1] = command
    end
    triggers.exec_cache[command] = exec or false
    while #triggers.exec_cache_keys > TRIGGER_EXEC_CACHE_MAX do
        local old = table.remove(triggers.exec_cache_keys, 1)
        triggers.exec_cache[old] = nil
    end
end

local utf8_space_prefixes = {
    "\194\160", "\227\128\128",
    "\226\128\128", "\226\128\129", "\226\128\130", "\226\128\131",
    "\226\128\132", "\226\128\133", "\226\128\134", "\226\128\135",
    "\226\128\136", "\226\128\137", "\226\128\138",
    "\226\128\168", "\226\128\169", "\226\128\175",
    "\226\129\159", "\239\187\191"
}

local function text_starts_with_space(text)
    local byte = string.byte(text, 1)
    if byte == nil then
        return false
    end
    if byte == 32 or byte == 9 or byte == 10 or byte == 13 or byte == 11 or byte == 12 then
        return true
    end
    if byte < 128 then
        return false
    end
    for _,prefix in ipairs(utf8_space_prefixes) do
        if string.sub(text, 1, #prefix) == prefix then
            return true
        end
    end
    return false
end

local function acquire_names(order)
    local bucket = names_pool[order]
    local names = bucket ~= nil and table.remove(bucket) or nil
    if names == nil then
        return {}
    end
    for i = #names, 1, -1 do
        names[i] = nil
    end
    return names
end

local function release_names(order, names)
    local bucket = names_pool[order]
    if bucket == nil then
        bucket = {}
        names_pool[order] = bucket
    end
    bucket[#bucket + 1] = names
end

local function seq_rebuild()
    triggers.seq = {}
    triggers.dead = {}
    local by_order = {}
    for name,t in pairs(triggers) do
        if type(t) == "table" and type(t.order) == "number" and t.serial ~= nil then
            by_order[t.order] = by_order[t.order] or {}
            set.append(by_order[t.order], name)
        end
    end
    for order,names in pairs(by_order) do
        table.sort(names, function(a,b)
            return (triggers[a].serial or 0) < (triggers[b].serial or 0)
        end)
        triggers.seq[order] = names
        triggers.dead[order] = 0
    end
end

if triggers.seq == nil then
    seq_rebuild()
end

local function seq_insert(order, name)
    local seq = triggers.seq[order]
    if seq == nil then
        seq = {}
        triggers.seq[order] = seq
        triggers.dead[order] = 0
    end
    local serial = triggers[name].serial or 0
    local pos = #seq + 1
    for i=1,#seq do
        local nm = seq[i]
        if nm ~= false and triggers[nm] ~= nil and (triggers[nm].serial or 0) > serial then
            pos = i
            break
        end
    end
    table.insert(seq, pos, name)
end

local function seq_remove(order, name)
    local seq = triggers.seq[order]
    if seq == nil then
        return
    end
    for i=1,#seq do
        if seq[i] == name then
            seq[i] = false
            local dead = (triggers.dead[order] or 0) + 1
            triggers.dead[order] = dead
            if dead > 16 and dead * 2 >= #seq then
                local fresh = {}
                for _,nm in ipairs(seq) do
                    if nm ~= false then
                        fresh[#fresh+1] = nm
                    end
                end
                triggers.seq[order] = fresh
                triggers.dead[order] = 0
            end
            return
        end
    end
end

local trigger_meta = {
    ["\\"] = true, ["^"] = true, ["$"] = true, ["."] = true,
    ["|"] = true, ["?"] = true, ["*"] = true, ["+"] = true,
    ["("] = true, [")"] = true, ["["] = true, ["]"] = true,
    ["{"] = true, ["}"] = true
}

local function trigger_prefix(pattern)
    if type(pattern) ~= "string" or #pattern < 2 then
        return nil, false
    end
    local anchor = false
    local i = 1
    if string.sub(pattern, 1, 1) == "^" then
        anchor = true
        i = 2
    end
    if string.find(pattern, "|", 1, true) ~= nil then
        return nil, false
    end
    if string.sub(pattern, 1, 3) == "^\\s" then
        if string.sub(pattern, 4, 4) ~= "*" then
            return nil, true, "space"
        end
    end
    local buf = {}
    local n = #pattern
    while i <= n do
        local c = string.sub(pattern, i, i)
        if trigger_meta[c] == true then
            break
        end
        buf[#buf+1] = c
        i = i + 1
    end
    if i <= n then
        local c = string.sub(pattern, i, i)
        if c == "*" or c == "?" or c == "{" then
            return nil, false
        end
    end
    local p = table.concat(buf)
    if p == "" then
        return nil, false
    end
    return p, anchor
end

function trigger_process(text)
    while #global.buffer >= 100 do
        set.remove(global.buffer, 1)
    end
    set.append(global.buffer, text)
    local cache = {}
    local line_space = text_starts_with_space(text)
    for order=1,100 do
        local seq = triggers.seq[order]
        if seq ~= nil then
            local names = acquire_names(order)
            for i=1,#seq do
                local name = seq[i]
                local t = name ~= false and triggers[name] or nil
                if t ~= nil and t.options.Enable == true then
                    names[#names + 1] = name
                end
            end
            for i=1,#names do
                local name = names[i]
                triggers.update = false
                if trigger_process_exec(name, text, cache, line_space) == true then
                    triggers.update = true
                    release_names(order, names)
                    trigger_process_pending()
                    return true
                end
                triggers.update = true
                trigger_process_pending()
            end
            release_names(order, names)
        end
    end
    return true
end

function trigger_process_pending()
    if #triggers.pended == 0 then
        return
    end
    for _,v in ipairs(triggers.pended) do
        local ok, err = pcall(v[1], v[2], v[3], v[4], v[5], v[6], v[7])
        if ok == false and show ~= nil then
            show("触发器挂起回调错误: "..tostring(err), "red")
        end
    end
    triggers.pended = {}
end

function trigger_process_exec(name, text, cache, line_space)
    local t = triggers[name]
    if t == nil then
        return
    end

    local result
    if t.options.Multi == true then
        result = regex.match_w(set.concat(get_lines(-t.multilines), "\n"), t.wrapped)
    else
        local key = t.wrapped
        if key == nil then
            return false
        end
        if t.prefix ~= nil then
            if t.anchor == true then
                if string.find(text, t.prefix, 1, true) ~= 1 then
                    return false
                end
            elseif string.find(text, t.prefix, 1, true) == nil then
                return false
            end
        elseif t.space_prefix == true then
            if line_space == nil then
                line_space = text_starts_with_space(text)
            end
            if line_space == false then
                return false
            end
        end
        if cache ~= nil and cache[key] == false then
            return false
        end
        result = regex.match_w(text, key)
        if result == nil then
            if cache ~= nil then
                cache[key] = false
            end
            return false
        end
    end
    if result == nil then
        return false
    end

    global.regex = result

    if t.options.Gag == true then
        gag()
    end

    local exec = t.exec

    local rc
    if t.options.StopEval == true then
        rc = true
    end

    if t.options.OneShot == true then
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
    local epoch = time.epoch()
    if global.uid[1] ~= epoch then
        global.uid = { epoch, 1 }
        return tostring(epoch)
    end
    global.uid[2] = (global.uid[2] or 1) + 1
    return tostring(epoch)..tostring(global.uid[2])
end

function trigger.add(name, send, group, options, order, pattern)
    if name == "group" or
       name == "fire" or
       name == "pended" or
       name == "update" or
       name == "serial" or
       name == "exec_cache" or
       name == "exec_cache_keys" or
       name == "seq" or
       name == "dead" then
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
    if type(pattern) == "string" then
        triggers[name].wrapped = "("..pattern..")"
        local p, a, kind = trigger_prefix(pattern)
        triggers[name].prefix = p
        triggers[name].anchor = a
        triggers[name].space_prefix = (kind == "space")
    end

    if type(send) == "function" then
        triggers[name].exec = send
    elseif type(send) == "string" then
        triggers.exec_cache = triggers.exec_cache or {}
        triggers.exec_cache_keys = triggers.exec_cache_keys or {}
        local exec = triggers.exec_cache[send]
        if exec == nil then
            local err
            exec,err = loadstring(send)
            if exec == nil and show ~= nil then
                show(string.format("触发器［%s］编译失败：%s", tostring(name), tostring(err)), "red")
            end
            exec_cache_put(send, exec)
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
    seq_insert(order, name)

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
    seq_remove(triggers[name].order, name)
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