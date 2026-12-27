local phase = {
    ["任务获取"] = 1,
    ["任务投身"] = 2,
    ["任务执行"] = 3,
    ["任务完成"] = 4,
    ["任务失败"] = 5,
}

local area = {
    ["北方"] = "北", ["北面"] = "北", ["北部"] = "北", ["乌弄城"] = "北", ["剑川"] = "北",
    ["东方"] = "东", ["东面"] = "东", ["东部"] = "东", ["阳宗镇"] = "东", ["滇池"] = "东", ["罗伽甸"] = "东", ["步雄部"] = "东", ["沿池堤岸"] = "东", ["星云湖畔"] = "东",
    ["南方"] = "南", ["南面"] = "南", ["南部"] = "南", ["喜州城"] = "南", ["妃丽湖"] = "南", ["武定镇"] = "南", ["河西镇"] = "南", ["龙口城"] = "南", ["鲁望镇"] = "南",
    ["西方"] = "西", ["西面"] = "西", ["西部"] = "西", ["巴的甸"] = "西", ["蜜纳甸"] = "西", ["易溪部"] = "西", ["阿头部"] = "西", ["镇雄"] = "西", ["葛鲁城"] = "西", ["碧罗雪山"] = "西", ["泸水沿岸"] = "西",
    ["中方"] = "中", ["中面"] = "中", ["中部"] = "中", ["黑龙岭"] = "中", ["石刻经幢"] = "中", ["金汁河畔"] = "中", ["大叠水瀑布"] = "中"
}

local zone = {
    ["北"] = {
        ["point"] = 169,
        ["path"]  = {168, 294, 300, 294, 295, 294, 168, 167, 166, 165,
                     164, 163, 161, 162, 150, 151, 158, 159, 160, 159,
                     158, 161, 163, 164, 165, 166, 167, 304, 305, 306,
                     307, 308, 307, 309, 312, 309, 310, 309, 311, 309,
                     307, 306, 305, 304, 167, 168, 169
        },
    },
    ["东"] = {
        ["point"] = 251,
        ["path"]  = {252, 253, 254, 227, 228, 235, 236, 237, 238, 237,
                     236, 245, 246, 247, 248, 249, 248, 247, 246, 250,
                     251, 255, 256, 257, 256, 255, 258, 259, 260, 261,
                     273, 274, 275, 274, 273, 261, 272, 261, 262, 263,
                     264, 265, 266, 267, 266, 265, 271, 265, 268, 269,
                     270, 269, 268, 265, 264, 263, 262, 261, 260, 259,
                     258, 255, 251,
        },
    },
    ["南"] = {
        ["point"] = 143,
        ["path"]  = {142, 141, 127, 324, 127, 121, 122, 125, 122, 126,
                     122, 123, 124, 123, 122, 121, 127, 128, 135, 140,
                     135, 136, 135, 137, 138, 139, 138, 137, 135, 128,
                     129, 130, 129, 131, 132, 131, 133, 134, 133, 131,
                     129, 128, 127, 141, 142, 143,
        },
    },
    ["西"] = {
        ["point"] = 171,
        ["path"]  = {172, 173, 174, 150, 151, 158, 159, 160, 159, 158,
                     161, 162, 161, 163, 164, 165, 166, 167, 166, 165,
                     164, 163, 161, 158, 151, 152, 153, 154, 155, 154,
                     153, 156, 157, 156, 148, 149, 150, 174, 175, 147,
                     146, 145, 146, 147, 175, 174, 173, 172, 171,
        },
    },
    ["中"] = {
        ["point"] = 231,
        ["path"]  = {230, 229, 228, 235, 236, 237, 238, 237, 236, 245,
                     246, 247, 248, 249, 248, 247, 246, 250, 251, 255,
                     256, 257, 256, 255, 258, 259, 260, 261, 260, 259,
                     258, 255, 251, 252, 253, 254, 227, 223, 224, 225,
                     226, 225, 224, 223, 220, 219, 218, 219, 220, 221,
                     222, 221, 220, 223, 227, 228, 229, 230, 231,
        },
    },
}

local target = {
    "帮匪", "草寇", "盗匪", "盗贼", "盗贼王", "地痞", "独行盗", "恶霸", "流寇", "流氓",
    "流氓头", "路霸", "毛贼", "蒙面客", "强盗", "强盗头", "抢匪", "山大王", "山贼", "山贼头",
    "山寨大王", "土匪", "土匪头", "无赖", "小贼", "一品堂杀手", "贼头",
}


if automation.timer["zhian_job_cd"] ~= nil then
    config.jobs["大理治安"].active = false
    local seconds = math.max(0.001, automation.timer["zhian_job_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["zhian_job_cd"], seconds)
    automation.timer["zhian_job_cd"] = nil
else
    config.jobs["大理治安"].active = true
end

function enable_zhian_job()
    trigger.delete_group("dl_zhian_job")
    trigger.add("zhian_enemy_faint", "zhian_enemy_faint()", "dl_zhian_job", {Enable=false}, 99, "^[> ]*(?:"..set.concat(target, '|')..")脚下一个不稳，跌在地上昏了过去。$")
end

function disable_zhian_job()
    trigger.delete_group("dl_zhian_job")
end


function zhian_enemy_faint()
    trigger.disable("zhian_enemy_faint")
    if var.fight ~= nil then var.fight.stop = 0 end
end

--===========================================================

function zhian_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job ］")
    automation.idle = false
    var.job = var.job or { name = "大理治安" }
    var.job.statistics = var.job.statistics or { name = "大理治安" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["大理治安"].phase == nil then
        config.jobs["大理治安"].phase = phase["任务获取"]
    end

    if config.jobs["大理治安"].phase == phase["任务获取"] then
        local rc = zhian_job_p1()
        if rc ~= nil then return zhian_job_finish(rc) end
    end
    if config.jobs["大理治安"].phase == phase["任务投身"] then
        local rc = zhian_job_p2()
        if rc ~= nil then return zhian_job_finish(rc) end
    end
    if config.jobs["大理治安"].phase == phase["任务执行"] then
        local rc = zhian_job_p3()
        if rc ~= nil then return zhian_job_finish(rc) end
    end
    if config.jobs["大理治安"].phase == phase["任务完成"] then
        return zhian_job_finish(zhian_job_p4())
    end
    if config.jobs["大理治安"].phase == phase["任务失败"] then
        return zhian_job_finish(zhian_job_p5(), true)
    end
end

function zhian_job_reset_state()
    config.jobs["大理治安"].phase = phase["任务获取"]
    config.jobs["大理治安"].ask_dest = nil
    config.jobs["大理治安"].target_npc = nil
    config.jobs["大理治安"].search_times = nil
    if var.job then var.job.enemy_name = nil end
end

function zhian_job_finish(rc, from_abandon)
    if rc == -1 and not from_abandon and var.job ~= nil
       and (config.jobs["大理治安"].phase or 0) >= phase["任务执行"] then
        local arc = zhian_job_p5()
        if arc == -1 then
            zhian_job_reset_state()
        end
    end
    return zhian_job_return(rc)
end

if (config.jobs["大理治安"].phase or 0) >= phase["任务执行"] then
    zhian_job_reset_state()
end

function zhian_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("dl_zhian_job")
    statistics_append("大理治安")
    var.job = nil
    return rc
end

function zhian_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_p1 ］")
    automation.idle = false
    config.jobs["大理治安"].ask_dest = config.jobs["大理治安"].ask_dest or 182
    if env.current.id[1] ~= config.jobs["大理治安"].ask_dest then
        local rc = go(config.jobs["大理治安"].ask_dest, "flyto")
        if rc ~= 0 then return rc end
    end

    local ask_npc = nil
    if config.jobs["大理治安"].ask_dest == 182 then
        ask_npc = "fan ye"
    elseif config.jobs["大理治安"].ask_dest == 181 then
        ask_npc = "hua hegen"
    else
        ask_npc = "ba tianshi"
    end

    local l = wait_line("ask " .. ask_npc .. " about 治安", 30, nil, nil, "^[> ]*你向\\S+打听有关「治安」的消息。$|"..
                                                                          "^[> ]*这里没有 ".. ask_npc .." 这个人。$|"..
                                                                          "^[> ]*(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return zhian_job_p1()
    elseif string.match(l[0], "这里没有") then
        config.jobs["大理治安"].phase = phase["任务获取"]
        return 1
    else
        l = wait_line(nil, 30, nil, nil, "^[> ]*(范骅|华赫艮|巴天石)说道：.*")
        if l == false or string.match(l[0] , "手头的活干完吧") then
            return zhian_job_p5()
        elseif string.match(l[0], "功力不够") then
            config.jobs["大理治安"].active = false
            timer.add("zhian_job_cd", 86399, "config.jobs['大理治安'].active = true", "zhian_job_cd", {Enable=true, OneShot=true})
            config.jobs["大理治安"].phase = phase["任务获取"]
            config.jobs["大理治安"].ask_dest = nil
            return 1
        elseif string.match(l[0], "素无瓜葛") then
            config.jobs["大理治安"].phase = phase["任务投身"]
            return
        elseif string.match(l[0], "请先回去休息") then
            if l[1] == "范骅" then
                config.jobs["大理治安"].ask_dest = 180
            elseif l[1] == "华赫艮" then
                config.jobs["大理治安"].ask_dest = 182
            else
                config.jobs["大理治安"].ask_dest = 181
            end
            automation.idle = false
            show("\n10秒后切换目标！！ ", "red")
            wait(10)
            return zhian_job_p1()
        else
            -- 分析方位，建立出发前准备
            local job_area
            for k, v in pairs(area) do
                if string.find(l[0], k, 1, true) then
                    job_area = v
                    break
                end
            end
            if job_area == nil then return zhian_job_p5() end
            local z = zone[job_area]
            config.jobs["大理治安"].point = z.point                   --取得搜索起点      
            config.jobs["大理治安"].path = z.path                     --取得搜索路径

            local rc = go(315, "flyto")
            if rc ~= 0 then return rc end
            l = wait_line("ask gao shengtai about 铁链", 30, nil, nil, "^[> ]*你向高升泰打听有关「铁链」的消息。$")   --从逻辑上说这里不需要单独处理 没有投身的ask 铁链行为！！
            if l == false then return zhian_job_p5() end
            config.jobs["大理治安"].phase = phase["任务执行"]
            return zhian_job_p3()
        end
    end
end

function zhian_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_p2 ］")
    if env.current.id[1] ~= 177 then
        local rc = go(177, "flyto")
        if rc ~= 0 then return rc end
    end
    local l = wait_line("ask chu wanli about 投身", 30, nil, nil,   "^[> ]*你向褚万里打听有关「投身」的消息。$|"..
                                                                    "^[> ]*这里没有 chu wanli 这个人。$|"..
                                                                    "^[> ]*(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return zhian_job_p2()
    elseif string.match(l[0], "这里没有") then
        config.jobs["大理治安"].phase = phase["任务获取"]
        return 1
    else
        l = wait_line(nil, 30, nil, nil, "^[> ]*褚万里说道：\\S+已是江湖上赫赫有名的高手，大理偏蛮小国，怎敢劳阁下屈尊？$|"..
                                         "^[> ]*褚万里瞧了你一眼，奇怪道：“你已经是大理军官了呀，还来问我作什么？”$|"..
                                         "^[> ]*褚万里说道：好吧，我收你为王府家臣，希望\\S+为大理勤勉出力，保国安民。$")
        if l == false then return -1
        elseif string.match(l[0], "赫赫有名") then
            config.jobs["大理治安"].active = false
            timer.add("zhian_job_cd", 86399, "config.jobs['大理治安'].active = true", "zhian_job_cd", {Enable=true, OneShot=true})
            config.jobs["大理治安"].phase = phase["任务获取"]
            config.jobs["大理治安"].ask_dest = nil
            return 1
        else
            config.jobs["大理治安"].phase = phase["任务获取"]
            return zhian_job_p1()
        end
    end
end

local function go_room(room)
    local rc = go(room)
    if rc ~= 0 and is_fighting() == 1 then
        wait_no_busy("halt")
        rc = go(room)
    end
    return rc
end

local function try_follow(npc)
    local l = wait_line("ask "..npc.." about 治安", 1, nil, nil, "^[> ]*你向\\S+打听有关「治安」的消息。$|".."^[> ]*对方正忙着呢，你等会儿在问话吧。$")
    if not l then return nil 
    elseif l[0] == "对方正忙着呢，你等会儿在问话吧。" then
        config.jobs["大理治安"].target_npc = npc
        return true
    end
    l = wait_line(nil, 1, nil, nil, "^[> ]*\\S+「嘿嘿嘿」奸笑了几声。$")
    if not l then return nil end
    config.jobs["大理治安"].target_npc = npc    -- 嘿嘿命中后才确定是目标，此时赋值
    l = wait_line("follow "..npc, 1, nil, nil, "^[> ]*你决定开始跟随\\S+一起行动。$")
    if not l then return false end
    return true
end

-- 在房间找目标：找到且逮捕成功 → follow_target；失败 → on_fail(room)（返回非nil则结束，nil则继续下一个obj）；没找到 → nil
local function try_room_target(room, on_fail)
    local pattern = "^[> ]*(?:\\S+ )*(?:"..set.concat(target, '|')..")\\((.+)\\)$"
    for _, obj in ipairs(env.current.objs) do
        local m = regex.match("  "..obj, pattern)
        if m then
            local rc = try_follow(string.lower(m[1]))
            if rc == true then
                return follow_target()
            elseif rc == nil then
                -- 非目标：跳过，继续检查下一个 room
                show("不是目标 "..string.lower(m[1]).."，继续搜索", "orange")
            else
                local r = on_fail(room)       -- false（确认目标但 follow 失败）→ lost_search
                if r ~= nil then return r end
            end
        end
    end
    return nil
end

function zhian_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_p3 ］")

    config.jobs["大理治安"].search_times = config.jobs["大理治安"].search_times or 0
    local rc = go(config.jobs["大理治安"].point, "flyto")
    if rc ~= 0 then return rc end

    run("unwield all;wield chain")
    carryon.wield = {"铁链:chain", ""}
    recover(config.job_nl)
    show("\n此处实在不是在干嘛，等到22秒！！ ", "red")
    wait(22)
    automation.idle = false
    
    for _, room in ipairs(config.jobs["大理治安"].path) do
        local rc = go_room(room)
        if rc ~= 0 then
            show("跳过房间 "..room, "red")
        else
            local r = try_room_target(room, lost_search)
            if r ~= nil then return r end
        end
    end

    config.jobs["大理治安"].search_times = config.jobs["大理治安"].search_times + 1
    if config.jobs["大理治安"].search_times >= 2 then return zhian_job_p5() end
    return zhian_job_p3()
end

function lost_search(id)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ lost_search ］")

    local lost_room = id
    local rooms = get_room_id_by_tag("nojob", get_room_id_by_range(2, lost_room), "exclude")
    for _, room in ipairs(rooms) do
        local rc = go_room(room)
        if rc ~= 0 then
            show("跳过房间 "..room, "red")
        else
            local r = try_room_target(room, function() return nil end)
            if r ~= nil then return r end
        end
    end
    return zhian_job_p3()
end

function follow_target()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ follow_target ］")

    local l = wait_line("arrest " .. config.jobs["大理治安"].target_npc, 40, nil, nil, "^[> ]*人家没在惹事生非，你锁捕不了！$|".."^[> ]*你(?:喝道|高喊一声)：.+！$|".."^[> ]*这里并无此人！$|"..
                                                                                       "^[> ]*此人已经交给其他官员处理，请不要妨碍同僚执行公务！$")
    if l == false then return zhian_job_p3()
    elseif l[0] == "人家没在惹事生非，你锁捕不了！" then
        wait(2)
        return follow_target()
    elseif l[0] == "这里并无此人！" then
        return zhian_job_p3()
    elseif l[0] == "此人已经交给其他官员处理，请不要妨碍同僚执行公务！" then
        return nil
    elseif string.match(l[0], "见官") then
        trigger.enable("zhian_enemy_faint")
        local fc = fight()
        if fc == 0 then 
            trigger.disable("zhian_enemy_faint")
            wait_no_busy("halt")
            local get_rounds = 0
            while true do
                get_rounds = get_rounds + 1
                if get_rounds > 10 then
                    show("\n多次尝试背负目标失败，放弃任务", "red")
                    return zhian_job_p5()
                end
                for i = 1, 3 do
                    l = wait_line("get " .. config.jobs["大理治安"].target_npc .. " " .. i, 1, nil, nil, "^[> ]*你将\\S+扶了起来背在背上。$|".."^[> ]*.+对你而言太重了")
                    if not l then
                        wait(0.5)
                    elseif string.match(l[0], "背在背上") then
                        config.jobs["大理治安"].phase = phase["任务完成"]
                        return zhian_job_p4()
                    elseif string.match(l[0], "太重了") then
                        return get_fail()
                    end
                end
                wait(1)
            end
        else
            trigger.disable("zhian_enemy_faint")
            wait_no_busy("halt")
            return zhian_job_p5()
        end
    else
        return zhian_job_p5()
    end   
end

function get_fail()
    for i=1,3 do run("get all from ".. config.jobs["大理治安"].target_npc .." " .. i) end
    run("drop all;get chain")
    for i=1,3 do run("get ".. config.jobs["大理治安"].target_npc .." ".. i) end
    wait_no_busy()
    return zhian_job_p4()
end

function zhian_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_p4 ］")

    if env.current.id[1] ~= 292 then
        local rc = go(292, "flyto")
        if rc ~= 0 then return rc end
    end

    local l = wait_line("give ".. config.jobs["大理治安"].target_npc .." to duan xing", 3, nil, nil, "^[> ]*段陉对着你竖起了右手大拇指，好样的。$")
    if l == false then
        return zhian_job_p5()
    elseif l[0] == "段陉对着你竖起了右手大拇指，好样的。" then
        run("ask duan xing about 功劳;ask duan xing about 升职;unwield chain")
        config.jobs["大理治安"].active = false
        timer.add("zhian_job_cd", 120, "config.jobs['大理治安'].active = true", "zhian_job_cd", {Enable=true, OneShot=true})
        config.jobs["大理治安"].phase = phase["任务获取"]
        config.jobs["大理治安"].ask_dest = nil
        config.jobs["大理治安"].target_npc = nil
        config.jobs["大理治安"].search_times = nil 
        var.job.statistics.result = "成功"
        return 0
    end
end

function zhian_job_p5()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ zhian_job_p5 ］")
    if env.current.id[1] ~= 292 then
        local rc = go(292, "flyto")
        if rc ~= 0 then return rc end
    end
    local l = wait_line("ask duan xing about 放弃", 30, nil, nil, "^[> ]*你向段陉打听有关「放弃」的消息。$")
    if l == false then return -1 end
    config.jobs["大理治安"].active = false
    timer.add("zhian_job_cd", 120, "config.jobs['大理治安'].active = true", "zhian_job_cd", {Enable=true, OneShot=true})
    config.jobs["大理治安"].phase = phase["任务获取"]
    config.jobs["大理治安"].ask_dest = nil
    config.jobs["大理治安"].target_npc = nil
    config.jobs["大理治安"].search_times = nil
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    run("unwield chain")
    return 1
end



config.jobs["大理治安"].func = zhian_job
config.jobs["大理治安"].efunc = enable_zhian_job
config.jobs["大理治安"].dfunc = disable_zhian_job

show(string.format("%-.40s%-1s", "加载 "..(string.match(debug.getinfo(1).source, "script/(.*lua)$") or ""):gsub("\\", "/").." ..............................", " 成功"), "chartreuse")