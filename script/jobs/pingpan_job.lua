config.jobs["平叛任务"].exclude = config.jobs["平叛任务"].exclude or {}

function enable_pingpan_job()
    trigger.delete_group("pingpan_job")
end

function disable_pingpan_job()
    trigger.delete_group("pingpan_job")
end

local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4
}

if automation.timer["pingpan_job_cd"] ~= nil then
    config.jobs["平叛任务"].active = false
    local seconds = math.max(0.001, automation.timer["pingpan_job_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["pingpan_job_cd"], seconds)
    automation.timer["pingpan_job_cd"] = nil
else
    config.jobs["平叛任务"].active = true
end

function pingpan_job_clear_state()
    config.jobs["平叛任务"].phase = phase["任务获取"]
    config.jobs["平叛任务"].enemy = nil
    config.jobs["平叛任务"].dest = nil
    config.jobs["平叛任务"].exclude = {}
end

-- 重载时复位执行期持久化状态，避免停在旧相位直接走交付/放弃
if (config.jobs["平叛任务"].phase or 0) >= phase["任务执行"] then
    pingpan_job_clear_state()
    config.jobs["平叛任务"].skip_statistics = nil
end

function pingpan_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job ］")
    automation.idle = false
    if var.job ~= nil and var.job.name ~= "平叛任务" then
        show("平叛任务状态冲突：var.job = "..tostring(var.job.name), "red")
        config.jobs["平叛任务"].active = false
        if timer.is_exist("pingpan_job_wait") == false then
            timer.add("pingpan_job_wait", 180, "config.jobs['平叛任务'].active = true", "pingpan_job", {Enable=true})
        end
        return nil
    end
    var.job = var.job or { name = "平叛任务" }
    var.job.statistics = var.job.statistics or { name = "平叛任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    if (config.jobs["平叛任务"].phase or 0) <= phase["任务获取"] then
        local rc = pingpan_job_p1()
        if rc ~= nil then
            return pingpan_job_finish(rc)
        end
    end
    if config.jobs["平叛任务"].phase == phase["任务执行"] then
        local rc = pingpan_job_p2()
        if rc ~= nil then
            return pingpan_job_finish(rc)
        end
    end
    if config.jobs["平叛任务"].phase == phase["任务完成"] then
        return pingpan_job_finish(pingpan_job_p3())
    end
    if config.jobs["平叛任务"].phase == phase["任务失败"] then
        return pingpan_job_finish(pingpan_job_p4())
    end
end

-- 执行期异常中断（-1）时先尝试放弃，避免 phase/enemy/dest 残留导致
-- 下一轮带着旧目标空转或重入交付流程
function pingpan_job_finish(rc)
    local job = config.jobs["平叛任务"]
    if rc == -1 and ((job.phase or 0) > phase["任务获取"] or job.enemy ~= nil or job.dest ~= nil) then
        local arc = pingpan_job_p4()
        if arc ~= -1 then
            rc = arc
        else
            pingpan_job_clear_state()
        end
    end
    return pingpan_job_return(rc)
end

function pingpan_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_return ］参数：rc = "..tostring(rc))
    timer.delete("pingpan_job_timeout")
    if var.job == nil then
        return rc
    end
    trigger.disable_group("pingpan_job")
    config.jobs["平叛任务"].exclude = {}
    local skip = config.jobs["平叛任务"].skip_statistics
    config.jobs["平叛任务"].skip_statistics = nil
    if not skip then
        statistics_append("平叛任务")
        local last = set.last(automation.statistics)
        if automation.statistics.processing["平叛任务"] == nil
            and last ~= nil
            and last.name == "平叛任务"
            and last.result == "成功" then
            if last.exp < 10 then
                config.jobs["平叛任务"].active = false
                timer.add("pingpan_job_cd", 1800, "config.jobs['平叛任务'].active = true", "pingpan_job", {Enable=true, OneShot=true})
            end
        end
    end
    if var.job.weapon_ori ~= nil then
        var.job.weapon_ori[1] = var.job.weapon[1]
        var.job.weapon_ori[2] = var.job.weapon[2]
    end
    var.job = nil
    return rc
end

function pingpan_job_go_jia_bu()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_go_jia_bu ］")
    if env.current.id[1] ~= 2758 then
        return go(2758, "flyto")
    end
    return 0
end

function pingpan_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_p1 ］")
    local rc = pingpan_job_go_jia_bu()
    if rc ~= 0 then
        return rc
    end
    local l = wait_line("ask jia bu about job",
                        30, nil, nil,
                        "^你向贾布打听有关「job」的消息。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
                        "^但是很显然的，贾布现在的状况没有办法给你任何答覆。$")
    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then
            run("halt")
        end
        wait(0.5)
        return pingpan_job_p1()
    elseif string.match(l[0], "这里没有") or string.match(l[0], "没有办法给你任何答覆") then
        return pingpan_job_p4()
    elseif l[0] == "你向贾布打听有关「job」的消息。" then
        while true do
            l = wait_line(nil,
                          30, nil, nil,
                          "^贾布说道：据斥候回报，(\\S+)已经逃到了(\\S+)。$|"..
                          "^贾布说道：不是让你去抓叛徒了么，还不快去。$|"..
                          "^贾布说道：这位\\S+身负我教重任，还是先完成当前的任务吧。$|"..
                          "^贾布说道：目前没什么事情要做，这位\\S+先休息休息吧。$|"..
                          "^贾布说道：你的神教令牌呢，没有这个我怎么帮你记功劳啊。$|"..
                          "^贾布说道：朋友远来是客，我应该好好的招待一下你才对。$|"..
                          "^贾布说道：本教万众一心，哪里会出现叛徒？$")
            if l == false then
                return -1
            elseif string.match(l[0], "据斥候回报") then
                local enemy_name, dest = l[1], l[2]
                if enemy_name == nil or enemy_name == false or dest == nil or dest == false then
                    return pingpan_job_p4()
                end
                config.jobs["平叛任务"].enemy = enemy_name
                config.jobs["平叛任务"].dest = dest
                config.jobs["平叛任务"].exclude = {}
                config.jobs["平叛任务"].skip_statistics = nil
                config.jobs["平叛任务"].phase = phase["任务执行"]
                return
            elseif string.match(l[0], "不是让你去抓叛徒") then
                if config.jobs["平叛任务"].enemy ~= nil and config.jobs["平叛任务"].enemy ~= false then
                    config.jobs["平叛任务"].phase = phase["任务执行"]
                    return
                end
                return pingpan_job_p4()
            elseif string.match(l[0], "没什么事情要做") then
                config.jobs["平叛任务"].skip_statistics = true
                config.jobs["平叛任务"].active = false
                timer.add("pingpan_job_cd", 30, "config.jobs['平叛任务'].active = true", "pingpan_job", {Enable=true, OneShot=true})
                return 0
            elseif string.match(l[0], "身负我教重任") or string.match(l[0], "令牌")
                or string.match(l[0], "朋友远来是客") or string.match(l[0], "万众一心") then
                config.jobs["平叛任务"].skip_statistics = true
                return pingpan_job_p4()
            end
        end
    end
    return pingpan_job_p1()
end

function pingpan_job_get_area()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_get_area ］")
    local dest = config.jobs["平叛任务"].dest
    if dest == nil or dest == false then
        return pingpan_job_p4()
    end
    local center = parse(dest)
    if center == nil or #center == 0 then
        return pingpan_job_p4()
    end
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
    local rooms = {}
    for _, c in ipairs(center) do
        local around = get_room_id_by_tag("nojob", get_room_id_by_range(4, c), "exclude")
        for _, r in ipairs(around) do
            if not set.has(rooms, r) then
                set.append(rooms, r)
            end
        end
    end
    if #rooms == 0 then
        rooms = center
    end
    config.jobs["平叛任务"].dest = rooms
    return
end

function pingpan_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_p2 ］")
    if type(config.jobs["平叛任务"].dest) ~= "table" then
        local rc = pingpan_job_get_area()
        if rc ~= nil then
            return rc
        end
    end
    if wield(config.fight["平叛任务"].weapon or config.fight["通用"].weapon) < 0 then
        return -1
    end
    if var.job.npc == nil then
        local rc = pingpan_job_search()
        if rc == -1 then
            return -1
        elseif rc > 0 then
            var.job.search_count = (var.job.search_count or 0) + 1
            if var.job.search_count >= 3 then
                return pingpan_job_p4()
            end
            local around = get_room_id_by_tag("nojob", get_room_id_around(), "exclude")
            config.jobs["平叛任务"].dest = set.union(config.jobs["平叛任务"].dest, around)
            wait(1)
            var.job.npc = nil
            return pingpan_job_p2()
        end
    end
    if var.job.npc ~= nil and not table.is_empty(var.job.npc) then
        for k, v in pairs(var.job.npc) do
            if not table.is_empty(v) then
                local rc = 0
                if env.current.id[1] ~= k then
                    rc = go(k)
                end
                if rc == 0 then
                    rc = pingpan_job_kill_npc(k, v)
                    if rc ~= nil then
                        return rc
                    end
                end
            end
            if var.job.found == true then
                break
            end
        end
    end
    if var.job.found == true then
        var.job.npc = nil
        config.jobs["平叛任务"].phase = phase["任务完成"]
        return
    end
    var.job.npc = nil
    return pingpan_job_p2()
end

function pingpan_job_search()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_search ］")
    local enemy = config.jobs["平叛任务"].enemy
    local pattern = "^\\s+.*"..enemy.."\\((\\w+ \\w+)\\)$"
    local rc
    rc, var.job.npc = search(pattern, config.jobs["平叛任务"].dest)
    var.job.found = false
    return rc
end

function pingpan_job_kill_npc(room, npc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_kill_npc ］参数：room = "..table.tostring(room)..", npc = "..table.tostring(npc))
    local enemy_name = config.jobs["平叛任务"].enemy
    local enemy_id = string.lower(set.last(npc)[1])
    if set.has(config.jobs["平叛任务"].exclude, enemy_id) then
        set.pop(npc)
        return
    end
    if env.current.id[1] ~= room then
        if go(room) ~= 0 then
            return
        end
    end
    if prepare_skills() < 0 then
        return -1
    end
    if wield(config.fight["平叛任务"].weapon or config.fight["通用"].weapon) < 0 then
        return -1
    end
    var.job.enemy_name = enemy_name
    trigger.add("pingpan_job_enemy_die", "pingpan_job_enemy_die()", "pingpan_job", {Enable=true}, 99,
                "^"..enemy_name.."\\S*倒在地上，大口大口的喘着粗气")
    local l = wait_line("halt;kill "..enemy_id,
                        30, nil, nil,
                        "^你对(?:著|着)"..enemy_name.."喝道：「\\S+」$|"..
                        "^这里没有这个人。$|"..
                        "^你现在正忙着呢。$|"..
                        "^这里不准战斗。$")
    if l == false then
        trigger.delete("pingpan_job_enemy_die")
        return -1
    elseif l[0] == "你现在正忙着呢。" then
        trigger.delete("pingpan_job_enemy_die")
        wait(0.1)
        return pingpan_job_kill_npc(room, npc)
    elseif l[0] == "这里没有这个人。" then
        trigger.delete("pingpan_job_enemy_die")
        local around = get_room_id_by_tag("nojob", get_room_id_around(), "exclude")
        config.jobs["平叛任务"].dest = set.union(config.jobs["平叛任务"].dest, around)
        set.pop(npc)
        return
    elseif string.match(l[0], "不准战斗") then
        trigger.delete("pingpan_job_enemy_die")
        return pingpan_job_drive_npc(npc)
    else
        local rc = fight()
        trigger.delete("pingpan_job_enemy_die")
        if rc == 0 then
            var.job.found = true
            return
        elseif rc == 2 then
            return pingpan_job_p4()
        end
    end
    set.pop(npc)
    return
end

function pingpan_job_enemy_die()
    if var.job == nil or var.job.name ~= "平叛任务" then
        return
    end
    var.job.found = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    run("set 中断事件")
end

function pingpan_job_drive_npc(npc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_drive_npc ］npc = "..table.tostring(npc))
    local enemy_name = config.jobs["平叛任务"].enemy
    local enemy_id = string.lower(set.last(npc)[1])
    local l = wait_line("ask "..enemy_id.." about 动身",
                        30, nil, nil,
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
                        "^你向"..enemy_name.."打听有关「动身」的消息。$|"..
                        "^这里没有 .+ 这个人。$")
    if l == false then
        return -1
    elseif l[0] == "你忙着呢，你等会儿在问话吧。" then
        local rc = wait_no_busy("halt")
        if rc < 0 then
            return -1
        end
        return pingpan_job_drive_npc(npc)
    elseif l[0] == "对方正忙着呢，你等会儿在问话吧。" then
        wait(1)
        return pingpan_job_drive_npc(npc)
    elseif string.match(l[0], "这里没有") then
        local around = get_room_id_by_tag("nojob", get_room_id_around(), "exclude")
        config.jobs["平叛任务"].dest = set.union(config.jobs["平叛任务"].dest, around)
        set.pop(npc)
        return
    end
    l = wait_line(nil,
                  30, nil, nil,
                  "^"..enemy_name.."\\S*往(\\S+)(?:离开|走了出去)。$|"..
                  "^"..enemy_name.."\\S*急急忙忙(?:的|地)离开了。$")
    if l == false then
        return -1
    elseif l[1] ~= nil and l[1] ~= false then
        local around = get_room_id_by_tag("nojob", get_room_id_by_roomsfrom(env.current.id, get_room_id_around(), get_desc_dir(l[1])), "exclude")
        config.jobs["平叛任务"].dest = set.union(config.jobs["平叛任务"].dest, around)
    else
        local around = get_room_id_by_tag("nojob", get_room_id_around(), "exclude")
        config.jobs["平叛任务"].dest = set.union(config.jobs["平叛任务"].dest, around)
    end
    set.pop(npc)
    return
end

function pingpan_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_p3 ］")
    if recover(config.job_nl) < 0 then
        return -1
    end
    if run_score() < 0 then
        return -1
    end
    local rc = pingpan_job_go_jia_bu()
    if rc ~= 0 then
        return rc
    end
    local resp = "^你的日月神教功劳上升了\\S+点。$|"..
                 "^贾布说道：你敢冒领功劳，滚。$|"..
                 "^一个日月神教弟子上前从你手上把\\S+接了过去。$|"..
                 "^你身上没有这样东西。$|"..
                 "^这里没有 .+ 这个人。$|"..
                 "^你正忙着呢。$|"..
                 "^你现在正忙着呢。$"
    local l = wait_line("give head to jia bu", 30, nil, nil, resp)
    if l == false then
        return -1
    end
    if string.match(l[0], "弟子上前") then
        l = wait_line(nil, 30, nil, nil,
                      "^你的日月神教功劳上升了\\S+点。$|"..
                      "^贾布说道：你敢冒领功劳，滚。$|"..
                      "^你正忙着呢。$|"..
                      "^你现在正忙着呢。$")
        if l == false then
            return -1
        end
    end
    if string.match(l[0], "功劳上升了") then
        if recover(config.job_nl) < 0 then
            return -1
        end
        if run_score() < 0 then
            return -1
        end
        feed("full")
        if var.job ~= nil and var.job.statistics ~= nil then
            var.job.statistics.result = "成功"
        end
        config.jobs["平叛任务"].phase = phase["任务获取"]
        config.jobs["平叛任务"].enemy = nil
        config.jobs["平叛任务"].dest = nil
        return 0
    elseif string.match(l[0], "没有这样东西") or string.match(l[0], "这里没有")
        or string.match(l[0], "冒领功劳") then
        return pingpan_job_p4()
    elseif string.match(l[0], "正忙着") then
        wait(1)
        return pingpan_job_p3()
    end
    return -1
end

function pingpan_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ pingpan_job_p4 ］")
    config.jobs["平叛任务"].phase = phase["任务失败"]
    local rc = pingpan_job_go_jia_bu()
    if rc ~= 0 then
        return rc
    end
    local l = wait_line("ask jia bu about abandon",
                        30, nil, nil,
                        "^你向贾布打听有关「abandon」的消息。$|"..
                        "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$|"..
                        "^这里没有 .+ 这个人。$|"..
                        "^但是很显然的，贾布现在的状况没有办法给你任何答覆。$")
    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then
            run("halt")
        end
        wait(0.5)
        return pingpan_job_p4()
    elseif string.match(l[0], "这里没有") or string.match(l[0], "没有办法给你任何答覆") then
        show("平叛任务失败：无法联系贾布放弃任务", "yellow")
    elseif l[0] == "你向贾布打听有关「abandon」的消息。" then
        l = wait_line(nil,
                      30, nil, nil,
                      "^贾布说道：下次再敢这样，必将你逐出日月神教，滚。$|"..
                      "^贾布说道：你没有任务在身，放弃什么。$|"..
                      "^贾布说道：我只负责格杀本教叛徒的任务，其它事情我管不着。$|"..
                      "^贾布狠狠的给了你一下子。$|"..
                      "^你的日月神教功绩下降了500点。$")
        if l == false then
            return -1
        end
    end
    run("halt")
    wait(0.5)
    config.jobs["平叛任务"].phase = phase["任务获取"]
    config.jobs["平叛任务"].active = false
    config.jobs["平叛任务"].enemy = nil
    config.jobs["平叛任务"].dest = nil
    config.jobs["平叛任务"].exclude = {}
    timer.delete("pingpan_job_cd")
    timer.add("pingpan_job_cd", 30, "config.jobs['平叛任务'].active = true", "pingpan_job", {Enable=true, OneShot=true})
    if var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

config.jobs["平叛任务"].func = pingpan_job
config.jobs["平叛任务"].efunc = enable_pingpan_job
config.jobs["平叛任务"].dfunc = disable_pingpan_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
