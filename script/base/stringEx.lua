--[[
========================
  扩展字符(串)操作模块
========================
  string.isen(c)                判断字符 c 是否为英文字符，只能判断一个字符。如参数传入字符串，则只对第一个字符进行判断
  string.is_empty(c)            判断字符 c 是否为空
  string.count(s, c)            统计字符串 s 中字符 c 出现的次数
  string.split(s, d)            将字符串 s 以分隔符 d 拆分
  string.trim(s)                去除字符串 s 两端的空白
  string.concat(...)            将若干个独立字符串连接成一个字符串
  string.toset(s)               将字符串 s 转换成集合
  string.totable(s)             将字符串 s 转换成表
--]]

string = string or {}

function string.isen(c)
    if string.byte(c) <= 127 then
        return true
    else
        return false
    end
end

function string.is_empty(c)
    if c == nil or c == "" then
        return true
    else
        return false
    end
end

function string.count(s, c)
    local i = 0
    for a in string.gmatch(s, c) do
        i = i + 1
    end
    return i
end

function string.split(s, d)
    if d == nil or d == "" then
        return { s }
    end
    local r,from = {},1
    local delim_from,delim_to = string.find(s, d, from)
    while delim_from do
        if delim_to < delim_from then
            break
        end
        set.append(r, string.sub(s, from, delim_from-1))
        from = delim_to + 1
        delim_from,delim_to = string.find(s, d, from)
    end
    set.append(r, string.sub(s, from))
    return r
end

function string.trim(s)
    return s:gsub("^%s*(.-)%s*$", "%1")
end

function string.concat(...)
    return set.concat({...}, "")
end

function string.toset(s)
    if s == "" then
        return {}
    else
        return string.split(s, "|")
    end
end

function string.totable(s)
    if s == "" then
        return {}
    elseif string.match(s, "^{.*}$") then
        return loadstring("return "..s)()
    elseif string.match(s, "|") then
        return string.split(s, "|")
    else
        return false
    end
end

