require "color_line"

local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务战斗"] = 3,
    ["任务完成"] = 4,
    ["任务失败"] = 5,
}

local place = {
    ["蜀中成都青羊宫"] = 2132, ["蜀中成都刘备殿"] = 2135, ["蜀中成都诸葛亮殿"] = 2136, ["湖北襄阳新罗坊"]  = 2667, 
    ["河南洛阳洛神庙"] = 2499, ["河南洛阳贡书处"] = 2503, ["河南洛阳白马寺"]   = 2537, ["河南洛阳负图寺"]  = 2520, 
    ["河南洛阳吕祖庵"] = 2522, ["河南洛阳上清宫"] = 2523, ["长安城阿房宫"]     = 2542, ["长安城东岳庙"]    = 2564, 
}

local MOJIN_CHAR = "傻|比|逗|菜|饕|疯|婴|狗|虎|熊|虾|猫|蝎|龙|鼠|牛|凤|鹿|麟|麒|梦|咀|啸|萧|莫|鱼|龟|蛇|兔|马|羊|郎|顿|皇|帝|图|王|西|茜"

-- ========== 数字图案字典（精确匹配） ==========
local NUMS = {
    [1] = "0001000100010001000100010001",
    [2] = "1111000100011111100010001111",
    [3] = "1111000100011111000100011111",
    [4] = "1001100110011111000100010001",
    [5] = "1111100010001111000100011111",
    [6] = "1111100010001111100110011111",
    [7] = "1111000100010001000100010001",
    [8] = "1111100110011111100110011111",
    [9] = "1111100110011111000100011111",
}

local function flip_bits(s)
    local out = {}
    for i = 1, #s do
        out[i] = s:sub(i, i) == "0" and "1" or "0"
    end
    return table.concat(out)
end

local function match(pat)
    local rev = flip_bits(pat)
    for n, p in pairs(NUMS) do
        if p == pat or p == rev then return n end
    end
    return nil
end

-- ========== 逐行颜色收集器（替代原 mojin_online） ==========
local mojin_rows = {}
local mojin_row_count = 0

function mojin_online(line)
    local cells = color_line.cells()
    local row_bits = color_line.bits_original(cells, 0, 8)
    if #row_bits < 9 then
        show("\n脚本：颜色信息不可用，跳过该行", "red")
        mojin_rows, mojin_row_count = {}, 0
        return
    end

    mojin_row_count = mojin_row_count + 1
    mojin_rows[mojin_row_count] = row_bits

    if mojin_row_count == 7 then
        local left_pattern = ""
        local right_pattern = ""
        for r = 1, 7 do
            local bits = mojin_rows[r]
            left_pattern = left_pattern .. bits:sub(1, 4)
            right_pattern = right_pattern .. bits:sub(6, 9)
        end

        local a = match(left_pattern)
        local b = match(right_pattern)
        if a and b then
            config.jobs["摸金任务"].dest = ""
            trigger.enable("mojin_pattern_2")
            trigger.disable("mojin_pattern")
            show("\n脚本提示数字：" .. a .. " " .. b, "green")
            send_cmd("press " .. a .. " " .. b)
            mojin_rows, mojin_row_count = {}, 0
        else
            trigger.disable("mojin_pattern")
            show("\n脚本：数字识别失败，跳过", "red")
            mojin_rows, mojin_row_count = {}, 0
            config.jobs["摸金任务"].number_fail = true
        end
    end
end

-- ========== 触发器配置 ==========
function enable_mojin_job()
    trigger.delete_group("mojin_job")
    trigger.add("mojin_pattern", "mojin_online(get_matches(0))", "mojin_job", {Enable=false}, 90, "^("..MOJIN_CHAR..")+$")
    trigger.add("mojin_pattern_1", "mojin_get_info()", "mojin_job", {Enable=false}, 90, "^\\S*("..MOJIN_CHAR..")+\\S*$")
    trigger.add("mojin_pattern_2", "mojin_enemy_info()", "mojin_job", {Enable=false}, 90, "^你发现是熟人，自己前不久在丽春院的时候刚刚和(\\S+)一起喝过酒。遂把锄头一扔大声说道：“相好的，人可以走，东西留下。”$")
    trigger.add("mojin_pattern_3", "mojin_enemy_esc()", "mojin_job", {Enable=false}, 90, "^(\\S+)见势不妙，扔下包袱落荒而逃。你也不追赶，将包袱拿了起来。$")
    trigger.add("mojin_pattern_4", "mojin_zhitiao_info()", "mojin_job", {Enable=false}, 90, "^纸条内容如下：$")
end

function disable_mojin_job()
    trigger.delete_group("mojin_job")
end

-- ========== 颜色提取（用于纸条地点） ==========
function mojin_get_info()
    local cells = color_line.cells()
    local white_char = color_line.white_char(cells)

    if white_char ~= nil and white_char ~= "" then
        config.jobs["摸金任务"].dest = config.jobs["摸金任务"].dest .. white_char
        show("[摸金] 颜色提取: " .. tostring(config.jobs["摸金任务"].dest), "yellow")
    elseif #cells > 0 then
        show("[摸金] 该行没有恰好一个纯白字符，跳过", "yellow")
    else
        show("[摸金] 该行颜色信息不可用，跳过", "yellow")
    end
end

function mojin_enemy_info()
    trigger.disable("mojin_pattern_2")
    config.jobs["摸金任务"].npc_name = get_matches(1)
end

function mojin_enemy_esc()
    if get_matches(1) == config.jobs["摸金任务"].npc_name then
        if var.fight ~= nil then var.fight.stop = 0 end
        jia_min()
        trigger.disable("mojin_pattern_3")
    end
end

function mojin_zhitiao_info()
    trigger.enable("mojin_pattern_1")
    trigger.disable("mojin_pattern_4")
    config.jobs["摸金任务"].dest = ""
    send_cmd("set number ok")
end

-- =================================================================
-- 任务主逻辑（完全保留原样）
-- =================================================================
if automation.timer["mojin_cd"] ~= nil then
    config.jobs["摸金任务"].active = false
    local seconds = math.max(0.001, automation.timer["mojin_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["mojin_cd"], seconds)
    automation.timer["mojin_cd"] = nil
else
    config.jobs["摸金任务"].active = true
end

function mojin_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job ］")
    automation.idle = false
    var.job = var.job or { name = "摸金任务" }
    var.job.statistics = var.job.statistics or { name = "摸金任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["摸金任务"].phase == nil then
        config.jobs["摸金任务"].phase = phase["任务获取"]
    end

    if config.jobs["摸金任务"].phase == phase["任务获取"] then
        local rc = mojin_job_p1()
        if rc ~= nil then return mojin_job_return(rc) end
    end
    if config.jobs["摸金任务"].phase == phase["任务执行"] then
        local rc = mojin_job_p2()
        if rc ~= nil then return mojin_job_return(rc) end
    end
    if config.jobs["摸金任务"].phase == phase["任务战斗"] then
        local rc = mojin_job_p3()
        if rc ~= nil then return mojin_job_return(rc) end
    end
    if config.jobs["摸金任务"].phase == phase["任务完成"] then
        return mojin_job_return(mojin_job_p4())
    end
    if config.jobs["摸金任务"].phase == phase["任务失败"] then
        return mojin_job_return(mojin_job_p5())
    end
end

function mojin_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("mojin_job")
    statistics_append("摸金任务")
    var.job = nil
    return rc
end

function mojin_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_p1 ］")

    local rc = go(2830, "flyto")
    if rc ~= 0 then return rc end   

    config.jobs["摸金任务"].npc_name, config.jobs["摸金任务"].dest = nil, nil

    local l = wait_line("ask yi shiye about 摸金", 30, nil, nil, 
            "^你向易师爷打听有关「摸金」的消息。$|"..
            "^这里没有 yi shiye 这个人。$|"..
            "^但是很显然的，\\S+现在的状况没有办法给你任何答覆。$|"..
            "^(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(2)
        return mojin_job_p1()
    elseif string.match(l[0], "现在的状况没有办法给你任何答覆") then
        wait(5)
        return mojin_job_p1()
    elseif l[0] == "这里没有 yi shiye 这个人。" then
        config.jobs["摸金任务"].phase = phase["任务获取"]
        return 1
    elseif l[0] == "你向易师爷打听有关「摸金」的消息。" then
        l = wait_line(nil, 30, nil, nil,
            "^易师爷说道：近日听闻在(\\S+)一带有古董出世，\\S+有没有兴趣一观呢。$|"..
            "^易师爷说道：你这周挖坟次数已经太多了。$|"..
            "^易师爷说道：你怎么还不快去？$|"..
            "^易师爷说道：你上次的活没做成，爷现在对你很不放心。$")
        if l == false then return -1
        elseif l[0] == "易师爷说道：你这周挖坟次数已经太多了。" then
            config.jobs["摸金任务"].active = false
            timer.add("mojin_cd", 86399, "config.jobs['摸金任务'].active = true", "mojin_cd", {Enable=true, OneShot=true})
            config.jobs["摸金任务"].phase = phase["任务获取"]
            return 1
        elseif l[0] == "易师爷说道：你上次的活没做成，爷现在对你很不放心。" then
            config.jobs["摸金任务"].active = false
            timer.add("mojin_cd", 31, "config.jobs['摸金任务'].active = true", "mojin_cd", {Enable=true, OneShot=true})
            config.jobs["摸金任务"].phase = phase["任务获取"] 
            return 1
        elseif l[0] == "易师爷说道：你怎么还不快去？" then
            return mojin_job_p5()
        elseif place[l[1]] == nil then
            show("\n未知地点：" .. tostring(l[1]) .. "，放弃任务", "red")
            return mojin_job_p5()
        else
            config.jobs["摸金任务"].dest = place[l[1]]
            config.jobs["摸金任务"].phase = phase["任务执行"]
            return
        end   
    end
end

function mojin_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_p2 ］")

    local rc = go(config.jobs["摸金任务"].dest, "flyto")
    if rc ~= 0 then return rc end

    config.jobs["摸金任务"].number_fail = nil
    trigger.enable("mojin_pattern")
    local num = 0
    local dig_ok = false
    repeat
        num = num + 1
        local l = wait_line("dig", 3.5, nil, nil, '^石板下文下面画着复杂的图案，你看了半天，觉得应该是两个数字。$')
        if l then 
            trigger.enable("mojin_pattern_4") 
            dig_ok = true
            break 
        end
    until num > 30
    if not dig_ok then 
        return mojin_job_p3() 
    end

    local l = false
    local wait_count = 0
    while wait_count < 10 do
        wait_count = wait_count + 1
        l = wait_line(nil, 3, nil, nil,
            '^设定环境变量：number = "ok"$|' ..
            '^你按错了机关，这里突然产生了塌方，你被迫退了出来。$'
        )
        if l or config.jobs["摸金任务"].number_fail then break end
    end
    trigger.disable("mojin_pattern_1")
    trigger.disable("mojin_pattern_2")
    trigger.disable("mojin_pattern_4")

    if config.jobs["摸金任务"].number_fail then
        config.jobs["摸金任务"].number_fail = nil
        return mojin_job_p5()
    end
    if l == false then
        return mojin_job_p5()
    end

    if l[0] == '设定环境变量：number = "ok"' then
        wait(1)
        wait_no_busy()
        config.jobs["摸金任务"].phase = phase["任务战斗"]
        return
    elseif l[0] == '你按错了机关，这里突然产生了塌方，你被迫退了出来。' then
        wait(2)
        wait_no_busy()
        return mojin_job_p5()
    end
end

function mojin_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_p3 ］")

    local dest = parse(config.jobs["摸金任务"].dest)
    dest = get_room_id_by_tag("nojob", dest, "exclude")
    if #dest == 0 then
        show("\n排除 nojob 后无结果", "red")
        return mojin_job_p5()
    end
    while #dest > 0 do
        local id = set.pop(dest)
        local rc = go(id)
        if rc == 0 then
            local l = wait_line("look", 1, nil, nil, "^[> ]*\\S+摸金校尉 (\\S+)\\((.+)\\)$")
            if l == false then
                show("\n前往下个地点","red")
            else
                if config.jobs["摸金任务"].npc_name == l[1] then
                    trigger.enable("mojin_pattern_3") 
                    send_cmd("kill " .. string.lower(l[2]))
                    local fc = fight()
                    if fc == 0 then 
                        trigger.disable("mojin_pattern_3")
                        wait_no_busy("halt")
                        config.jobs["摸金任务"].phase = phase["任务完成"]
                        return
                    end
                end
            end 
        end   
    end
    wait(1)
    return mojin_job_p5()   
end

function mojin_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_p4 ］")

    local rc = go(2830, "flyto")
    if rc ~= 0 then return rc end    
    local l = wait_line("give yi gu dong", 30, nil, nil, "^易师爷看你还在这里，对你挥了挥手：“你怎么还在这里啊，崇拜爷吗？不用崇拜爷了，爷只是个传说。”$")
    if l == false then return -1 end
    var.job.statistics.result = "成功"
    run("unset number")
    if recover(config.job_nl) < 0 then
        return -1
    end
    if run_score() < 0 then
        return -1
    end
    config.jobs["摸金任务"].phase = phase["任务获取"] 
    config.jobs["摸金任务"].npc_name = ""
    config.jobs["摸金任务"].dest = ""
    return 0
end

function mojin_job_p5()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ mojin_job_p5 ］")
    run("unset number")
    local rc = go(2830, "flyto")
    if rc ~= 0 then return rc end       

    local l = wait_line("ask yi shiye about 放弃", 30, nil, nil, "^你向易师爷打听有关「放弃」的消息。$")
    if l == false then return -1 end
    config.jobs["摸金任务"].active = false
    config.jobs["摸金任务"].phase = phase["任务获取"] 
    timer.add("mojin_cd", 60, "config.jobs['摸金任务'].active = true", "mojin_cd", {Enable=true, OneShot=true})
    config.jobs["摸金任务"].npc_name = ""
    config.jobs["摸金任务"].dest = ""
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

config.jobs["摸金任务"].func = mojin_job
config.jobs["摸金任务"].efunc = enable_mojin_job
config.jobs["摸金任务"].dfunc = disable_mojin_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")