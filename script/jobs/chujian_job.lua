local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["锄奸任务"] = config.jobs["锄奸任务"] or {}

local CHUJIAN_ROOMS = {
    813, 814, 815, 816, 817, 818, 819, 820, 821, 822,
    823, 824, 825, 826, 827, 828, 829, 830, 831, 832,
    833, 834, 835, 836, 837, 838, 839, 840, 841, 842,
    928, 929, 930, 931, 932, 933, 936, 1402
}

local CHINESE_NUMS = {
    ["二"] = 2, ["两"] = 2, ["三"] = 3, ["四"] = 4, ["五"] = 5,
}

local function trim(s)
    if not s then return s end
    return (string.gsub(s, "^%s*(.-)%s*$", "%1"))
end

local function parse_obj(clean)
    clean = trim(clean)
    local count = 1
    local num_char, rest = string.match(clean, "^(.-)位(.+)$")
    if num_char and CHINESE_NUMS[num_char] then
        count = CHINESE_NUMS[num_char]
        clean = rest
    end
    local o_name = string.match(clean, "^%s*(.-)%s*%(")
    local o_id = string.match(clean, "%(([^%)]+)%)")
    if o_name then o_name = trim(o_name) end
    if o_id then o_id = trim(o_id) end
    return o_name, o_id, count
end

if automation.timer["chujian_cd"] ~= nil then
    config.jobs["锄奸任务"].active = false
    local seconds = math.max(0.001,
        automation.timer["chujian_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["chujian_cd"], seconds)
    automation.timer["chujian_cd"] = nil
else
    config.jobs["锄奸任务"].active = true
end

if config.jobs["锄奸任务"].phase and config.jobs["锄奸任务"].phase >= 2 then
    config.jobs["锄奸任务"].phase = 1
    config.jobs["锄奸任务"].current_index = 1
    config.jobs["锄奸任务"].search_count = 0
    config.jobs["锄奸任务"].task_start_time = nil
end

function enable_chujian_job()
    trigger.delete_group("chujian_detect")
end

function disable_chujian_job()
    trigger.delete_group("chujian_detect")
end

function chujian_win()
    if var.chujian_win then return end
    var.chujian_win = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
end

local function chujian_setup_detect()
    trigger.delete_group("chujian_detect")
    var.chujian_fight_name = nil
    var.chujian_dead_name = nil
    var.chujian_win = false
    trigger.add("chujian_detect_fight",
        [[var.chujian_fight_name = get_matches(1)]],
        "chujian_detect", {Enable=true}, 99,
        "^看起来(.+)想杀死你！$")
    trigger.add("chujian_detect_dead",
        [[if var.chujian_fight_name and get_matches(1) == var.chujian_fight_name then var.chujian_dead_name = get_matches(1); chujian_win() end]],
        "chujian_detect", {Enable=true}, 99,
        "^(.+)倒在地上，发出悲鸣：吾命休矣。$")
end

local function chujian_cleanup_detect()
    trigger.delete_group("chujian_detect")
end

local CHUJIAN_NPC_ABSENT = { absent = true }
local CHUJIAN_ASK_RETRY = 5

local function chujian_ask(keyword, cmd, patterns)
    local replies = "^这里没有 .+ 这个人。$|"..
        "^但是很显然的，宁中则现在的状况没有办法给你任何答覆。$|"..
        "^你忙着呢，你等会儿在问话吧。$|"..
        "^对方正忙着呢，你等会儿在问话吧。$|"..
        patterns
    for _ = 1, CHUJIAN_ASK_RETRY do
        local l = wait_line(cmd, 10, nil, nil, replies)
        if l == false then
            return nil
        end
        if string.match(l[0], "忙着") then
            if string.match(l[0], "^你忙着呢") then run("halt") end
            wait(2)
        elseif string.match(l[0], "这里没有") or string.match(l[0], "现在的状况没有办法给你任何答覆") then
            return CHUJIAN_NPC_ABSENT
        else
            return l
        end
    end
    return nil
end

function chujian_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job ］")
    automation.idle = false
    var.job = var.job or { name = "锄奸任务" }
    var.job.statistics = var.job.statistics or { name = "锄奸任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    config.jobs["锄奸任务"].cd_time = nil
    config.jobs["锄奸任务"].skip_statistics = nil

    if config.jobs["锄奸任务"].phase == nil then
        config.jobs["锄奸任务"].phase = phase["任务获取"]
    end

    if config.jobs["锄奸任务"].phase == phase["任务获取"] then
        local rc = chujian_job_p1()
        if rc ~= nil then return chujian_job_return(rc) end
    end
    if config.jobs["锄奸任务"].phase == phase["任务执行"] then
        local rc = chujian_job_p2()
        if rc ~= nil then return chujian_job_return(rc) end
    end
    if config.jobs["锄奸任务"].phase == phase["任务完成"] then
        return chujian_job_return(chujian_job_p3())
    end
    if config.jobs["锄奸任务"].phase == phase["任务失败"] then
        return chujian_job_return(chujian_job_p4())
    end
end

function chujian_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.delete_group("chujian_fight")
    trigger.delete_group("chujian_detect")
    config.jobs["锄奸任务"].current_index = 1
    config.jobs["锄奸任务"].search_count = 0
    config.jobs["锄奸任务"].task_start_time = nil

    if not config.jobs["锄奸任务"].skip_statistics then
        statistics_append("锄奸任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["锄奸任务"] == nil
            and last ~= nil
            and last.name == "锄奸任务"
            and last.result == "成功" then
            if last.exp < 10 then
                config.jobs["锄奸任务"].cd_time = 1800
            end
        end
    end
    config.jobs["锄奸任务"].skip_statistics = nil

    local cd_time = config.jobs["锄奸任务"].cd_time
    if cd_time and cd_time > 0 then
        config.jobs["锄奸任务"].active = false
        timer.delete("chujian_cd")
        timer.add("chujian_cd", cd_time,
            "config.jobs['锄奸任务'].active = true", "chujian_job",
            {Enable=true, OneShot=true})
    end
    config.jobs["锄奸任务"].cd_time = nil

    var.job = nil
    return rc
end

function chujian_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job_p1 ］")

    local rc = chujian_go_ning()
    if rc ~= 0 then return rc end

    local patterns =
        "^宁中则说道：你已经找到了潜入我华山的奸细么。$|"..
        "^宁中则说道：阁下非我华山弟子，不敢有劳大驾。$|"..
        "^宁中则说道：你辛苦了，为我华山派又立下一功，先下去休息吧。$|"..
        "^宁中则说道：暂时没有外敌入侵的消息，你暂且做其它事情去。$|"..
        "^宁中则说道：你速去山下村落巡查，若有匪类，即刻斩之，不堕我华山威名。$|"..
        "^宁中则说道：你速去华山巡查，将此等小人找出，格杀勿论。$"

    local msg = chujian_ask("锄奸", "ask ning zhongze about 锄奸", patterns)
    if msg == CHUJIAN_NPC_ABSENT then
        show("\n宁中则不在，转入放弃流程", "yellow")
        return chujian_job_p4()
    elseif msg == nil then
        show("\n未收到宁中则回应，任务终止", "yellow")
        return chujian_job_p4()
    end

    local text = msg[0]
    if string.match(text, "阁下非我华山弟子") then
        show("\n非华山派弟子，无法接锄奸任务，任务已禁用", "red")
        config.jobs["锄奸任务"].active = false
        return 1
    elseif string.match(text, "你已经找到了潜入我华山的奸细么") then
        show("\n已有未完成的锄奸任务，继续寻找奸细", "cyan")
        config.jobs["锄奸任务"].current_index = 1
        config.jobs["锄奸任务"].search_count = 0
        config.jobs["锄奸任务"].phase = phase["任务执行"]
        return
    elseif string.match(text, "你速去山下村落巡查") then
        show("\n目标区域：华山村", "cyan")
        config.jobs["锄奸任务"].current_index = 1
        config.jobs["锄奸任务"].search_count = 0
        config.jobs["锄奸任务"].task_start_time = time.epoch()
        config.jobs["锄奸任务"].phase = phase["任务执行"]
        return
    elseif string.match(text, "你速去华山巡查") then
        show("\n不支持华山任务，放弃", "yellow")
        return chujian_job_p4()
    elseif string.match(text, "你辛苦了") then
        wait(2)
        return chujian_job_p1()
    elseif string.match(text, "暂时没有外敌入侵的消息") then
        show("\n宁中则让你稍后再来，30秒后重试", "yellow")
        config.jobs["锄奸任务"].skip_statistics = true
        config.jobs["锄奸任务"].cd_time = 30
        config.jobs["锄奸任务"].phase = phase["任务获取"]
        return 1
    else
        show("\n任务无法继续，进入放弃流程", "yellow")
        return chujian_job_p4()
    end
end

function chujian_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job_p2 ］")

    local area_rooms = CHUJIAN_ROOMS
    if not area_rooms or #area_rooms == 0 then
        show("\n房间列表为空，放弃任务", "red")
        return chujian_job_p4()
    end

    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")

    local npc_names = {"女孩", "男孩", "小流氓", "地痞", "小孩", "穷汉", "马夫"}

    local i = config.jobs["锄奸任务"].current_index or 1
    while i <= #area_rooms do
        local room = area_rooms[i]
        config.jobs["锄奸任务"].current_index = i + 1

        local rc = go(room)
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            run("look")
            wait(0.3)

            local objs = env.current.objs or {}
            local k
            for k = 1, #objs do
                local o_name, o_id, count = parse_obj(objs[k])
                if o_name and o_id then
                    local lc_id = string.lower(o_id)
                    local ni
                    for ni = 1, #npc_names do
                        local name = npc_names[ni]
                        if o_name == name then
                            if count > 1 then
                                show("\n发现潜在目标组："..o_name.." ("..lc_id..") x"..count, "green")
                            else
                                show("\n发现潜在目标："..o_name.." ("..lc_id..")", "green")
                            end
                            local result = chujian_ask_npc(o_name, lc_id, count)
                            if result == "success" then
                                return
                            elseif result == "fail" then
                                return chujian_job_p4()
                            elseif result == "timeout" then
                                show("\n击杀流程超时，跳过该目标继续巡查", "yellow")
                            end
                            break
                        end
                    end
                end
            end
        end
        i = i + 1
    end

    config.jobs["锄奸任务"].search_count =
        (config.jobs["锄奸任务"].search_count or 0) + 1
    if config.jobs["锄奸任务"].search_count >= 2 then
        show("\n巡查两次未找到奸细，放弃任务", "yellow")
        return chujian_job_p4()
    end
    show("\n未找到奸细，重新巡查（第 "..
        config.jobs["锄奸任务"].search_count.." 次）", "yellow")
    config.jobs["锄奸任务"].current_index = 1
    wait(2)
    return chujian_job_p2()
end

function chujian_ask_npc(npc_name, npc_id, count)
    count = count or 1
    chujian_setup_detect()

    local i
    for i = 1, count do
        local ask_id
        if count > 1 then
            ask_id = npc_id .. " " .. i
        else
            ask_id = npc_id
        end

        local done = false
        local action = "ask "..ask_id.." about 目的"
        while not done do
            if var.chujian_win or var.chujian_dead_name then
                chujian_cleanup_detect()
                return chujian_fight(npc_name, ask_id)
            end
            if action ~= nil then
                var.chujian_fight_name = nil
                var.chujian_dead_name = nil
            end

            local l = wait_line(action, 3, nil, nil,
                "^这里没有 .+ 这个人。$|"..
                "^(\\S+)忙着呢，你等会儿在问话吧。$|"..
                "^但是很显然的，"..npc_name.."现在的状况没有办法给你任何答覆。$|"..
                "^.+向"..npc_name.."打听有关「目的」的消息。$|"..
                "^"..npc_name.."说道：.*$|"..
                "^"..npc_name.."耸了耸肩，很抱歉地说：.*$|"..
                "^"..npc_name.."睁大眼睛望着你，.*$|"..
                "^"..npc_name.."想了一会儿，.*$|"..
                "^"..npc_name.."摇摇头，.*$")
            if l == false then
                done = true
            elseif string.match(l[0], "^你向"..npc_name.."打听有关「目的」的消息。$") then
                action = nil
            elseif string.match(l[0], "^.+向"..npc_name.."打听有关「目的」的消息。$") then
                show("\n"..npc_name.." "..i.." 正被其他玩家盘问，跳过该目标", "yellow")
                chujian_cleanup_detect()
                return "continue"
            elseif string.match(l[0], "这里没有") then
                show("\n"..npc_name.." "..i.." 已消失", "yellow")
                done = true
            elseif string.match(l[0], "现在的状况没有办法给你任何答覆") then
                show("\n"..npc_name.." "..i.." 现在无法答覆，跳过", "yellow")
                done = true
            elseif string.match(l[0], "忙着") then
                if l[1] == "你" then run("halt") end
                action = "ask "..ask_id.." about 目的"
                wait(2)
            elseif string.match(l[0], "居然被你发现了，老子跟你拼了") then
                if not var.chujian_fight_name and not var.chujian_dead_name then
                    wait(0.3)
                end
                if var.chujian_fight_name or var.chujian_dead_name then
                    show("\n发现奸细："..npc_name.." "..i.." ("..ask_id..")，目标变身中...", "green")
                    return chujian_fight(npc_name, ask_id)
                end
                show("\n"..npc_name.." "..i.." 变身并非由自己触发，跳过该目标", "yellow")
                chujian_cleanup_detect()
                return "continue"
            elseif string.match(l[0], "华山是个好地方") then
                show("\n"..npc_name.." "..i.." 非目标（固定 NPC 回复），继续巡查", "yellow")
                done = true
            else
                show("\n"..npc_name.." "..i.." 非目标，继续巡查", "yellow")
                done = true
            end
        end
    end
    chujian_cleanup_detect()
    return "continue"
end

function chujian_get_enemy_id(enemy_name)
    local enemy_id
    local l = wait_line("look", 3, nil, nil,
        "^[> ]*.*?" .. enemy_name .. "\\(([A-Za-z][^)]*)\\)")
    if l and l[1] then
        enemy_id = string.lower(trim(l[1]))
        show("\n匹配到变身后NPC：" .. enemy_name .. " (" .. enemy_id .. ")", "green")
    end
    return enemy_id
end

function chujian_fight(npc_name, npc_id)
    if var.chujian_win or var.chujian_dead_name then
        local dead = var.chujian_dead_name or var.chujian_fight_name or npc_name
        show("\n目标已死亡（"..tostring(dead).."），直接判定成功", "green")
        chujian_cleanup_detect()
        config.jobs["锄奸任务"].phase = phase["任务完成"]
        return "success"
    end

    local cn_name = var.chujian_fight_name or var.chujian_dead_name
    if not cn_name then
        local fight_msg = wait_line(nil, 3, nil, nil, "^看起来(.+)想杀死你！$")
        if fight_msg and fight_msg[1] then
            cn_name = trim(fight_msg[1])
        end
    end
    if cn_name then
        cn_name = trim(cn_name)
        var.chujian_fight_name = cn_name
        show("\n获取变身后中文名："..cn_name, "cyan")
    else
        cn_name = npc_name
        var.chujian_fight_name = npc_name
        show("\n未捕获战斗提示，使用原名称："..cn_name, "yellow")
    end

    if var.chujian_win or var.chujian_dead_name then
        show("\n等待期间目标已死亡，判定成功", "green")
        chujian_cleanup_detect()
        config.jobs["锄奸任务"].phase = phase["任务完成"]
        return "success"
    end

    local new_id = chujian_get_enemy_id(cn_name)
    if not new_id then
        new_id = chujian_get_enemy_id(cn_name)
    end

    if not new_id then
        if var.chujian_win or var.chujian_dead_name then
            show("\nlook 期间目标已死亡，判定成功", "green")
            chujian_cleanup_detect()
            config.jobs["锄奸任务"].phase = phase["任务完成"]
            return "success"
        end
        show("\n未找到匹配的变身后NPC（"..cn_name.."），不执行 kill，继续等待战斗", "yellow")
    end

    if prepare_skills() < 0 then
        chujian_cleanup_detect()
        return "timeout"
    end
    if wield(config.fight["锄奸任务"].weapon or config.fight["通用"].weapon) < 0 then
        chujian_cleanup_detect()
        return "timeout"
    end

    trigger.delete_group("chujian_fight")
    trigger.add("chujian_win",
        "if var.chujian_fight_name and get_matches(1) == var.chujian_fight_name then chujian_win() end",
        "chujian_fight", {Enable=true}, 99,
        "^(" .. cn_name .. ")倒在地上，发出悲鸣：吾命休矣。$")

    if var.chujian_win or var.chujian_dead_name then
        trigger.delete_group("chujian_fight")
        chujian_cleanup_detect()
        show("\nkill 前检测到目标已死亡，判定成功", "green")
        config.jobs["锄奸任务"].phase = phase["任务完成"]
        return "success"
    end

    if new_id then
        run("kill "..new_id)
    end

    if var.job and cn_name and cn_name ~= "" then
        var.job.enemy_name = ".*?"..cn_name
    end
    local fc = fight()
    if fc == 0 then
        wait(1)
        wait_no_busy("halt")
        recover(config.job_nl)
    end

    trigger.disable_group("chujian_fight")
    chujian_cleanup_detect()

    if var.chujian_win or fc == 0 then
        show("\n击杀成功！", "green")
        config.jobs["锄奸任务"].phase = phase["任务完成"]
        return "success"
    else
        show("\n击杀失败，进入放弃流程", "red")
        return "fail"
    end
end

function chujian_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job_p3 ］")

    local rc = chujian_go_ning()
    if rc ~= 0 then return rc end

    local patterns =
        "^宁中则说道：你辛苦了，为我华山派又立下一功，先下去休息吧。$|"..
        "^宁中则说道：你已经找到了潜入我华山的奸细么。$|"..
        "^宁中则说道：暂时没有外敌入侵的消息，你暂且做其它事情去。$"

    local msg = chujian_ask("锄奸", "ask ning zhongze about 锄奸", patterns)
    if msg == CHUJIAN_NPC_ABSENT then
        show("\n宁中则不在，转入放弃流程", "yellow")
        return chujian_job_p4()
    elseif msg == nil then
        show("\n未收到宁中则回应，任务终止", "yellow")
        return chujian_job_p4()
    end

    if string.match(msg[0], "你辛苦了") then
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["锄奸任务"].phase = phase["任务获取"]
        config.jobs["锄奸任务"].current_index = 1
        config.jobs["锄奸任务"].search_count = 0
        var.job.statistics.result = "成功"

        local start_time = config.jobs["锄奸任务"].task_start_time or time.epoch()
        local elapsed = math.floor((time.epoch() - start_time) / 1000)
        local remaining = 45 - elapsed
        if remaining > 0 then
            config.jobs["锄奸任务"].cd_time = remaining
            show(string.format("\n任务耗时 %d 秒，剩余冷却 %d 秒", elapsed, remaining), "cyan")
        else
            config.jobs["锄奸任务"].cd_time = nil
            show(string.format("\n任务耗时 %d 秒，已超过45秒，无需额外冷却", elapsed), "cyan")
        end
        chujian_cleanup_detect()
        return 0
    else
        show("\n交付失败，进入放弃流程", "yellow")
        return chujian_job_p4()
    end
end

function chujian_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_job_p4 ］")

    local rc = chujian_go_ning()
    if rc ~= 0 then return rc end

    local patterns =
        "^宁中则说道：天要亡我华山么，也罢，你先去休息吧。$|"..
        "^宁中则说道：你尚无任务在身，何出此言。$"

    local msg = chujian_ask("放弃", "ask ning zhongze about 放弃", patterns)
    if msg == CHUJIAN_NPC_ABSENT then
        show("\n宁中则不在，清理状态并冷却 90 秒", "yellow")
        config.jobs["锄奸任务"].phase = phase["任务获取"]
        config.jobs["锄奸任务"].current_index = 1
        config.jobs["锄奸任务"].search_count = 0
        config.jobs["锄奸任务"].cd_time = 90
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        chujian_cleanup_detect()
        return 1
    elseif msg == nil then
        return -1
    end

    config.jobs["锄奸任务"].phase = phase["任务获取"]
    config.jobs["锄奸任务"].current_index = 1
    config.jobs["锄奸任务"].search_count = 0
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    config.jobs["锄奸任务"].cd_time = 90
    chujian_cleanup_detect()
    return 1
end

function chujian_go_ning()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ chujian_go_ning ］")
    local ning_room = 883
    if env.current.id[1] ~= ning_room then
        return go(ning_room)
    else
        return 0
    end
end

config.jobs["锄奸任务"].func = chujian_job
config.jobs["锄奸任务"].efunc = enable_chujian_job
config.jobs["锄奸任务"].dfunc = disable_chujian_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")