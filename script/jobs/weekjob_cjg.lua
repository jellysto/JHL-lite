require "pinyin"

local phase = {
    ["任务获取"] = 1,
    ["任务解析"] = 2,
    ["任务执行"] = 3,
    ["任务完成"] = 4,
    ["任务失败"] = 5,
}

local find_zunzhe = {2136, 2149, 2151, 1097, 1039, 1044, 1035, 1100, 1033, 1038, 1371, 1367}

local SEED_RAW = {
    [0]={"■■■■■■","■□□□□■","■□□□□■","■□□□□■","■□□□□■","■□□□□■","■■■■■■"},
    [1]={"□□□□□■","□□□□□■","□□□□□■","□□□□□■","□□□□□■","□□□□□■","□□□□□■"},
    [2]={"■■■■■■","□□□□□■","□□□□■□","□□■□□□","□■□□□□","■□□□□□","■■■■■■"},
    [3]={"■■■■■■","□□□□□■","□□□□□■","■■■■■■","□□□□□■","□□□□□■","■■■■■■"},
    [4]={"■□□□□■","■□□□□■","■□□□□■","■■■■■■","□□□□□■","□□□□□■","□□□□□■"},
    [5]={"■■■■■■","■□□□□□","■□□□□□","■■■■■■","□□□□□■","□□□□□■","■■■■■■"},
    [6]={"■■■■■■","■□□□□□","■□□□□□","■■■■■■","■□□□□■","■□□□□■","■■■■■■"},
    [7]={"■■■■■■","□□□□□■","□□□□■□","□□□■□□","□□■□□□","□■□□□□","■□□□□□"},
    [8]={"■■■■■■","■□□□□■","■□□□□■","■■■■■■","■□□□□■","■□□□□■","■■■■■■"},
    [9]={"■■■■■■","■□□□□■","■□□□□■","■■■■■■","□□□□□■","□□□□□■","■■■■■■"},
}

local PATT = {}
for d = 0, 9 do
    PATT[d] = {}
    for r = 1, 7 do
        PATT[d][r] = SEED_RAW[d][r]:gsub("□", "  ")
    end
end

local lines, count = {}, 0

function online(line)
    local s = line:gsub("[\r\n]", "")
    if s == "" then return end
    if not s:find("■") then return end
    count = count + 1
    lines[count] = s
    if count < 7 then return end

    local blocks = {{}, {}, {}}
    for r = 1, 7 do
        local row = lines[r]
        local pos = 1
        for p = 1, 3 do
            for d = 0, 9 do
                local pat = PATT[d][r]
                local plen = #pat
                if row:sub(pos, pos + plen - 1) == pat then
                    local sep = row:sub(pos + plen, pos + plen)
                    if sep == "" or sep == " " then
                        blocks[p][r] = {pos, pos + plen - 1}
                        pos = pos + plen + 1
                        break
                    end
                end
            end
        end
    end

    config.jobs["藏经阁任务"].number = ""
    for p = 1, 3 do
        for d = 0, 9 do
            local ok = true
            for r = 1, 7 do
                local b = blocks[p][r]
                if b == nil then
                    ok = false
                    break
                end
                if lines[r]:sub(b[1], b[2]) ~= PATT[d][r] then
                    ok = false
                    break
                end
            end
            if ok then config.jobs["藏经阁任务"].number = config.jobs["藏经阁任务"].number .. d; break end
        end
    end
    trigger.disable("zunzhe_pattern")
    lines, count = {}, 0
    return send_cmd("set number ok")
end

if automation.timer["cjg_cd"] ~= nil then
    config.jobs["藏经阁任务"].active = false
    local seconds = math.max(0.001, automation.timer["cjg_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["cjg_cd"], seconds)
    automation.timer["cjg_cd"] = nil
else
    config.jobs["藏经阁任务"].active = true
end

function enable_cjg_job()
    trigger.delete_group("cjg_job")
    trigger.add("zunzhe_pattern", "online(get_matches(0))", "cjg_job", {Enable=false}, 90, "^[■ ]+$")
    trigger.add("cjg_fight_over", "cjg_enemy_esc()", "cjg_job", {Enable=false}, 90, "^你心想武籍要紧，至于\\S+性命，日后去西夏取之即可，遂一个纵跃，将武籍抓在手里，回头再看，(\\S+)已经消失不见。$")
end

function disable_cjg_job()
    trigger.delete_group("cjg_job")
end

function cjg_enemy_esc()
    if get_matches(1) == config.jobs["藏经阁任务"].npc_name then
        if var.fight ~= nil then var.fight.stop = 0 end
        jia_min()
        trigger.disable("cjg_fight_over")
    end
end

--===========================================================================
function cjg_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job ］")
    automation.idle = false
    var.job = var.job or { name = "藏经阁任务" }
    var.job.statistics = var.job.statistics or { name = "藏经阁任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if profile.family == "桃花岛" then
        show("桃花岛无法完成藏经阁任务，保存后关闭任务", "red")
        if go(1015, "flyto") == 0 then
            wait_line("cun", 30, nil, nil, "^牛摩尼说道：你在我这里一共保存了\\d+张笔记。$|^你要存什么？$")
        end
        if go(290, "flyto") == 0 then
            run("cun yao;cun yao;cun yao;cun yao;cun dan;cun dan")
        end
        config.jobs["藏经阁任务"].active = false
        if automation.timer["cjg_cd"] then
            timer.delete("cjg_cd")
        end
        config.jobs["藏经阁任务"].phase = phase["任务获取"]
        config.jobs["藏经阁任务"].npc_name = ""
        config.jobs["藏经阁任务"].npc_id = ""
        config.jobs["藏经阁任务"].number = ""
        var.job.statistics.result = "失败"
        return cjg_job_return(1)
    end

    if config.jobs["藏经阁任务"].phase == nil then
        config.jobs["藏经阁任务"].phase = phase["任务获取"]
    end

    if config.jobs["藏经阁任务"].phase == phase["任务获取"] then
        local rc = cjg_job_p1()
        if rc ~= nil then return cjg_job_return(rc) end
    end
    if config.jobs["藏经阁任务"].phase == phase["任务解析"] then
        local rc = cjg_job_p2()
        if rc ~= nil then return cjg_job_return(rc) end
    end
    if config.jobs["藏经阁任务"].phase == phase["任务执行"] then
        local rc = cjg_job_p3()
        if rc ~= nil then return cjg_job_return(rc) end
    end
    if config.jobs["藏经阁任务"].phase == phase["任务完成"] then
        return cjg_job_return(cjg_job_p4())
    end
    if config.jobs["藏经阁任务"].phase == phase["任务失败"] then
        return cjg_job_return(cjg_job_p5())
    end
end

function cjg_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("cjg_job")
    statistics_append("藏经阁任务")
    var.job = nil
    return rc
end

function cjg_job_p1()
    automation.idle = false
    local function reset_zunzhe()
        trigger.disable("zunzhe_pattern")
        lines, count = {}, 0
    end
    reset_zunzhe()
    for i = 1, #find_zunzhe do
        local room_id = find_zunzhe[i]
        lines, count = {}, 0
        trigger.enable("zunzhe_pattern")
        local rc = go(room_id)
        if rc ~= 0 then
            show("前往失败，跳过", "orange")
        else
            local objs = env.current.objs or {}
            local has_zunzhe, has_down_zunzhe = false, false
            for _, obj in ipairs(objs) do
                local is_zunzhe = string.find(obj, "尊者", 1, true) or string.find(string.lower(obj), "zunzhe", 1, true)
                if is_zunzhe then
                    local is_dead = string.find(obj, "尸体", 1, true)
                    local is_coma = string.find(obj, "昏迷不醒", 1, true)
                    if is_dead or is_coma then
                        has_down_zunzhe = true
                    else
                        has_zunzhe = true
                        break
                    end
                end
            end
            if #objs > 0 and not has_zunzhe then
                if has_down_zunzhe then
                    show("尊者昏迷或死亡，跳过", "gray")
                else
                    show("无尊者，跳过", "gray")
                end
            else
                local l = wait_line("ask shaolin zunzhe about help", 1, nil, nil,
                    "^你向\\S+尊者打听有关「help」的消息。$|"..
                    "^这里没有 shaolin zunzhe 这个人。$|^这里没有这个人。$|"..
                    "^(\\S+)忙着呢，你等会儿在问话吧。$")
                if l and string.match(l[0], "打听有关") then
                    local l = wait_line(nil, 30, nil, nil, '^设定环境变量：number = "ok"$')
                    if l == false then
                        reset_zunzhe()
                        config.jobs["藏经阁任务"].phase = phase["任务获取"]
                        return 1
                    elseif l[0] == '设定环境变量：number = "ok"' then
                        if config.jobs["藏经阁任务"].number == nil or config.jobs["藏经阁任务"].number == "" then
                            reset_zunzhe()
                            config.jobs["藏经阁任务"].phase = phase["任务获取"]
                            return 1
                        end
                        config.jobs["藏经阁任务"].phase = phase["任务解析"]
                        return
                    end
                end
            end
        end
    end
    reset_zunzhe()
    config.jobs["藏经阁任务"].phase = phase["任务获取"]
    return 1
end

function cjg_job_p2(busy_retry)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job_p2 ］")

    local rc = go(1642, "flyto")
    if rc ~= 0 then return rc end

    config.jobs["藏经阁任务"].npc_name, config.jobs["藏经阁任务"].npc_id = nil, nil

    local l = wait_line("ask daoyi chanshi about zunzhe", 30, nil, nil, "^你向道一禅师打听有关「zunzhe」的消息。$|"..
                                                                        "^这里没有 daoyi chanshi 这个人。$|"..
                                                                        "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if (busy_retry or 0) >= 10 then
            show("\n道一禅师持续忙碌，放弃本次任务", "yellow")
            config.jobs["藏经阁任务"].phase = phase["任务获取"]
            return 1
        end
        if l[1] == "你" then run("halt") end
        wait(2)
        return cjg_job_p2((busy_retry or 0) + 1)
    elseif l[0] == "这里没有 daoyi chanshi 这个人。" then
        config.jobs["藏经阁任务"].phase = phase["任务获取"]
        return 1
    elseif l[0] == "你向道一禅师打听有关「zunzhe」的消息。" then
        l = wait_line(nil, 10, nil, nil,
            "^你思考了一下，缓缓说出了当时看到的一切，并决定把看到的图形画\\(hua\\)出来$|"..
            "^道一禅师说道：你没有去诛杀一品堂的杀手么？$|" ..
            "^道一禅师缓缓摇了摇头。$|" ..
            "^道一禅师说道：(\\S+)本周已经为本寺奔波多次了，不敢再劳烦阁下，还是下周再来吧。$")
        if l == false then
            return -1
        elseif string.match(l[0], "道一禅师缓缓摇了摇头") or string.match(l[0], "你没有去诛杀一品堂的杀手么") then
            send_cmd("give wuji to daoyi chanshi;give wuji to daoyi chanshi;give wuji to daoyi chanshi")
            return cjg_job_p5()
        elseif string.match(l[0], "下周再来吧") then
            send_cmd("ask daoyi chanshi about 放弃")
            config.jobs["藏经阁任务"].do_num = nil
            config.jobs["藏经阁任务"].active = false
            timer.add("cjg_cd", 86399, "config.jobs['藏经阁任务'].active = true", "cjg_cd", {Enable=true, OneShot=true})
            config.jobs["藏经阁任务"].phase = phase["任务获取"]
            return 1
        elseif string.match(l[0], "把看到的图形") then
            l = wait_line("hua " .. config.jobs["藏经阁任务"].number, 30, nil, nil, "^道一禅师看见你画的图形，黯然不语。$")
            if l == false then return cjg_job_p5() end
            wait(5.1)
            l = wait_line("ask daoyi chanshi about 图形含义", 30, nil, nil, "^你向道一禅师打听有关「图形含义」的消息。$")
            if l == false then return cjg_job_p5()
            elseif l[0] == "你向道一禅师打听有关「图形含义」的消息。" then
                l = wait_line(nil, 30, nil, nil, "^道一禅师说道：这人就是(\\S+)。相信闯寺夺书的便是此人。只是天下之大，该如何寻找呢？$")
                if l == false then return cjg_job_p5() end
                config.jobs["藏经阁任务"].npc_name, config.jobs["藏经阁任务"].npc_id = l[1], get_pinyin_combinations(l[1])
                local rc = draw(100000)
                if rc ~= 0 and rc ~= 1 then return rc end
                wait_no_busy()
                if env.current.id[1] ~= 1003 then
                    rc = go(1003, "flyto")
                    if rc ~= 0 then return rc end
                end
                local l=wait_line("give 10 gold to xiang shi",5,nil,nil,
                              "^相士说道：\\S+还是要找\\(search\\)些什麽？$|"..
                              "^相士苦著脸道：\\S+自己就是奇门遁甲的好手，就别来踢我场子，让贫道混口饭吃吧？$|"..
                              "^你没有那么多的黄金。$|"..
                              "^你身上没有这样东西。$|"..
                              "^这里没有这个人。$")
                if not l then
                    show("\n等待相士回复超时", "red")
                    return 1
                elseif string.match(l[0], "还是要找") then
                    local pinyin_variants = get_pinyin_combinations(config.jobs["藏经阁任务"].npc_name)
                    local found = false
                    for _, pinyin in ipairs(pinyin_variants) do
                        show(string.format("\n尝试拼音: %s", pinyin), "yellow")
                        local ll = wait_line("search "..pinyin, 5, nil, nil,
                            "^相士在你的耳边悄声说道：(\\S+)\\((.+)\\)现在在(\\S+)。$|"..
                            "^这个人不存在。$|"..
                            "^你还是用占卜\\(zhanbu\\)命令吧。>")
                        if ll and string.match(ll[0], "相士在你的耳边悄声说道") then
                            config.jobs["藏经阁任务"].npc_name = ll[1]
                            config.jobs["藏经阁任务"].npc_id = string.lower(ll[2])
                            found = true
                            show("\nNPC: " .. ll[1] .. "  位置: " .. ll[3], "green")
                            config.jobs["藏经阁任务"].phase = phase["任务执行"]
                            wait(2)
                            wait_no_busy("halt")
                            return cjg_job_p3(ll[3])
                        elseif ll and (string.match(ll[0], "这个人不存在") or string.match(ll[0], "你还是用占卜")) then
                            show("\n拼音 `"..pinyin.."` 无效，尝试下一个...", "yellow")
                        else
                            show("\nsearch 命令返回异常，终止", "red")
                            return cjg_job_p5()
                        end
                    end
                    if not found then
                        show("\n所有拼音组合均未找到，找人失败", "yellow")
                        return cjg_job_p5()
                    end
                elseif string.match(l[0], "自己就是奇门遁甲的好手") then
                    config.jobs["藏经阁任务"].active = false
                    if automation.timer["cjg_cd"] then
                        timer.delete("cjg_cd")
                    end
                    show("相士表示无法占卜，任务关闭", "red")
                    config.jobs["藏经阁任务"].phase = phase["任务获取"]
                    config.jobs["藏经阁任务"].npc_name = ""
                    config.jobs["藏经阁任务"].npc_id = ""
                    config.jobs["藏经阁任务"].number = ""
                    return 1
                -- 新增分支：相士不在 → 失败 + 300秒 CD
                elseif string.match(l[0], "这里没有这个人") then
                    show("相士不在，任务失败，添加300秒CD", "red")
                    return cjg_job_p5(true)
                else
                    return cjg_job_p5()
                end
            end
        end
    end
end

function cjg_job_p3(dest)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job_p3 ］")

    local dest = parse(dest)
    dest = get_room_id_by_tag("nojob", dest, "exclude")
    if #dest == 0 then
        show("\n排除 nojob 后无结果", "red")
        return cjg_job_p5()
    end
    while #dest > 0 do
        local id = set.pop(dest)
        local rc = go(id)
        if rc == 0 then
            local l = wait_line("look", 1, nil, nil, "^[> ]*西夏一品堂杀手 (\\S+)\\((.+)\\)$")
            if l == false then
                show("\n前往下个地点","red")
            else
                if config.jobs["藏经阁任务"].npc_name == l[1] and config.jobs["藏经阁任务"].npc_id == string.lower(l[2]) then
                    trigger.enable("cjg_fight_over")
                    send_cmd("kill " .. string.lower(l[2]))
                    local fc = fight()
                    if fc == 0 then
                        trigger.disable("cjg_fight_over")
                        run_hp()
                        wait_no_busy("halt")
                        config.jobs["藏经阁任务"].phase = phase["任务完成"]
                        return
                    end
                end
            end
        end
    end
    wait(1)
    return cjg_job_p5()
end

function cjg_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job_p4 ］")
    config.jobs["藏经阁任务"].do_num = (config.jobs["藏经阁任务"].do_num or 0) + 1
    var.job.statistics.result = "成功"
    if config.jobs["藏经阁任务"].do_num < 3 then
        local rc = go(1642, "flyto")
        if rc ~= 0 then return rc end

        local l = wait_line("give wuji to daoyi chanshi", 10, nil, nil, "^少林武学得保不失，未落入外族歹人手中，全仗\\S+出手相助！$|^你身上没有这样东西。$")
        if l == false then return -1 end
    else
        config.jobs["藏经阁任务"].do_num = nil
        local rc = go(1642, "flyto")
        if rc ~= 0 then
            return rc
        else
            local l = wait_line("give wuji to daoyi chanshi", 10, nil, nil, "^少林武学得保不失，未落入外族歹人手中，全仗\\S+出手相助！$|^你身上没有这样东西。$")
            if l == false then return -1 end
        end

        local rc = go(1015, "flyto")
        if rc ~= 0 then return rc end
        local l = wait_line("cun", 30, nil, nil, "^牛摩尼说道：你在我这里一共保存了\\d+张笔记。$|^你要存什么？$")
        if l == false then return -1 end

        local rc = go(290, "flyto")
        if rc ~= 0 then
            return rc
        else
            run("cun yao;cun yao;cun yao;cun yao;cun dan;cun dan")
        end
        config.jobs["藏经阁任务"].do_num = nil
        config.jobs["藏经阁任务"].active = false
        timer.add("cjg_cd", 86399, "config.jobs['藏经阁任务'].active = true", "cjg_cd", {Enable=true, OneShot=true})
    end

    run("unset number")
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end

    config.jobs["藏经阁任务"].phase = phase["任务获取"]
    config.jobs["藏经阁任务"].npc_name = ""
    config.jobs["藏经阁任务"].npc_id = ""
    config.jobs["藏经阁任务"].number = ""
    return 0
end

-- ===== 修改后的 cjg_job_p5（返回1，不修改var.job和触发器） =====
function cjg_job_p5(add_cd)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ cjg_job_p5 ］")
    run("unset number")
    -- 重置任务状态（统计和清理由上层 cjg_job_return 处理）
    config.jobs["藏经阁任务"].phase = phase["任务获取"]
    config.jobs["藏经阁任务"].npc_name = ""
    config.jobs["藏经阁任务"].npc_id = ""
    config.jobs["藏经阁任务"].number = ""

    -- 尝试前往道一禅师处放弃任务（不强制成功）
    local rc = go(1642, "flyto")
    if rc == 0 then
        wait_line("ask daoyi chanshi about 放弃", 5, nil, nil, "^你向道一禅师打听有关「放弃」的消息。$")
        -- 无论结果如何，继续执行
    end

    -- 如果需要冷却（仅相士不在时触发），添加300秒CD
    if add_cd then
        timer.delete("cjg_cd")
        config.jobs["藏经阁任务"].active = false
        timer.add("cjg_cd", 300, "config.jobs['藏经阁任务'].active = true", "cjg_cd", {Enable=true, OneShot=true})
    end

    return 1  -- 返回非nil，触发 cjg_job_return 进行统计和清理
end

config.jobs["藏经阁任务"].func = cjg_job
config.jobs["藏经阁任务"].efunc = enable_cjg_job
config.jobs["藏经阁任务"].dfunc = disable_cjg_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")