local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["胡家任务"] = config.jobs["胡家任务"] or {}

local bl_path = {
    "north", "north", "west", "push men;south", "open door;north", 
    "east", "east", "south", "north", "north", "south", "east", "west",
    "west", "north", "west", "east", "east", "west", "north", "north",
    "climb", "down", "west", "south", "south", "south"
}

if automation.timer["hujia_job_cd"] ~= nil then
    config.jobs["胡家任务"].active = false
    local seconds = math.max(0.001, automation.timer["hujia_job_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["hujia_job_cd"], seconds)
    automation.timer["hujia_job_cd"] = nil
else
    config.jobs["胡家任务"].active = true
end

if config.jobs["胡家任务"].pingsi_not_found_count == nil then
    config.jobs["胡家任务"].pingsi_not_found_count = 0
end
if config.jobs["胡家任务"].search_retry_count == nil then
    config.jobs["胡家任务"].search_retry_count = 0
end
config.jobs["胡家任务"].exclude = config.jobs["胡家任务"].exclude or {}

if config.jobs["胡家任务"].phase and config.jobs["胡家任务"].phase >= 2 then
    config.jobs["胡家任务"].phase = 1
    config.jobs["胡家任务"].rank = nil
    config.jobs["胡家任务"].npc_name = nil
    config.jobs["胡家任务"].dest = nil
end

function enable_hujia_job()
    trigger.delete_group("hujia_job")
    trigger.add("hujia_enemy_esc", "hujia_enemy_esc()", "hujia_job", {Enable=false}, 99, "^[> ]*(\\S+)倒在地上，挣扎了几下就死了。$")
end

function disable_hujia_job()
    trigger.delete_group("hujia_job")
end

function hujia_enemy_esc()
    if get_matches(1) ~= config.jobs["胡家任务"].npc_name then return end
    trigger.disable("hujia_enemy_esc")
    if var.fight ~= nil then var.fight.stop = 0 end
    jia_min()
end

function hujia_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ hujia_job ］")
    automation.idle = false
    var.job = var.job or { name = "胡家任务" }
    var.job.statistics = var.job.statistics or { name = "胡家任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["胡家任务"].phase == nil then
        config.jobs["胡家任务"].phase = phase["任务获取"]
    end

    if config.jobs["胡家任务"].phase == phase["任务获取"] then
        local rc = hujia_job_p1()
        if rc ~= nil then return hujia_job_return(rc) end
    end
    if config.jobs["胡家任务"].phase == phase["任务执行"] then
        local rc = hujia_job_p2()
        if rc ~= nil then return hujia_job_return(rc) end
    end
    if config.jobs["胡家任务"].phase == phase["任务完成"] then
        return hujia_job_return(hujia_job_p3())
    end
    if config.jobs["胡家任务"].phase == phase["任务失败"] then
        return hujia_job_return(hujia_job_p4())
    end
end

function hujia_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ hujia_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("hujia_job")
    config.jobs["胡家任务"].rank = nil
    config.jobs["胡家任务"].npc_name = nil
    config.jobs["胡家任务"].dest = nil
    config.jobs["胡家任务"].search_retry_count = 0
    config.jobs["胡家任务"].exclude = {}
    statistics_append("胡家任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["胡家任务"] == nil
        and last ~= nil
        and last.name == "胡家任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["胡家任务"].active = false
            timer.add("hujia_job_cd", 1800, "config.jobs['胡家任务'].active = true", "hujia_job_cd", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

function hujia_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,  "函数［ hujia_job_p1 ］")

    local rc = hujia_go_pingsi()
    if rc == 2 then
        return hujia_job_p4()
    elseif rc == 1 then
        wait(2)
        return hujia_job_p1()
    elseif rc ~= 0 then
        return hujia_job_p4()
    end

    local l = wait_line("ask ping si about job", 30, nil, nil, "^你向平阿四打听有关「job」的消息。$|"..
                                                               "^这里没有 .+ 这个人。$|"..
                                                               "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(1)
        return hujia_job_p1()
    elseif l[0] == "这里没有 ping si 这个人。" then
        config.jobs["胡家任务"].active = false
        timer.add("hujia_job_cd", 180, "config.jobs['胡家任务'].active = true", "hujia_job_cd", {Enable=true, OneShot=true})
        config.jobs["胡家任务"].phase = 1
        config.jobs["胡家任务"].rank = nil
        config.jobs["胡家任务"].npc_name = nil
        config.jobs["胡家任务"].dest = nil
        return 1
    elseif l[0] == "你向平阿四打听有关「job」的消息。" then
        l = wait_line(nil, 30, nil, nil,
                    "^平阿四说道：辛苦了。|"..
                    "^平阿四说道：你先把手上的任务完成了吧。|"..
                    "^平阿四说道：现在山庄无事，你过段时间再来吧。|"..
                    "^平阿四说道：后院那里时常有落叶，你去打扫一下吧。|"..
                    "^但是很显然的，平阿四现在的状况没有办法给你任何答覆。$|"..
                    "^平阿四说道：最近江湖上有关闯王宝藏的谣言四起，不少江湖人士潜入我胡家山庄，你且去庄内巡视，有入侵者，杀无赦。|"..
                    "^平阿四说道：江湖会议，(.+)有盗宝者进行交易。")
        if l == false then return hujia_job_p4()
        elseif l[0] == "平阿四说道：辛苦了。" then
            if recover(config.job_nl) < 0 then return -1 end
            if run_score() < 0 then return -1 end
            config.jobs["胡家任务"].phase = 1
            config.jobs["胡家任务"].rank = nil
            config.jobs["胡家任务"].npc_name = nil
            config.jobs["胡家任务"].dest = nil
            var.job.statistics.result = "成功"
            return 0
        elseif l[0] == "平阿四说道：你先把手上的任务完成了吧。" or l[0] == "但是很显然的，平阿四现在的状况没有办法给你任何答覆。" then
            return hujia_job_p4()
        elseif l[0] == "平阿四说道：现在山庄无事，你过段时间再来吧。" then
            wait(5)
            return hujia_job_p1()
        elseif l[0] == "平阿四说道：后院那里时常有落叶，你去打扫一下吧。" then
            config.jobs["胡家任务"].rank = 1
            config.jobs["胡家任务"].phase = phase["任务执行"]
        elseif l[0] == "平阿四说道：最近江湖上有关闯王宝藏的谣言四起，不少江湖人士潜入我胡家山庄，你且去庄内巡视，有入侵者，杀无赦。" then
            config.jobs["胡家任务"].rank = 2
            config.jobs["胡家任务"].phase = phase["任务执行"]
        else
            config.jobs["胡家任务"].rank = 3
            config.jobs["胡家任务"].dest = l[1]
            config.jobs["胡家任务"].search_retry_count = 0
            config.jobs["胡家任务"].exclude = {}
            config.jobs["胡家任务"].phase = phase["任务执行"]
        end
        return
    end
end

function hujia_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ hujia_job_p2 ］")
    local job = config.jobs["胡家任务"]

    if job.rank == 1 then
        if go(3190) < 0 then return -1 end
        for _ = 1, 50 do
            if wait_line("clean", 2, nil, nil, '^你打扫了许久，终于把后院打扫干净了，可以去交差了。$|^什么\\?$') then
                job.phase = 3
                wait_no_busy()
                return hujia_job_p3()
            end
        end
        return hujia_job_p4()

    elseif job.rank == 2 then
        local num = #bl_path
        trigger.enable("hujia_enemy_esc")
        for _, cmd in ipairs(bl_path) do
            local l = wait_line("look", 3, nil, nil, "^[> ]*窃贼\\s+(\\S+)\\((.+?)\\)$")
            if l == false then
                if not hujia_move_with_retry(cmd) then
                    trigger.disable("hujia_enemy_esc")
                    return hujia_job_p4()
                end
            else
                local id = string.lower(l[2])
                l = wait_line("ask "..id.." about 目的", 5, nil, nil, "^[> ]*(\\S+)说道：靠，这么快就被发现了，看来是不死不休了。$")
                if l ~= false then
                    job.npc_name = (type(l[1]) == "string" and l[1] ~= "") and l[1] or id
                    break
                elseif not hujia_move_with_retry(cmd) then
                    trigger.disable("hujia_enemy_esc")
                    return hujia_job_p4()
                end
            end
            num = num - 1
        end
        if num <= 0 then
            trigger.disable("hujia_enemy_esc")
            return hujia_job_p4()
        end
        if var.job and job.npc_name and job.npc_name ~= "" then
            var.job.enemy_name = ".*?"..job.npc_name
        end
        if fight() == 0 then wait_no_busy("halt") end
        trigger.disable("hujia_enemy_esc")
        job.phase = phase["任务完成"]
        return

    elseif job.rank == 3 then
        job.search_retry_count = job.search_retry_count or 0
        job.exclude = job.exclude or {}

        local dest = get_room_id_by_tag("nojob", parse(job.dest), "exclude")
        if #dest == 0 then
            show("\n排除 nojob 后无结果", "red")
            return hujia_job_p4()
        end
        map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")

        local rooms = {}
        for _, id in ipairs(dest) do
            for _, room in ipairs(get_room_id_by_tag("nojob", get_room_id_by_range(4, id), "exclude")) do
                if not set.has(rooms, room) then set.append(rooms, room) end
            end
        end

        local pattern = "^[> ]*盗宝者\\s+\\S+\\((.+?)\\)$"
        for _, room in ipairs(rooms) do
            if go(room) ~= 0 then
                show("跳过房间 "..room, "red")
            else
                for _, obj in ipairs(env.current.objs or {}) do
                    local npc_id = regex.match("  "..obj, pattern)
                    if npc_id then
                        local id = string.lower(npc_id[1])
                        if set.has(job.exclude, id) then
                            show("跳过已排除的盗宝者: "..id, "yellow")
                        else
                            local rc = hujia_engage(id)
                            if rc == -1 then
                                return -1
                            elseif rc == 0 then
                                if var.job and job.npc_name and job.npc_name ~= "" then
                                    var.job.enemy_name = ".*?"..job.npc_name
                                end
                                local fc = fight()
                                trigger.disable("hujia_enemy_esc")
                                job.search_retry_count = 0
                                if fc == 0 then
                                    wait_no_busy("halt")
                                    job.phase = phase["任务完成"]
                                    return
                                else
                                    return hujia_job_p4()
                                end
                            elseif rc == 1 then
                                return hujia_retry("NPC 已离开/禁战")
                            elseif rc == 2 then
                                set.append(job.exclude, id)
                                show("盗宝者("..id..")忙碌/不懂，排除后继续搜索", "yellow")
                                return hujia_job_p2()
                            elseif rc == 3 then
                                wait(2)
                                return hujia_job_p2()
                            elseif rc == 4 then
                                show("等待响应超时，重新搜索", "yellow")
                                return hujia_job_p2()
                            end
                        end
                    end
                end
            end
        end
        job.search_retry_count = 0
        return hujia_job_p4()
    end
end

function hujia_retry(msg)
    local job = config.jobs["胡家任务"]
    job.search_retry_count = (job.search_retry_count or 0) + 1
    if job.search_retry_count >= 3 then
        show(msg.."，放弃任务", "red")
        job.search_retry_count = 0
        return hujia_job_p4()
    end
    show(msg.."，重新搜索（第 "..job.search_retry_count.." 次）", "yellow")
    return hujia_job_p2()
end

function hujia_engage(id)
    local job = config.jobs["胡家任务"]
    run("follow "..id)
    local l = wait_line("look;ask "..id.." about 目的", 3, nil, nil,
        "^(\\S+)说道：靠，这么快就被发现了，(?:看来是不死不休了|我得赶紧走了)。$|"..
        "^(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$|"..
        "^\\S+似乎不懂你是什么意思。$|"..
        "^这里没有 .+ 这个人。$")
    if l == false then return 4 end
    if string.match(l[0], "这里没有") then return 1 end
    if string.match(l[0], "似乎不懂") then return 2 end
    if string.match(l[0], "忙着") then
        if l[1] == "你" then return 3 end
        return 2
    end

    local npc_name = l[1]
    if type(npc_name) ~= "string" or npc_name == "" then
        show("解析 NPC 名字失败，回退使用 id："..id, "yellow")
        npc_name = id
    end
    job.npc_name = npc_name
    trigger.enable("hujia_enemy_esc")

    if string.match(l[0], "我得赶紧走了") then
        local crc = hujia_chase_kill(id, npc_name)
        if crc == -1 or crc == 1 then
            trigger.disable("hujia_enemy_esc")
            return crc
        end
        return 0
    end

    local kr = wait_line("kill "..id, 10, nil, nil,
        "^你对著"..npc_name.."喝道：「.*」$|"..
        "^这里没有这个人。$|"..
        "^你现在正忙着呢。$|"..
        "^这里不准战斗。$")
    if kr == false then
        trigger.disable("hujia_enemy_esc")
        return -1
    elseif string.match(kr[0], "你对著"..npc_name.."喝道") then
        return 0
    end
    trigger.disable("hujia_enemy_esc")
    if string.match(kr[0], "你现在正忙着呢") then return 3 end
    return 1
end

function hujia_move_with_retry(cmd)
    for i = 1, 10 do
        local r = wait_line(cmd, 1, nil, nil, "^你的动作还没有完成，不能移动。$")
        if r == false then
            return true
        end
        show("移动被busy阻断，等待2秒后重试：" .. cmd, "yellow")
        wait(2)
    end
    show("移动连续10次busy，放弃：" .. cmd, "red")
    return false
end

function hujia_chase_kill(id, npc_name)
    if type(npc_name) ~= "string" or npc_name == "" then
        show("警告：hujia_chase_kill 收到非法 npc_name（"..type(npc_name).."），回退使用 id = "..tostring(id), "yellow")
        npc_name = id
    end
    show(string.format("函数［ hujia_chase_kill ］参数：id = %s, npc_name = %s",
                       tostring(id), tostring(npc_name)), "cyan")

    for attempt = 1, 5 do
        run("look")
        wait(0.5)

        local found = false
        for _, obj in ipairs(env.current.objs or {}) do
            if string.find(obj, npc_name) then
                found = true
                break
            end
        end
        if not found then
            show("盗宝者("..id..")不在当前房间（第 "..attempt.." 次检查），返回重新搜索", "yellow")
            return 1
        end

        show("盗宝者("..id..")仍在当前房间，第 "..attempt.." 次 ask 目的", "yellow")
        local ar = wait_line("ask "..id.." about 目的", 10, nil, nil,
            "^"..npc_name.."说道：靠，这么快就被发现了，我得赶紧走了。$|"..
            "^"..npc_name.."说道：靠，这么快就被发现了，看来是不死不休了。$|"..
            "^这里没有 .+ 这个人。$|"..
            "^\\S+(?:正|)忙着呢，你等会儿在问话吧。$")

        if ar == false then
            return -1
        elseif string.match(ar[0], "这里没有") then
            show("盗宝者("..id..")已离开", "yellow")
            return 1
        elseif string.match(ar[0], "忙着") then
            wait(1)
        elseif string.match(ar[0], "我得赶紧走了") then
            show("盗宝者("..id..")继续逃跑，重新追击", "yellow")
        elseif string.match(ar[0], "不死不休") then
            show("盗宝者("..id..")不再移动，开始 kill", "cyan")
            local kr = wait_line("kill "..id, 10, nil, nil,
                "^你对著"..npc_name.."喝道：「.*」$|"..
                "^这里没有这个人。$|"..
                "^你现在正忙着呢。$|"..
                "^这里不准战斗。$")

            if kr == false then
                return -1
            elseif string.match(kr[0], "这里没有这个人") then
                show("盗宝者("..id..")已离开", "yellow")
                return 1
            elseif string.match(kr[0], "你现在正忙着呢") then
                wait(1)
            elseif string.match(kr[0], "你对著"..npc_name.."喝道") then
                return 0
            elseif string.match(kr[0], "这里不准战斗") then
                show("盗宝者("..id..")所在房间不允许战斗，等待后重试", "yellow")
                wait(1)
            end
        end
    end
    show("盗宝者("..id..")追击 5 次仍未进入战斗", "red")
    return 1
end

function hujia_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,  "函数［ hujia_job_p3 ］")
    trigger.disable("hujia_enemy_esc")
    local rc = hujia_go_pingsi()
    if rc == 2 then
        return hujia_job_p4()
    elseif rc ~= 0 then
        return hujia_job_p4()
    end

    local l = wait_line("ask ping si about job", 30, nil, nil, "^你向平阿四打听有关「job」的消息。$|"..
                                                               "^这里没有 .+ 这个人。$|"..
                                                               "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(5)
        return hujia_job_p3()
    elseif l[0] == "这里没有 ping si 这个人。" then
        return hujia_job_p4()
    elseif l[0] == "你向平阿四打听有关「job」的消息。" then
        l = wait_line(nil, 30, nil, nil, "^平阿四说道：辛苦了。$|"..
                                         "^平阿四说道：你先把手上的任务完成了吧。|"..
                                         "^但是很显然的，平阿四现在的状况没有办法给你任何答覆。$")
        if l == false then 
            return -1
        elseif l[0] == "平阿四说道：你先把手上的任务完成了吧。" then
            return hujia_job_p4()
        elseif l[0] == "平阿四说道：辛苦了。" then
            if recover(config.job_nl) < 0 then return -1 end
            if run_score() < 0 then return -1 end
            feed("full")
            run("ask ping si about 贡献")
            config.jobs["胡家任务"].phase = 1
            config.jobs["胡家任务"].rank = nil
            config.jobs["胡家任务"].npc_name = nil
            config.jobs["胡家任务"].dest = nil
            var.job.statistics.result = "成功"
            return 0
        elseif l[0] == "但是很显然的，平阿四现在的状况没有办法给你任何答覆。" then
            wait(5)
            return hujia_job_p3()
        end    
    end
end

function hujia_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,  "函数［ hujia_job_p4 ］")
    trigger.disable("hujia_enemy_esc")
    config.jobs["胡家任务"].pingsi_not_found_count = 0
    config.jobs["胡家任务"].search_retry_count = 0
    config.jobs["胡家任务"].exclude = {}

    local rc = hujia_go_pingsi()
    if rc ~= 0 then
        config.jobs["胡家任务"].active = false
        timer.add("hujia_job_cd", 180, "config.jobs['胡家任务'].active = true", "hujia_job_cd", {Enable=true, OneShot=true})
        config.jobs["胡家任务"].phase = phase["任务获取"]
        config.jobs["胡家任务"].rank = nil
        config.jobs["胡家任务"].npc_name = nil
        config.jobs["胡家任务"].dest = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    end  

    local l = wait_line("ask ping si about 放弃", 30, nil, nil, "^平阿四说道：你没有任何在身，放弃什么？$|"..
                                                                "^平阿四叹了口气，说道：“\\S+再也不是以前的\\S+了。”$|"..
                                                                "^但是很显然的，平阿四现在的状况没有办法给你任何答覆。$|"..
                                                                "^这里没有 .+ 这个人。$|"..
                                                                "^(\\S+)忙着呢，你等会儿在问话吧。$")
    if l == false then 
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(5)
        return hujia_job_p4()
    else
        config.jobs["胡家任务"].active = false
        timer.add("hujia_job_cd", 31, "config.jobs['胡家任务'].active = true", "hujia_job_cd", {Enable=true, OneShot=true})
        config.jobs["胡家任务"].phase = phase["任务获取"]
        config.jobs["胡家任务"].rank = nil
        config.jobs["胡家任务"].npc_name = nil
        config.jobs["胡家任务"].dest = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
    end
    return 1
end

function hujia_go_pingsi()
    local locations = {3188, 2920}
    for _, loc in ipairs(locations) do
        local ok = true
        if env.current.id[1] ~= loc then
            local rc = go(loc)
            if rc ~= 0 then
                ok = false
            end
        else
            run("look")
            wait(0.3)
        end
        if ok then
            for _, obj in ipairs(env.current.objs or {}) do
                local is_pingsi = string.find(obj, "平阿四")
                local is_dead = string.find(obj, "尸体")
                local is_coma = string.find(obj, "昏迷不醒")
                if is_pingsi and not is_dead and not is_coma then
                    config.jobs["胡家任务"].pingsi_not_found_count = 0
                    return 0
                end
            end
        end
    end
    config.jobs["胡家任务"].pingsi_not_found_count = (config.jobs["胡家任务"].pingsi_not_found_count or 0) + 1
    if config.jobs["胡家任务"].pingsi_not_found_count >= 3 then
        return 2
    end
    return 1
end

config.jobs["胡家任务"].func = hujia_job
config.jobs["胡家任务"].efunc = enable_hujia_job
config.jobs["胡家任务"].dfunc = disable_hujia_job
show(string.format("%-.40s%-1s", "加载 "..(string.match(debug.getinfo(1).source, "script/(.*lua)$") or ""):gsub("\\", "/").." ..............................", " 成功"), "chartreuse")