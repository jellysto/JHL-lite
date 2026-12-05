require "tableEx"
require "set"
require "stringEx"
require "timeEx"
require "mathEx"
require "alias"
require "trigger"
require "timer"

local color_map = {
    ["dimgray"] = "DimGray",
    ["dimgrey"] = "DimGrey",
    ["olivedrab"] = "OliveDrab"
}

mudlet = mudlet or {}
mudlet.supports = mudlet.supports or {}
regex = regex or {}

local function regex_pack_fallback(...)
    local mch = { ... }
    if #mch == 0 then
        return nil
    end
    mch[0] = mch[1]
    table.remove(mch, 1)
    return mch
end

function regex.match(text, pattern)
    local wrapped = "("..pattern..")"
    local whole,c1,c2,c3,c4,c5 = rex.match(text, wrapped)
    if whole == nil then
        return nil
    end
    if c1 == nil then
        return { [0] = whole }
    end
    if c5 ~= nil then
        return regex_pack_fallback(rex.match(text, wrapped))
    end
    local mch = { c1, c2, c3, c4 }
    mch[0] = whole
    return mch
end

function regex.match_w(text, wrapped)
    local whole,c1,c2,c3,c4,c5 = rex.match(text, wrapped)
    if whole == nil then
        return nil
    end
    if c1 == nil then
        return { [0] = whole }
    end
    if c5 ~= nil then
        return regex_pack_fallback(rex.match(text, wrapped))
    end
    local mch = { c1, c2, c3, c4 }
    mch[0] = whole
    return mch
end

function trigger_regex(name)
    local capture
    if triggers[name].options.Multi == true then
        capture = { regex.match(set.concat(get_lines(-triggers[name].multilines), "\n"), "("..triggers[name].pattern..")") }
    else
        capture = { regex.match(get_lines(-1)[1], "("..triggers[name].pattern..")") }
    end
    if global.debug.level >= 2 then
        message("trace",name,"匹配 "..tostring(triggers[name].pattern), table.tostring(capture))
    end
    if #capture == 0 then
        return false
    end
    capture[0] = capture[1]
    set.remove(capture, 1)
    global.regex = capture
    if global.debug.level >= 2 then
        message("trace","触发详情",name, table.tostring(triggers[name]))
    end
    return true
end

function get_lines(from, to)
    if from == nil then
        from = -1
    end
    if to == nil then
        to = -1
    end
    if from > to then
        return nil
    end
    if #global.buffer+to < 0 then
        return nil
    end
    local lines = {}
    for i=math.max(1,#global.buffer+from+1),#global.buffer+to+1 do
        set.append(lines, global.buffer[i])
    end
    return lines
end

function get_matches(num)
    if num == nil then
        return global.regex
    end
    return global.regex[num]
end

function gag()
    return --deleteLine()
end

function reset_env()
    threads = {}
    waits = {}
    timers = {}
    collectgarbage("collect")
    resetProfile()
end

local reset_modules = {
    "alias", "trigger", "timer", "client", "common", "config",
    "gps", "template", "dir", "locate", "events",
    "info", "action", "general", "recover", "fight",
    "items", "skills", "admin", "statistics", "pinyin", "flow"
}

local std_modules = {
    ["_G"] = true, ["string"] = true, ["table"] = true, ["io"] = true,
    ["os"] = true, ["math"] = true, ["debug"] = true, ["coroutine"] = true,
    ["package"] = true, ["luasql"] = true, ["luasql.sqlite3"] = true,
    ["yajl"] = true, ["lua-utf8"] = true, ["utf8"] = true,
    ["zip"] = true, ["brimworks"] = true, ["brimworks.zip"] = true, ["rex_pcre"] = true,
    ["lfs"] = true, ["main"] = true, ["gmod"] = true
}

function check_reset_modules()
    if global.debug.level <= 0 then
        return
    end
    local known = {}
    for _,v in ipairs(reset_modules) do
        known[v] = true
    end
    for _,v in pairs(config.jobs) do
        if type(v) == "table" and v.name ~= nil then
            known[v.name] = true
        end
    end
    known["longxiang_pozhang"] = true
    known["tableEx"] = true
    known["set"] = true
    known["stringEx"] = true
    known["timeEx"] = true
    known["mathEx"] = true
    known["color_line"] = true
    for name in pairs(package.loaded) do
        if std_modules[name] == nil and known[name] == nil then
            show("软重置清单可能缺少模块: "..tostring(name), "orange")
        end
    end
end

function soft_reset()
    if global.soft_reset_lock == true then
        return false
    end
    global.soft_reset_lock = true

    if triggers ~= nil then
        triggers.update = true
        triggers.pended = {}
    end

    for name, v in pairs(timers) do
        if name ~= "group" and type(v) == "table" and v.id ~= nil then
            killTimer(v.id)
        end
    end
    for _, v in pairs(aliases) do
        if v ~= nil then
            killAlias(v)
        end
    end

    triggers = nil
    timers = nil
    aliases = nil
    threads = {}
    waits = {}

    for _, v in ipairs(reset_modules) do
        package.loaded[v] = nil
    end
    for _, v in pairs(config.jobs) do
        if type(v) == "table" and v.name ~= nil then
            package.loaded[v.name] = nil
        end
    end
    package.loaded["longxiang_pozhang"] = nil

    local ok, err = pcall(function()
        local chunk = loadfile(get_script_path().."main.lua")
        if chunk == nil then
            error("main.lua 无法加载")
        end
        chunk()
    end)

    global.soft_reset_lock = false

    if ok == true then
        check_reset_modules()
    end

    if ok == false then
        show("软重置失败，改用整包重载："..tostring(err), "red")
        pcall(table.save, get_work_path().."log/automation.tmp", automation)
        reset_env()
        return false
    end

    if coroutine.running() ~= nil then
        coroutine.yield()
    end
    return true
end

function window_wrap()
    return 100 --getWindowWrap()
end

function minimal_resources()
    setConsoleBufferSize(2000, 200)
end

function get_last_cmd()
    return command
end

function simulate(msg)
    return feedTriggers(msg.."\n")
end

function color_line_source()
    if type(copy2decho) == "function" then
        local ok, ret = pcall(copy2decho)
        if ok and type(ret) == "string" then return ret end
    end
    return getCurrentLine()
end

function send_cmd(...)
    return send(...)
end

function show(msg, fcolor, bcolor, breaker)
    bcolor = bcolor or "black"
    bcolor = color_map[bcolor] or bcolor
    fcolor = fcolor or "pink"
    fcolor = color_map[fcolor] or fcolor
    cecho("<:"..bcolor.."><"..fcolor..">"..string.gsub(tostring(msg), "<", "<<")..(breaker or "\n"))
end

function printf(parameter)
    if type(parameter) == "nil" then
        show(" 空字符："..tostring(parameter), "gray")
    elseif type(parameter) == "string" then
        if trigger.is_exist(parameter) == true then
            local switch,multi = {["true"] = "是", ["false"] = "否"},{["true"] = "多行", ["false"] = "单行"}
            show(" 触发："..tostring(parameter).."    属组："..tostring((triggers[parameter].group or "无")).."    优先级："..tostring(triggers[parameter].order), "gray")
            show(" 属性：  生效 - "..switch[tostring(triggers[parameter].options.Enable or false)].."， 一次性 - "..switch[tostring(triggers[parameter].options.OneShot or false)].."， 隐藏显示 - "..switch[tostring(triggers[parameter].options.Gag or false)], "gray")
            show(" 匹配模式："..multi[tostring(triggers[parameter].options.Multi or false)].."    匹配行数："..tostring(triggers[parameter].multilines or 1), "gray")
            show(" 匹配条件："..tostring(triggers[parameter].pattern), "gray")
            show(" 发送指令："..tostring(triggers[parameter].send), "gray")
            if timer.is_exist(parameter) == false then
                return
            end
        end
        if timer.is_exist(parameter) == true then
            local switch = {["true"] = "是", ["false"] = "否"}
            show(" 计时器："..tostring(parameter).."    属组："..tostring((timers[parameter].group or "无")), "gray")
            show(" 属性：  生效 - "..switch[tostring(timers[parameter].options.Enable or false)].."， 一次性 - "..switch[tostring(timers[parameter].options.OneShot or false)], "gray")
            show(" 时长："..tostring(timer.remain(parameter)).." / "..tostring(timers[parameter].seconds).." 秒", "gray")
            show(" 发送指令："..tostring(timers[parameter].send), "gray")
            return
        end
        show(" 字符串："..tostring(parameter), "gray")
    elseif type(parameter) == "number" then
        show(" 数值："..tostring(parameter), "gray")
    elseif type(parameter) == "boolean" then
        show(" 布尔值："..tostring(parameter), "gray")
    elseif type(parameter) == "function" then
        show(" 函数："..tostring(parameter), "gray")
    elseif type(parameter) == "thread" then
        show(" 协程："..tostring(parameter).." ( "..tostring(coroutine.status(parameter).." )"), "gray")
    else
        show(" 表：", "gray")
        for _,v in ipairs(table.fmtstring(parameter)) do
            show(" "..v, "gray")
        end
    end
end

function flush_map()
    require "luasql.sqlite3"
    local env = assert(luasql.sqlite3():connect(get_script_path().."map.db"))
    local db = assert(env:execute("select name,desc,exits,zone,links,esc,npcs,items,tags from rooms"))
    local column = { "name", "desc", "exits", "zone", "links", "esc", "npcs", "items", "tags" }
    local map = {}
    local row

    -- 读取数据
    repeat
        row = db:fetch({})
        if row then
            local nrow = {}
            for k,v in pairs(row) do
                if column[k] == "exits" then
                    if v == "" then
                        v = {{}}
                    else
                        v = string.split(v, ",")
                        for i = 1, #v, 1 do
                            v[i] = string.toset(v[i])
                        end
                    end
                elseif column[k] == "links" then
                    v = string.totable(v)
                elseif column[k] == "npcs" or column[k] == "items" or column[k] == "tags" then
                    v = string.toset(v)
                elseif column[k] == "esc" then
                    v = tonumber(v)
                end
                nrow[column[k]] = v
            end
            table.insert(map, nrow)
        end
    until row == nil
    pcall(function() db:close() end)
    pcall(function() env:close() end)

    -- 为每个房间添加 room_id 字段
    for i, room in ipairs(map) do
        room.room_id = i
    end

    -- 递归生成 Lua 表字符串（多行格式化，room_id 放第一行）
    local function to_lua_str(t, indent)
        indent = indent or 0
        local sp = string.rep("  ", indent)
        local next_sp = string.rep("  ", indent + 1)

        if type(t) ~= "table" then
            if type(t) == "string" then
                return string.format("%q", t)
            else
                return tostring(t)
            end
        end

        -- 判断是数组还是字典
        local is_array = true
        local max_key = 0
        for k,_ in pairs(t) do
            if type(k) ~= "number" then
                is_array = false
                break
            end
            if k > max_key then max_key = k end
        end
        if is_array and max_key == #t then
            -- 数组形式
            if #t == 0 then
                return "{}"
            end
            local elems = {}
            for i, v in ipairs(t) do
                elems[i] = to_lua_str(v, indent + 1)
            end
            return "{ " .. table.concat(elems, ", ") .. " }"
        else
            -- 字典形式：{ ['key'] = value, ... }
            local keys = {}
            for k,_ in pairs(t) do table.insert(keys, k) end
            -- 将 room_id 移到最前面
            local room_id_key = nil
            for i, k in ipairs(keys) do
                if k == "room_id" then
                    room_id_key = k
                    table.remove(keys, i)
                    break
                end
            end
            table.sort(keys, function(a,b) return tostring(a) < tostring(b) end)
            if room_id_key then
                table.insert(keys, 1, room_id_key)
            end

            local pairs_str = {}
            for _, k in ipairs(keys) do
                local key_str
                if type(k) == "string" then
                    key_str = string.format("[%q]", k)
                else
                    key_str = string.format("[%s]", tostring(k))
                end
                local val_str = to_lua_str(t[k], indent + 1)
                table.insert(pairs_str, string.format("%s%s = %s", next_sp, key_str, val_str))
            end
            return "{\n" .. table.concat(pairs_str, ",\n") .. "\n" .. sp .. "}"
        end
    end

    -- 生成完整文件内容
    local file_content = "return {\n"
    local room_strs = {}
    for _, room in ipairs(map) do
        table.insert(room_strs, to_lua_str(room, 1))
    end
    file_content = file_content .. table.concat(room_strs, ",\n") .. "\n}"

    -- 写入文件
    local f,err = io.open(get_script_path().."gps/map.lua", "w")
    if f == nil then
        show("地图文件写入失败："..tostring(err), "red")
        return
    end
    f:write(file_content)
    f:close()

    show("地图已更新（含room_id字段，多行格式，放第一行）", "orange")
end

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")