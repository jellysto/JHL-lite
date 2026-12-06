
color_line = color_line or {}

local ANSI_COLORS = {
    [0]={0,0,0},      [1]={170,0,0},    [2]={0,170,0},    [3]={170,85,0},
    [4]={0,0,170},    [5]={170,0,170},  [6]={0,170,170},  [7]={170,170,170},
    [8]={85,85,85},   [9]={255,85,85},  [10]={0,255,0},   [11]={255,255,85},
    [12]={85,85,255}, [13]={255,85,255},[14]={85,255,255},[15]={255,255,255},
}
local DEFAULT_FG = { 170, 170, 170 }

color_line.MOJIN_GREEN = { 0, 170, 0 }
color_line.MOJIN_GREEN_BRIGHT = { 0, 255, 0 }
color_line.MOJIN_WHITE = { 255, 255, 255 }

local function utf8_char_len(byte)
    if byte < 0x80 then return 1 end
    if byte < 0xE0 then return 2 end
    if byte < 0xF0 then return 3 end
    return 4
end

local function ansi_256_color(n)
    if n < 16 then return ANSI_COLORS[n] end
    if n >= 232 then
        local v = math.floor((n - 232) * 10 / 36 + 8)
        return { v, v, v }
    end
    n = n - 16
    local levels = { 0, 95, 135, 175, 215, 255 }
    return {
        levels[math.floor(n / 36) + 1] or 0,
        levels[math.floor((n % 36) / 6) + 1] or 0,
        levels[(n % 6) + 1] or 0,
    }
end

function color_line.parse_ansi(raw)
    local cells = {}
    if type(raw) ~= "string" then return cells end
    local fg = DEFAULT_FG
    local i, n = 1, #raw
    while i <= n do
        local esc_len = 0
        if string.byte(raw, i) == 27 and raw:sub(i+1, i+1) == "[" then
            esc_len = 1
        elseif raw:sub(i, i+1) == "\\e" and raw:sub(i+2, i+2) == "[" then
            esc_len = 2
        end
        if esc_len > 0 then
            local body_start = i + esc_len + 1
            local j = raw:find("m", body_start, true)
            if j == nil then
                cells[#cells+1] = { char = raw:sub(i, i), color = fg }
                i = i + 1
            else
                local ids = {}
                for num in raw:sub(body_start, j - 1):gmatch("%d+") do
                    ids[#ids+1] = tonumber(num)
                end
                local bold = false
                for _, v in ipairs(ids) do if v == 1 then bold = true end end
                local k = 1
                while k <= #ids do
                    local v = ids[k]
                    if v >= 30 and v <= 37 then
                        fg = ANSI_COLORS[v - 30 + (bold and 8 or 0)]
                    elseif v >= 90 and v <= 97 then
                        fg = ANSI_COLORS[v - 90 + 8]
                    elseif v == 39 or v == 0 then
                        fg = DEFAULT_FG
                    elseif v == 38 and ids[k+1] == 5 and ids[k+2] ~= nil then
                        fg = ansi_256_color(ids[k+2]); k = k + 2
                    elseif v == 38 and ids[k+1] == 2 and ids[k+2] and ids[k+3] and ids[k+4] then
                        fg = { ids[k+2], ids[k+3], ids[k+4] }; k = k + 4
                    end
                    k = k + 1
                end
                i = j + 1
            end
        else
            local len = utf8_char_len(string.byte(raw, i))
            cells[#cells+1] = { char = raw:sub(i, i + len - 1), color = fg }
            i = i + len
        end
    end
    return cells
end

function color_line.parse_decho(raw)
    local cells = {}
    if type(raw) ~= "string" then return cells end
    local fg = DEFAULT_FG
    local i, n = 1, #raw
    while i <= n do
        if raw:sub(i, i) == "<" then
            local j = raw:find(">", i + 1, true)
            if j == nil then
                cells[#cells+1] = { char = "<", color = fg }
                i = i + 1
            else
                local tag = raw:sub(i + 1, j - 1)
                local r, g, b = string.match(tag, "^(%d+),(%d+),(%d+)")
                if r ~= nil then
                    fg = { tonumber(r), tonumber(g), tonumber(b) }
                elseif tag == "r" then
                    fg = DEFAULT_FG
                end
                i = j + 1
            end
        else
            local len = utf8_char_len(string.byte(raw, i))
            cells[#cells+1] = { char = raw:sub(i, i + len - 1), color = fg }
            i = i + len
        end
    end
    return cells
end

function color_line.cells()
    local src = nil
    if type(color_line_source) == "function" then
        local ok, ret = pcall(color_line_source)
        if ok then src = ret end
    end
    if type(src) ~= "string" then return {} end
    if src:find("\27[", 1, true) or src:find("\\e[", 1, true) then
        return color_line.parse_ansi(src)
    end
    if src:find("<", 1, true) then
        return color_line.parse_decho(src)
    end
    return color_line.parse_ansi(src)
end

local function color_key(c)
    if c == nil then return "nil" end
    return tostring(c[1])..","..tostring(c[2])..","..tostring(c[3])
end

function color_line.background(cells)
    local counts = {}
    local best, best_n = nil, 0
    for _, cell in ipairs(cells) do
        local k = color_key(cell.color)
        counts[k] = (counts[k] or 0) + 1
        if counts[k] > best_n then
            best_n = counts[k]
            best = cell.color
        end
    end
    return best
end

function color_line.bits(cells, from, to, bg)
    if bg == nil then bg = color_line.background(cells) end
    local out = {}
    for col = from, to do
        local cell = cells[col + 1]
        if cell ~= nil and cell.color ~= nil and bg ~= nil and color_key(cell.color) == color_key(bg) then
            out[#out+1] = "0"
        else
            out[#out+1] = "1"
        end
    end
    return table.concat(out)
end

function color_line.anchor(cells, col)
    local cell = cells[(col or 4) + 1]
    return cell and cell.color or nil
end

function color_line.highlight(cells)
    local bg = color_line.background(cells)
    if bg == nil then return nil end
    local found, count = nil, 0
    for _, cell in ipairs(cells) do
        if color_key(cell.color) ~= color_key(bg) then
            if count == 0 then found = cell.char end
            count = count + 1
        end
    end
    if count == 1 then return found end
    return nil
end

local function same_color(a, b)
    return a ~= nil and b ~= nil and a[1] == b[1] and a[2] == b[2] and a[3] == b[3]
end

function color_line.bits_original(cells, from, to)
    local bg = color_line.anchor(cells, 4)
    if bg == nil then bg = color_line.background(cells) end
    local out = {}
    for col = from, to do
        local cell = cells[col + 1]
        if cell ~= nil and cell.color ~= nil and bg ~= nil
                and color_key(cell.color) == color_key(bg) then
            out[#out+1] = "0"
        else
            out[#out+1] = "1"
        end
    end
    return table.concat(out)
end

function color_line.white_char(cells)
    local found, count = nil, 0
    for _, cell in ipairs(cells) do
        if same_color(cell.color, color_line.MOJIN_WHITE) then
            found = cell.char
            count = count + 1
        end
    end
    if count == 1 then return found end
    return nil
end
