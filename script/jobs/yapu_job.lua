local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务放弃"] = 4,
}

config.jobs["哑仆任务"] = config.jobs["哑仆任务"] or {}

config.fight["哑仆任务"] = config.fight["哑仆任务"] or { power = "0", energy = "1" }

if automation.timer["yapu_cd"] ~= nil then
    config.jobs["哑仆任务"].active = false
    local seconds = math.max(0.001, automation.timer["yapu_cd"].remain - (time.epoch() - automation.epoch) / 1000)
    timer.add(automation.timer["yapu_cd"], seconds)
    automation.timer["yapu_cd"] = nil
else
    config.jobs["哑仆任务"].active = true
end

if config.jobs["哑仆任务"].phase and config.jobs["哑仆任务"].phase >= 2 then
    config.jobs["哑仆任务"].phase = 1
    config.jobs["哑仆任务"].real_name = nil
    config.jobs["哑仆任务"].disguise_name = nil
    config.jobs["哑仆任务"].room_short = nil
    config.jobs["哑仆任务"].region = nil
    config.jobs["哑仆任务"].begin_time = nil
end

local YAPU_ROOM = 1470

local yapu_forms = {
    ["大盗"]     = { disguise = "小贩",   id = "xiao fan" },
    ["杀手"]     = { disguise = "书生",   id = "shu sheng" },
    ["恶霸"]     = { disguise = "趟子手", id = "tangzi shou" },
    ["破戒僧"]   = { disguise = "僧人",   id = "seng ren" },
    ["蒙古武将"] = { disguise = "胡人",   id = "hu ren" },
    ["护法喇嘛"] = { disguise = "穷汉",   id = "poor man" },
    ["苗疆巫女"] = { disguise = "女孩",   id = "girl" },
}

local yapu_ids = {
    ["大盗"]     = "da dao",
    ["杀手"]     = "shashou",
    ["恶霸"]     = "e ba",
    ["破戒僧"]   = "pojie seng",
    ["蒙古武将"] = "menggu wujiang",
    ["护法喇嘛"] = "hufa lama",
    ["苗疆巫女"] = "miaojiang wunu",
}

local MAX_ASK_RETRY = 6
local MAX_BRING_RETRY = 6
local SEARCH_ROUNDS = 2

local JOB_TIMEOUT = 18 * 60 * 1000

function enable_yapu_job()
    trigger.delete_group("yapu_fight")
end

function disable_yapu_job()
    trigger.delete_group("yapu_fight")
end

local function strip_ansi(s)
    return (string.gsub(s or "", "\27%[[%d;]*m", ""))
end

local function lu_id()
    return "lu chengfeng"
end

local function find_jiading_id()
    for _, obj in ipairs(env.current.objs or {}) do
        local id = string.match(obj, "^家丁%s*%(([^)]+)%)")
        if id ~= nil then
            return string.lower(id)
        end
    end
    return nil
end

local function jiading_present()
    return find_jiading_id() ~= nil
end

local YAPU_CN_NUMS = {
    ["二"] = 2, ["两"] = 2, ["三"] = 3, ["四"] = 4, ["五"] = 5,
}

local function find_obj_ids(name)
    local refs = {}
    local seen = {}
    for _, obj in ipairs(env.current.objs or {}) do
        local id = string.match(obj, "^.-" .. name .. "%s*%(([^)]+)%)")
        if id ~= nil then
            id = string.lower(id)
            local prefix = string.match(obj, "^.-" .. name)
            local count = 1
            local num_char = string.match(prefix or "", "([二两三四五])位$")
            if num_char ~= nil then
                count = YAPU_CN_NUMS[num_char]
            end
            for _ = 1, count do
                seen[id] = (seen[id] or 0) + 1
                if seen[id] == 1 then
                    set.append(refs, id)
                else
                    set.append(refs, id .. " " .. seen[id])
                end
            end
        end
    end
    return refs
end

local YAPU_NPC_ABSENT = { absent = true }

local function yapu_ask(keyword, cmd, patterns)
    local echo = "^你向.+打听有关「" .. keyword .. "」的消息。$"
    for _ = 1, MAX_ASK_RETRY do
        local l = wait_line(cmd, 10, nil, nil,
            echo .. "|"..
            "^这里没有 .+ 这个人。$|"..
            "^但是很显然的，\\S+现在的状况没有办法给你任何答覆。$|"..
            "^你忙着呢，你等会儿在问话吧。$|"..
            "^对方正忙着呢，你等会儿在问话吧。$")
        if l == false then
            return nil
        end
        if string.match(l[0], "忙着") then
            if string.match(l[0], "^你忙着呢") then run("halt") end
            wait(2)
        elseif string.match(l[0], "这里没有") then
            return YAPU_NPC_ABSENT
        elseif string.match(l[0], "现在的状况没有办法给你任何答覆") then
            wait(5)
        else
            local msg = wait_line(nil, 10, nil, nil, patterns)
            if msg == false then
                return nil
            end
            return msg
        end
    end
    return nil
end

local function yapu_cooldown(seconds)
    config.jobs["哑仆任务"].active = false
    timer.delete("yapu_cd")
    timer.add("yapu_cd", seconds, "config.jobs['哑仆任务'].active = true", "yapu_job", { Enable = true, OneShot = true })
end

local function yapu_reset_fields()
    config.jobs["哑仆任务"].real_name = nil
    config.jobs["哑仆任务"].disguise_name = nil
    config.jobs["哑仆任务"].room_short = nil
    config.jobs["哑仆任务"].region = nil
    config.jobs["哑仆任务"].begin_time = nil
end

function yapu_faint()
    var.yapu_faint = true
    if var.fight ~= nil then
        var.fight.stop = 0
        jia_min()
    end
end

function yapu_dead()
    var.yapu_dead = true
    if var.fight ~= nil then
        var.fight.stop = 2
        jia_min()
    end
end

local function yapu_arm_triggers(real_name)
    var.yapu_faint = var.yapu_faint or false
    var.yapu_dead = var.yapu_dead or false
    trigger.delete_group("yapu_fight")
    trigger.add("yapu_faint", "yapu_faint()", "yapu_fight", { Enable = true }, 99,
        "^" .. real_name .. "脚下一个不稳，跌在地上昏了过去。$")
    trigger.add("yapu_dead", "yapu_dead()", "yapu_fight", { Enable = true }, 99,
        "^" .. real_name .. "倒在地上，挣扎了几下就死了。$")
end

local function yapu_split_region(where)
    local keys = table.keys(map_attr.zone)
    table.sort(keys, function(a, b) return #a > #b end)
    for _, key in ipairs(keys) do
        local s, e = string.find(where, key, 1, true)
        if s == 1 then
            return key, string.sub(where, e + 1), map_attr.zone[key]
        end
    end
    return nil, where, nil
end

local function yapu_parse_location(where, real_name, disguise)
    local region, room_short, zone = yapu_split_region(where)
    local form = yapu_forms[real_name]
    if form ~= nil and form.disguise ~= disguise then
        show(string.format("\n伪装名与固定形态不符（解析=%s，应为%s），以固定形态为准",
            tostring(disguise), form.disguise), "orange")
        disguise = form.disguise
    end
    if region == nil or form == nil or room_short == "" then
        return false
    end
    local job = config.jobs["哑仆任务"]
    job.region = region
    job.region_zone = zone
    job.room_short = room_short
    job.real_name = real_name
    job.disguise_name = disguise
    return true
end

local function yapu_resume_from_jiading()
    local jid = find_jiading_id()
    if jid == nil then
        return false
    end
    local l = yapu_ask("yapu", "ask " .. jid .. " about yapu",
        "^家丁说道：我在(.+)见到那(\\S+)时，看来是个寻常(\\S+)模样。$")
    if l == nil or l == YAPU_NPC_ABSENT then
        return false
    end
    local ok = yapu_parse_location(strip_ansi(l[1]), l[2], strip_ansi(l[3]))
    if ok == false then
        return false
    end
    config.jobs["哑仆任务"].begin_time = nil
    config.jobs["哑仆任务"].phase = phase["任务执行"]
    show(string.format("\n续接任务：逃奴%s(伪装成%s)，曾在%s%s出现",
        config.jobs["哑仆任务"].real_name, config.jobs["哑仆任务"].disguise_name,
        config.jobs["哑仆任务"].region, config.jobs["哑仆任务"].room_short), "green")
    return true
end

local function yapu_find_rooms(room_short, zone)
    local ids = {}
    if zone ~= nil then
        ids = get_room_id_by_name(room_short, get_room_id_by_zones({zone}))
    end
    if #ids == 0 then
        ids = get_room_id_by_name(room_short)
    end
    return ids
end

local function yapu_parse_target(job)
    if job.region == nil or job.room_short == nil then
        return {}
    end
    return parse(job.region .. job.room_short) or {}
end

function yapu_recognize(ids)
    local job = config.jobs["哑仆任务"]
    var.yapu_faint = false
    var.yapu_dead = false
    yapu_arm_triggers(job.real_name)
    local patterns =
        "^家丁满脸涨红的指着.+高喊：就是[他她]|" ..
        "脸色一变，狞笑道|" ..
        "^家丁说道：打扮差不多，不过不是。$|" ..
        "^家丁说道：不是不是。$|" ..
        "已经被指认出来了！$|" ..
        "^你要家丁指认谁？$|" ..
        "^这里没有这个人。$|" ..
        "^你正忙着呢。$|" ..
        "^家丁正忙着呢。$|" ..
        "^这里不能战斗，认出来也没用。$|" ..
        "^什么\\?$"
    local timeouts = 0
    for _ = 1, 6 do
        if ids[1] == nil then
            return "retry"
        end
        if jiading_present() == false then
            return "nojiading"
        end
        wait_no_busy("halt")
        local l = wait_line("ren " .. ids[1], 2, nil, nil, patterns)
        if l == false then
            timeouts = timeouts + 1
            if timeouts >= 2 then
                show("\n家丁指认 " .. ids[1] .. " 连续超时，换下一个候选", "yellow")
                table.remove(ids, 1)
                timeouts = 0
            end
        elseif string.match(l[0], "家丁满脸涨红的指着") or string.match(l[0], "脸色一变，狞笑道") then
            show("\n家丁指认成功，逃奴现出真身：" .. job.real_name, "green")
            return "fight"
        elseif string.match(l[0], "正忙着呢") then
        elseif string.match(l[0], "这里不能战斗") then
            show("\n此处不准战斗，放弃本次任务", "yellow")
            return "nofight"
        elseif string.match(l[0], "什么%?$") then
            wait_line("look", 3, nil, nil, "^> $")
            if jiading_present() == false then
                return "nojiading"
            end
        else
            show("\n家丁指认 " .. ids[1] .. " 不是目标，换下一个", "yellow")
            table.remove(ids, 1)
        end
    end
    return "retry"
end

function yapu_fight_and_bring()
    local job = config.jobs["哑仆任务"]
    local real_name = job.real_name
    var.job.enemy_name = real_name
    yapu_arm_triggers(real_name)
    local faint_ok = var.yapu_faint == true
    local dead_ok = var.yapu_dead == true
    if faint_ok == false and dead_ok == false then
        var.fight = nil
        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
        end
        jia_min()
        faint_ok = var.yapu_faint == true
        dead_ok = var.yapu_dead == true
    end
    trigger.disable_group("yapu_fight")
    if is_fighting() == 1 then
        var.yapu_faint = false
        var.yapu_dead = false
        trigger.delete_group("yapu_fight")
        var.fight = nil
        fight()
        wait_no_busy("halt")
        jia_min()
    end
    if faint_ok == false and dead_ok == false then
        local l = wait_line("look", 3, nil, nil,
            "^[> ]*.*" .. real_name .. ".*(昏迷不醒|的尸体)")
        if l ~= false then
            if string.find(l[0], "昏迷不醒", 1, true) ~= nil then
                faint_ok = true
            else
                dead_ok = true
            end
        end
    end
    if faint_ok then
        return yapu_bring(false)
    elseif dead_ok then
        return yapu_bring(true)
    end
    show("\n战斗结束但逃奴既未昏迷也未死亡，放弃", "yellow")
    return yapu_job_p4()
end

function yapu_bring(corpse)
    local job = config.jobs["哑仆任务"]
    local real_name = job.real_name
    for _ = 1, MAX_BRING_RETRY do
        local cmd = "bring " .. (yapu_ids[real_name] or real_name)
        if corpse == true then
            cmd = "bring corpse"
        end
        local l = wait_line(cmd, 30, nil, nil,
            "^家丁将.+扶了起来背在背上，走掉了。$|" ..
            "^你得先打昏" .. real_name .. "才行！$|" ..
            "^你正忙着呢。$|" ..
            "^家丁正忙着呢。$|" ..
            "^这里没有这个人。$|" ..
            "^你无法确定.+是不是你要捉的对象。$")
        if l == false then
            return yapu_job_p4()
        elseif string.match(l[0], "扶了起来背在背上") then
            if corpse == true then
                show("\n逃奴被打死了，家丁带尸体回去交差（失败冷却 15 秒）", "red")
                yapu_cooldown(15)
                return 1
            end
            show("\n家丁已把" .. real_name .. "带走，返回归云庄交差", "green")
            config.jobs["哑仆任务"].phase = phase["任务完成"]
            return
        elseif string.match(l[0], "先打昏") then
            wait(3)
        elseif string.match(l[0], "正忙着呢") then
            wait_no_busy("halt")
            wait(1)
        else
            show("\n交付失败：" .. l[0], "yellow")
            return yapu_job_p4()
        end
    end
    show("\n多次交付失败，放弃", "yellow")
    return yapu_job_p4()
end

local function yapu_clear_target()
    local job = config.jobs["哑仆任务"]
    job.real_name = nil
    job.disguise_name = nil
    job.region = nil
    job.region_zone = nil
    job.room_short = nil
end

function yapu_job_p1()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job_p1 ］")
    local job = config.jobs["哑仆任务"]
    if env.current.id[1] ~= YAPU_ROOM then
        local mode = (jiading_present() == true or job.real_name ~= nil) and "walk" or nil
        local rc = go(YAPU_ROOM, mode)
        if rc ~= 0 then return rc end
    end
    local ask_cmd = "ask " .. lu_id() .. " about yapu"
    local patterns =
        "^陆乘风说道：最近有个(\\S+)时常在(\\S+)一带为恶。$|" ..
        "^陆乘风说道：先前的(\\S+)你还没找到吧？$|" ..
        "^陆乘风说道：辛苦了！与你同去的家丁已经把那个(\\S+)带了回来。$|" ..
        "陆乘风说道：我会派人送上桃花岛去，交由恩师处置。$|" ..
        "^陆乘风说道：.+才刚刚回来，还是请先稍事歇息罢。$|" ..
        "^陆乘风说道：.+还是先歇歇，让别人处理这事罢。$|" ..
        "^陆乘风说道：桃花岛上的哑仆个个都是忘恩负义的奸恶之徒。$|" ..
        "^陆乘风说道：你也想捉哑仆麽？志气可嘉，不过还是把功夫练好再说。$|" ..
        "^陆乘风说道：先等我回归云庄再说。$"
    while true do
        local l = yapu_ask("yapu", ask_cmd, patterns)
        if l == YAPU_NPC_ABSENT then
            show("\n陆乘风不在，转入放弃流程", "yellow")
            return yapu_job_p4()
        elseif l == nil then
            wait(3)
        elseif string.match(l[0], "最近有个") then
            local real_name, region = l[1], strip_ansi(l[2])
            local l2 = wait_line(nil, 15, nil, 100,
                "^陆乘风说道：他曾在(.+)发现此人行踪，看来便像寻常的(\\S+)打扮，你可带他到那附近找找看。$")
            if l2 == false then
                show("\n未收到逃奴藏身地点，放弃", "yellow")
                return yapu_job_p4()
            end
            local room_short = strip_ansi(l2[1])
            local disguise = strip_ansi(l2[2])
            if yapu_parse_location(region .. room_short, real_name, disguise) == false then
                show(string.format("\n任务信息无法解析（%s/%s/%s），放弃", tostring(real_name), tostring(region), tostring(room_short)), "yellow")
                return yapu_job_p4()
            end
            config.jobs["哑仆任务"].begin_time = time.epoch()
            config.jobs["哑仆任务"].phase = phase["任务执行"]
            show(string.format("\n接获哑仆任务：逃奴%s(伪装成%s)，曾在%s%s出现",
                real_name, disguise, region, room_short), "green")
            return
        elseif string.match(l[0], "先前的") then
            show("\n续接上次未完成的哑仆任务", "yellow")
            if yapu_resume_from_jiading() == true then
                return
            end
            return yapu_job_p4()
        elseif string.match(l[0], "辛苦了") or string.match(l[0], "送上桃花岛去") then
            show("\n上次哑仆任务已制服逃奴但尚未交付，转入交付阶段", "green")
            config.jobs["哑仆任务"].begin_time = config.jobs["哑仆任务"].begin_time or time.epoch()
            config.jobs["哑仆任务"].phase = phase["任务完成"]
            return
        elseif string.match(l[0], "才刚刚回来") then
            show("\n陆乘风刚交付过任务，冷却 15 秒后再问", "yellow")
            yapu_cooldown(15)
            return 1
        elseif string.match(l[0], "还是先歇歇") then
            show("\n陆乘风拒绝接任务（失败惩罚未过），冷却 40 秒", "yellow")
            yapu_cooldown(40)
            return 1
        elseif string.match(l[0], "桃花岛上的哑仆") or string.match(l[0], "把功夫练好") then
            show("\n当前角色不满足哑仆任务条件，禁用该任务", "red")
            config.jobs["哑仆任务"].active = false
            config.jobs["哑仆任务"].enable = false
            return 1
        elseif string.match(l[0], "先等我回归云庄") then
            show("\n陆乘风已转往书房，前往书房再问", "yellow")
            local rc = go(YAPU_ROOM, "walk")
            if rc ~= 0 then return rc end
            wait(2)
        else
            wait(2)
        end
    end
end

function yapu_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job_p2 ］")
    local job = config.jobs["哑仆任务"]
    if job.begin_time == nil then
        job.begin_time = time.epoch()
    end
    if job.region == nil or job.room_short == nil then
        show("\n哑仆任务目标信息缺失，回到接任务阶段", "yellow")
        config.jobs["哑仆任务"].phase = phase["任务获取"]
        return
    end
    local target_rooms = yapu_parse_target(job)
    if #target_rooms == 0 then
        target_rooms = yapu_find_rooms(job.room_short, job.region_zone)
    end
    if #target_rooms == 0 then
        show(string.format("\n无法在地图定位「%s(%s)」，放弃", tostring(job.room_short), tostring(job.region)), "yellow")
        return yapu_job_p4()
    end
    for round = 1, SEARCH_ROUNDS do
        local candidates = {}
        for _, rid in ipairs(target_rooms) do
            set.append(candidates, rid)
        end
        for _, rid in ipairs(target_rooms) do
            for _, n in ipairs(get_room_id_by_range(4, rid)) do
                if set.has(candidates, n) == false then
                    set.append(candidates, n)
                end
            end
        end
        local reachable = false
        for _, rid in ipairs(candidates) do
            if time.epoch() - job.begin_time > JOB_TIMEOUT then
                show("\n哑仆任务超时，放弃", "yellow")
                return yapu_job_p4()
            end
            local rc = go(rid, "walk")
            if rc == 0 then
                reachable = true
                local ids = find_obj_ids(job.disguise_name)
                if ids[1] ~= nil then
                    for _ = 1, 10 do
                        if jiading_present() == true then break end
                        wait_line("look", 3, nil, nil, "^> $")
                        ids = find_obj_ids(job.disguise_name)
                    end
                    if jiading_present() == true and ids[1] ~= nil then
                        local rc2 = yapu_recognize(ids)
                        if rc2 == "fight" then
                            return yapu_fight_and_bring()
                        elseif rc2 == nil then
                            return -1
                        elseif rc2 == "nojiading" then
                            show("\n家丁不在身边，放弃", "yellow")
                            return yapu_job_p4()
                        elseif rc2 == "nofight" then
                            return yapu_job_p4()
                        end
                    end
                end
            elseif rc < 0 then
                return rc
            end
        end
        if reachable == false then
            show("\n候选房间全部不可达，放弃", "yellow")
            return yapu_job_p4()
        end
        wait(1)
        target_rooms = yapu_parse_target(job)
        if #target_rooms == 0 then
            target_rooms = yapu_find_rooms(job.room_short, job.region_zone)
        end
    end
    show("\n多轮搜索未发现逃奴，放弃", "yellow")
    return yapu_job_p4()
end

function yapu_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job_p3 ］")
    if env.current.id[1] ~= YAPU_ROOM then
        local rc = go(YAPU_ROOM)
        if rc ~= 0 then return rc end
    end
    while true do
        local l = yapu_ask("yapu", "ask " .. lu_id() .. " about yapu",
            "^陆乘风说道：辛苦了！与你同去的家丁已经把那个(\\S+)带了回来。$|" ..
            "^陆乘风说道：.+才刚刚回来，还是请先稍事歇息罢。$|" ..
            "^陆乘风说道：先前的\\S+你还没找到吧？$")
        if l == YAPU_NPC_ABSENT then
            show("\n陆乘风不在，转入放弃流程", "yellow")
            return yapu_job_p4()
        elseif l == nil then
            wait(3)
        elseif string.match(l[0], "辛苦了") then
            show("\n哑仆任务交付成功，获得奖励", "green")
            yapu_clear_target()
            break
        elseif string.match(l[0], "才刚刚回来") then
            wait(12)
        else
            local job = config.jobs["哑仆任务"]
            if job.region ~= nil and job.room_short ~= nil then
                job.phase = phase["任务执行"]
            else
                job.phase = phase["任务获取"]
            end
            return
        end
    end
    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    feed("full")
    config.jobs["哑仆任务"].phase = phase["任务获取"]
    var.job.statistics.result = "成功"
    return 0
end

function yapu_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job_p4 ］")
    if env.current.id[1] ~= YAPU_ROOM then
        local rc = go(YAPU_ROOM, "walk")
        if rc ~= 0 then return rc end
    end
    local ask_cmd = "ask " .. lu_id() .. " about abandon"
    local patterns =
        "^陆乘风说道：算了，你休息一下，这件事我派其他人处理罢。$|" ..
        "^陆乘风说道：才刚刚要你去捉那\\S+，怎麽就要放弃？$|" ..
        "^陆乘风说道：.+说笑了，这\\S+已经被你拿下了，不是吗？$|" ..
        "似乎不懂你是什么意思"
    while true do
        local l = yapu_ask("abandon", ask_cmd, patterns)
        if l == YAPU_NPC_ABSENT then
            show("\n陆乘风不在，无法放弃任务，清理状态并冷却 40 秒", "yellow")
            yapu_clear_target()
            yapu_cooldown(40)
            return 1
        elseif l == nil then
            wait(5)
        elseif string.match(l[0], "算了，你休息一下") then
            show("\n已放弃哑仆任务，冷却 40 秒", "yellow")
            yapu_clear_target()
            yapu_cooldown(40)
            return 1
        elseif string.match(l[0], "怎麽就要放弃") then
            local assigned_at = config.jobs["哑仆任务"].begin_time or time.epoch()
            local elapsed = (time.epoch() - assigned_at) / 1000
            local cd = math.max(5, math.ceil(25 - elapsed))
            show(string.format("\n陆乘风拒绝放弃（任务时限未过），冷却 %d 秒后重试", cd), "yellow")
            yapu_cooldown(cd)
            return 1
        elseif string.match(l[0], "说笑了") then
            config.jobs["哑仆任务"].phase = phase["任务完成"]
            return nil
        elseif string.match(l[0], "似乎不懂你是什么意思") then
            yapu_clear_target()
            config.jobs["哑仆任务"].phase = phase["任务获取"]
            wait(5)
            return nil
        end
    end
end

function yapu_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job ］")
    automation.idle = false
    var.job = var.job or { name = "哑仆任务" }
    var.job.statistics = var.job.statistics or { name = "哑仆任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot
    if config.jobs["哑仆任务"].phase == nil then
        config.jobs["哑仆任务"].phase = phase["任务获取"]
    end
    if config.jobs["哑仆任务"].phase == phase["任务获取"] then
        local rc = yapu_job_p1()
        if rc ~= nil then return yapu_job_return(rc) end
    end
    if config.jobs["哑仆任务"].phase == phase["任务执行"] then
        local rc = yapu_job_p2()
        if rc ~= nil then return yapu_job_return(rc) end
    end
    if config.jobs["哑仆任务"].phase == phase["任务完成"] then
        return yapu_job_return(yapu_job_p3())
    end
    if config.jobs["哑仆任务"].phase == phase["任务放弃"] then
        local rc = yapu_job_p4()
        if rc == nil then return nil end
        return yapu_job_return(rc)
    end
end

function yapu_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yapu_job_return ］参数：rc = " .. tostring(rc))
    if var.job == nil then return rc end
    trigger.delete_group("yapu_fight")
    yapu_reset_fields()
    statistics_append("哑仆任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["哑仆任务"] == nil and
       last ~= nil and last.result == "成功" and last.exp < 10 then
        show("\n哑仆任务成功但经验增加值不足 10，冷却 30 分钟", "yellow")
        yapu_cooldown(1800)
    end
    var.job = nil
    return rc
end

config.jobs["哑仆任务"].func = yapu_job
config.jobs["哑仆任务"].efunc = enable_yapu_job
config.jobs["哑仆任务"].dfunc = disable_yapu_job

show(string.format("%-.40s%-1s", "加载 " .. string.match(debug.getinfo(1).source, "script/(.*lua)$") .. " ..............................", " 成功"), "chartreuse")