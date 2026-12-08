local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务护送"] = 3,
    ["任务完成"] = 4,
    ["任务失败"] = 5,
}

config.jobs["万安寺任务"] = config.jobs["万安寺任务"] or {}

local faction = { "星宿派", "全真教", "少林派", "武当派", "灵鹫宫", "神龙教", "姑苏慕容", "古墓派", "雪山派", "华山派", "丐帮", "峨嵋派", "明教", "大理段家", "桃花岛", "白驼山" }

local home_id = {
    ["白驼山"] = 925,    ["武当派"] = 649,    ["华山派"] = 872,
    ["明教"]   = 556,    ["全真教"] = 722,    ["峨嵋派"] = 399,
    ["丐帮"]   = 1116,   ["少林派"] = 1552,   ["大理段家"] = 177,
    ["星宿派"] = 1444,   ["雪山派"] = 420,    ["桃花岛"] = 1091,
    ["古墓派"] = 1271,   ["灵鹫宫"] = 1450,   ["神龙教"] = 1546,
    ["姑苏慕容"] = 2048,
}

local npc_dest_id = {
    ["大雁塔"] = 2573,
    ["小雁塔"] = 2574,
}

local enemy_cn = nil

if automation.timer["was_cd"] ~= nil then
    config.jobs["万安寺任务"].active = false
    local seconds = math.max(0.001, automation.timer["was_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["was_cd"], seconds)
    automation.timer["was_cd"] = nil
else
    config.jobs["万安寺任务"].active = true
end

if config.jobs["万安寺任务"].phase and config.jobs["万安寺任务"].phase >= 2 then
    config.jobs["万安寺任务"].phase = 1
    config.jobs["万安寺任务"].faction = nil
    config.jobs["万安寺任务"].npc = nil
    config.jobs["万安寺任务"].dest = nil
    config.jobs["万安寺任务"].dest_name = nil
end

function enable_was_job()
    trigger.delete_group("was_job")
    trigger.add("was_enemy_appear", "was_enemy_appear()", "was_job", {Enable=false}, 99, "^(\\S+)大声吼道：(\\S+)你这个臭贼还想跑，乖乖的.+回去。$")
    trigger.add("was_enemy_esc", "was_enemy_esc()", "was_job", {Enable=false}, 99, "^(\\S+)远远对(\\S+)叫道：「\\S+，\\S+在这给你把风，否则你给人乱刀分尸，没人报讯，未免死得太冤。」$")
    trigger.add("was_npc_esc", "was_npc_esc()", "was_job", {Enable=false}, 99, "^(\\S+)被蒙古高手带走了。$") 
    trigger.add("was_enemy_appear_1", "was_enemy_appear()", "was_job", {Enable=false}, 99, "^(\\S+)大声吼道：为虎作伥的汉奸，马上把(\\S+)壮士给放了。$")
    trigger.add("was_npc_esc_1", "was_npc_esc_1()", "was_job", {Enable=false}, 99, "^(\\S+)被迫开始跟随你一起行动。$")
end

function disable_was_job()
    trigger.delete_group("was_job")
end

--触发回调
function was_enemy_appear()
    local target_cn = get_matches(2)
    if target_cn ~= config.jobs["万安寺任务"].npc then
        return
    end
    enemy_cn = get_matches(1)
    send_cmd("set 中断事件")
    var.job.got_enemy  = true
end

function was_enemy_esc()
    if get_matches(1) == enemy_cn then
        enemy_cn = nil
        var.job.fight_count = (var.job.fight_count or 0) + 1
        if var.fight ~= nil then var.fight.stop = 0 end
        var.job.got_enemy = false
    end
end

function was_npc_esc()
    if get_matches(1) ~= config.jobs["万安寺任务"].npc then
        return
    end
    trigger.disable("was_npc_esc")
    var.job.fight_count = 11
    if var.fight ~= nil then var.fight.stop = 0 end
    var.job.got_enemy = false
end

function was_npc_esc_1()
    if get_matches(1) ~= config.jobs["万安寺任务"].npc then
        return
    end
    if var.fight ~= nil then var.fight.stop = 0 end   
end


--===========================================================================
function was_job()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_job ］")
    automation.idle = false
    var.job = var.job or { name = "万安寺任务" }
    var.job.statistics = var.job.statistics or { name = "万安寺任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["万安寺任务"].phase == nil then
        config.jobs["万安寺任务"].phase = phase["任务获取"]
    end

    if config.jobs["万安寺任务"].phase == phase["任务获取"] then
        local rc = was_job_p1()
        if rc ~= nil then return was_job_return(rc) end
    end
    if config.jobs["万安寺任务"].phase == phase["任务执行"] then
        local rc = was_job_p2()
        if rc ~= nil then return was_job_return(rc) end
    end
    if config.jobs["万安寺任务"].phase == phase["任务护送"] then
        local rc = was_job_p3()
        if rc ~= nil then return was_job_return(rc) end
    end
    if config.jobs["万安寺任务"].phase == phase["任务完成"] then
        return was_job_return(was_job_p4())
    end
    if config.jobs["万安寺任务"].phase == phase["任务失败"] then
        return was_job_return(was_job_p5())
    end
end

function was_job_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_job_return ］参数：rc = "..tostring(rc))
    if var.job == nil then return rc end
    trigger.disable_group("was_job")
    config.jobs["万安寺任务"].faction = nil
    config.jobs["万安寺任务"].npc = nil
    config.jobs["万安寺任务"].dest = nil
    config.jobs["万安寺任务"].dest_name = nil
    statistics_append("万安寺任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["万安寺任务"] == nil
        and last ~= nil
        and last.name == "万安寺任务"
        and last.result == "成功" then
        if last.exp < 10 then
            --如果需要刷技能，即一直做万安寺任务，请注释或者删掉下面2行
            config.jobs["万安寺任务"].active = false
            timer.add("was_cd", 1800, "config.jobs['万安寺任务'].active = true", "was_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function was_job_p1() 
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_job_p1 ］")

    local rc = was_go_yuanzhang()
    if rc ~= 0 then return rc end

    if profile.mole > 0 then   --朱元璋
        local l = wait_line("ask zhu yuanzhang about job", 10, nil, nil,
            "^你向朱元璋打听有关「job」的消息。$|"..
            "^这里没有 zhu yuanzhang 这个人。$|"..
            "^(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$")

        if l == false then return -1
        elseif string.match(l[0], "忙着") then
            if l[1] == "你" then run("halt") end
            wait(1)
            return was_job_p1()
        elseif l[0] == "这里没有 zhu yuanzhang 这个人。" then
            config.jobs["万安寺任务"].active = false
            timer.add("was_cd", 180, "config.jobs['万安寺任务'].active = true", "was_job", {Enable=true, OneShot=true})
            config.jobs["万安寺任务"].phase = phase["任务失败"]
            config.jobs["万安寺任务"].faction = nil
            config.jobs["万安寺任务"].npc = nil
            config.jobs["万安寺任务"].dest = nil
            config.jobs["万安寺任务"].dest_name = nil
            if var.job.statistics ~= nil then
                var.job.statistics.result = "失败"
            end
            return 1
        elseif l[0] == "你向朱元璋打听有关「job」的消息。" then
            l = wait_line(nil, 10, nil, nil,
                "^朱元璋说道：目前我等暂时未能救出中原好汉，请\\S+耐心等待。$|"..
                "^朱元璋说道：你重任在肩，还是专心的好。$|"..
                '^朱元璋说道：“我光明圣教竭尽全力，数探万安寺，才由蝙王大人救出(' .. set.concat(faction, '|') .. ')\\S+。”|'.. 
                "^朱元璋说道：贱人乃恶贯满盈之徒，安能轻信！$")

            if l == false then return -1
            elseif string.match(l[0], "竭尽全力") then
                config.jobs["万安寺任务"].faction = l[1]
                if config.jobs["万安寺任务"].faction == "少林派" then
                    return was_job_p5() 
                end
                l = wait_line(nil, 10, nil, nil,
                    "^朱元璋说道：此刻，(\\S+)正藏身于(\\S+)，你快去那里营救。$")
                if l == false then return -1 end
                config.jobs["万安寺任务"].npc = l[1]
                config.jobs["万安寺任务"].dest_name = l[2]
                config.jobs["万安寺任务"].dest = npc_dest_id[l[2]]
                if config.jobs["万安寺任务"].dest == nil then
                    return was_job_p5()
                end
                wait(1)
                config.jobs["万安寺任务"].phase = phase["任务执行"]
                return
            else
                return was_job_p5()
            end
        end  --朱元璋结束
    else
        local l = wait_line("ask zhao yishang about job", 10, nil, nil,
            "^你向赵一伤打听有关「job」的消息。$|"..
            "^这里没有 zhao yishang 这个人。$|"..
            "^(\\S+)(?:正|)忙着呢，你等会儿在问话吧。$")
        if l == false then return -1
        elseif string.match(l[0], "忙着") then
            if l[1] == "你" then run("halt") end
            wait(1)
            return was_job_p1()
        elseif l[0] == "这里没有 zhao yishang 这个人。" then
            config.jobs["万安寺任务"].active = false
            timer.add("was_cd", 180, "config.jobs['万安寺任务'].active = true", "was_job", {Enable=true, OneShot=true})
            config.jobs["万安寺任务"].phase = phase["任务失败"]
            config.jobs["万安寺任务"].faction = nil
            config.jobs["万安寺任务"].npc = nil
            config.jobs["万安寺任务"].dest = nil
            config.jobs["万安寺任务"].dest_name = nil
            if var.job.statistics ~= nil then
                var.job.statistics.result = "失败"
            end
            return 1
        elseif l[0] == "你向赵一伤打听有关「job」的消息。" then
            l = wait_line(nil, 10, nil, nil,
                "^赵一伤说道：你重任在肩，还是专心的好。$|"..
                "^赵一伤说道：当下没有值得捉拿的中原逆贼，在下已经加紧派人打探情报，请\\S+耐心等待。$|"..
                '^赵一伤说道：“前不久探子传来消息，(' .. set.concat(faction, '|') .. ')(\\S+)正在.*附近。”$|'.. 
                "^赵一伤说道：\\S+乃中原大侠，不知可否愿意前往万安寺共商大计？$")
            
            if l == false then return -1
            elseif string.match(l[0], "探子传来消息") then
                config.jobs["万安寺任务"].faction = l[1]
                if config.jobs["万安寺任务"].faction == "灵鹫宫" then
                    return was_job_p5() 
                end
                config.jobs["万安寺任务"].npc = l[2]
                config.jobs["万安寺任务"].dest = home_id[l[1]]
                show("\n【万安寺】任务人物：".. l[2].."，门派：".. l[1].."，前往："..home_id[l[1]], "red")
                wait(1)
                config.jobs["万安寺任务"].phase = phase["任务执行"]
                var.job.found = 0
                return
            else
                return was_job_p5()
            end
        end --赵一伤结束
    end
end

-- ============ Phase 2: 找人 ============
function was_job_p2()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_job_p2 ］")
    var.job.npc_name = config.jobs["万安寺任务"].npc
    var.job.npc_faction = config.jobs["万安寺任务"].faction
    var.job.npc_id = nil

    if config.jobs["万安寺任务"].phase > phase["任务执行"] then
        return was_job()
    end
    if profile.mole > 0 then   --朱元璋（正派）
        local rc = was_go(config.jobs["万安寺任务"].dest)
        if rc ~= 0 then return rc end

        local l = wait_line("look", 10, nil, nil, "^\\s+(\\S+)高手\\s+(\\S+)\\((.+)\\)$")
        if l == false then return -1
        elseif l[1] ~= config.jobs["万安寺任务"].faction or l[2] ~= config.jobs["万安寺任务"].npc then
            show("NPC 不匹配: "..(l[1] or "").." "..(l[2] or ""), "red")
            config.jobs["万安寺任务"].phase = phase["任务失败"]
            return was_job_p5()
        end
        var.job.npc_id = string.lower(l[3])

        while true do
            l = wait_line("yun lifeheal "..var.job.npc_id, 120, nil, nil, "^你真气运行一个周天，将真气还合丹田，站起身来。$|"..
                                                                          "^对方并未受到内伤。$|"..
                                                                          "^你吐气纳息，硬生生地将内息压了下去，缓缓站了起来。$")
            if l == false then
                return -1
            elseif l[0] == "你真气运行一个周天，将真气还合丹田，站起身来。" or l[0] == "对方并未受到内伤。" then
                l = wait_line("ask "..var.job.npc_id.." about home", 10, nil, nil, "^(\\S+)说道：请将我送到(\\S+)。$")
                if l == false then
                    return -1
                elseif l[1] == config.jobs["万安寺任务"].npc then
                    break
                else
                    config.jobs["万安寺任务"].phase = phase["任务失败"]
                    return was_job_p5()
                end
            elseif l[0] == "你吐气纳息，硬生生地将内息压了下去，缓缓站了起来。" then
                if wait_no_busy("halt") == 0 then
                    wait(1)
                end
            end
        end
        send_cmd("ask "..var.job.npc_id.." about 护送")
        wait(2)
        config.jobs["万安寺任务"].phase = phase["任务护送"]
        return
    else   --邪派（赵一伤）
        local rooms = get_room_id_by_tag("nojob", get_room_id_by_range(3, config.jobs["万安寺任务"].dest), "exclude")
        local pattern = "^\\s*(?:\\S+ )*"..var.job.npc_name.."\\((.+)\\)$"
        for _, room in ipairs(rooms) do
            local rc = go(room)
            if rc < 0 then
                return rc
            elseif rc ~= 0 then
                show("跳过房间 "..room, "red")
            else
                for _, obj in ipairs(env.current.objs) do
                    local id_match = regex.match("  "..obj, pattern)
                    if id_match then
                        var.job.npc_id = string.lower(id_match[1])
                        show("找到 "..var.job.npc_name.." ID: "..var.job.npc_id, "red")
                        send_cmd("follow " .. var.job.npc_id)
                        -- 调用 was_xiepai_fight，成功则返回，失败继续搜索
                        local success = was_xiepai_fight()
                        if success then
                            return
                        else
                            var.job.npc_id = nil
                        end
                    end
                end
            end
        end
        -- 所有房间搜索完毕未成功
        var.job.found = (var.job.found or 0) + 1
        if var.job.found > 2 then return was_job_p5() end
        wait(1)
        config.jobs["万安寺任务"].phase = phase["任务执行"]
        return
    end
end

-- 邪派战斗询问归顺（已处理离开情况）
function was_xiepai_fight()
    trigger.enable("was_npc_esc_1")
    local l = wait_line("look;ask " .. var.job.npc_id .. " about 归顺", 10, nil, nil,
        "^你向(\\S+)打听有关「归顺」的消息。$|"..
        "^这里没有 .+ 这个人。$")
    if l == false then 
        trigger.disable("was_npc_esc_1")
        return false
    end
    if string.match(l[0], "这里没有") then
        trigger.disable("was_npc_esc_1")
        show("NPC "..var.job.npc_name.." 已离开，重新搜索", "yellow")
        run("look")
        return false
    end
    -- 成功询问
    if var.job.npc_name == l[1] then
        local fc = fight()
        if fc == 0 then 
            wait_no_busy("halt")
            recover(config.job_nl)
        else
            trigger.disable("was_npc_esc_1")
            return false
        end
    else
        trigger.disable("was_npc_esc_1")
        return false
    end
    wait(2)
    trigger.disable("was_npc_esc_1")
    config.jobs["万安寺任务"].phase = phase["任务护送"]
    return true
end

-- ============ Phase 3: 护送 + 战斗 ============
function was_job_p3()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ was_job_p3 ］")

    local home = nil
    var.job.got_enemy = false
    var.job.fight_count = 0
    --trigger.enable("was_enemy_appear")
    trigger.enable("was_enemy_esc")
    --trigger.enable("was_npc_esc")
    
    if profile.mole > 0 then
        trigger.enable("was_enemy_appear")
        trigger.enable("was_npc_esc")                                     --只有正派才开，邪派NPC不会被抓走！~
        home = home_id[config.jobs["万安寺任务"].faction]
    else
        trigger.enable("was_enemy_appear_1")
        home = 2580
    end
    if home == nil then
        config.jobs["万安寺任务"].phase = phase["任务失败"]
        return was_job_p5()
    end
    local rc = was_go(home)
    if rc ~= 0 then
        if var.job.got_enemy then
            local fc = fight()
            if fc == 0 then wait_no_busy("halt") end
            rc = was_go(home)
        end
        if rc ~= 0 then return rc end
    end

    if profile.mole > 0 then
        var.job.fight_numall = 5
    else
        var.job.fight_numall = 10
    end
    local timeout = false
    for _ = var.job.fight_count + 1, var.job.fight_numall do
        automation.idle = false
        local tries = 0
        while true do
            if var.job.got_enemy then break end
            tries = tries + 1
            if tries >= 60 then timeout = true; break end
            send_cmd("d")
            wait(0.3)
            if var.job.got_enemy then break end
        end
        if timeout then break end
        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end
    end
    trigger.disable("was_enemy_appear")
    trigger.disable("was_enemy_esc")
    trigger.disable("was_npc_esc")
    trigger.disable("was_enemy_appear_1")

    rc = was_go(home)
    if rc ~= 0 then
        config.jobs["万安寺任务"].phase = phase["任务失败"]
        return
    end

    -- 提取公共等待逻辑，增加尝试次数限制
    local attempts = 0   -- 新增：连续尝试计数器
    local function wait_for_event(pattern)
        while true do
            attempts = attempts + 1   -- 每次循环递增
            if attempts >= 10 then    -- 连续 10 次未成功，判定失败
                config.jobs["万安寺任务"].phase = phase["任务失败"]
                return
            end

            local l = wait_line("jiaojie", 5, nil, nil, pattern)
            if l == false or l[0] == "什么?" then
                config.jobs["万安寺任务"].phase = phase["任务失败"]
                return
            elseif string.match(l[0], "在你屁股上踢了一脚，将你踢得几个斤斗翻将出去") then
                if one_step() < 0 then
                    return -1
                end
                wait(1)
                local rc = was_go(home)
                if rc ~= 0 then
                    if var.job.got_enemy then
                        local fc = fight()
                        if fc == 0 then
                            wait_no_busy("halt")
                        end
                        rc = was_go(home)
                    end
                    if rc ~= 0 then
                        return rc
                    end
                end
                -- 继续循环，attempts 已递增，不影响计数
            elseif l[1] == config.jobs["万安寺任务"].npc then
                config.jobs["万安寺任务"].phase = phase["任务完成"]
                return was_job_p4()
            end
            -- 其他情况（匹配到不关心的行）继续循环，attempts 继续递增
        end
    end

    -- 根据 profile.mole 选择模式，并返回处理结果
    if profile.mole > 0 then
        return wait_for_event("^(\\S+)回门派了。$|" ..
                             "^什么\\?$|" ..
                             "^\\S+在你屁股上踢了一脚，将你踢得几个斤斗翻将出去，砰的一声，撞在墙上。$")
    else
        return wait_for_event("^(\\S+)被.+?押进了万安寺。$|" ..
                             "^什么\\?$|" ..
                             "^\\S+在你屁股上踢了一脚，将你踢得几个斤斗翻将出去，砰的一声，撞在墙上。$")
    end
    config.jobs["万安寺任务"].phase = phase["任务失败"]
    return
end

-- ============ Phase 4: 任务完成 ============
function was_job_p4()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_job_p4 ］")
    if profile.mole > 0 then
        -- 修改：判断 rc ~= 0
        local rc = was_go_yuanzhang()
        if rc ~= 0 then return rc end

        local l = wait_line("ask zhu yuanzhang about 岳家枪法", 10, nil, nil, "^你向朱元璋打听有关「岳家枪法」的消息。$")
        if l == false then return -1 end
    end

    if recover(config.job_nl) < 0 then return -1 end
    if run_score() < 0 then return -1 end
    jia_min()
    config.jobs["万安寺任务"].phase = phase["任务获取"]
    config.jobs["万安寺任务"].npc = nil
    config.jobs["万安寺任务"].dest = nil
    config.jobs["万安寺任务"].faction = nil
    var.job.statistics.result = "成功"
    return 0
end

-- ============ Phase 5: 任务失败 ============
function was_job_p5()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ was_job_p5 ］")
    -- 修改：判断 rc ~= 0
    local rc = was_go_yuanzhang()
    if rc ~= 0 then return rc end
    local l = nil
    jia_min()
    if profile.mole > 0 then
        l = wait_line("ask zhu yuanzhang about 放弃", 10, nil, nil, "^你向朱元璋打听有关「放弃」的消息。$")
    else 
        l = wait_line("ask zhao yishang about 放弃", 10, nil, nil, "^你向赵一伤打听有关「放弃」的消息。$")
    end
    if l == false then return -1 end
    config.jobs["万安寺任务"].active = false
    timer.add("was_cd", 60, "config.jobs['万安寺任务'].active = true", "was_job", {Enable=true, OneShot=true})
    config.jobs["万安寺任务"].phase = phase["任务获取"]
    config.jobs["万安寺任务"].npc = nil
    config.jobs["万安寺任务"].dest = nil
    config.jobs["万安寺任务"].faction = nil
    if var.job.statistics ~= nil then
        var.job.statistics.result = "失败"
    end
    return 1
end

-- ============ 辅助函数 ============
-- 修改：返回 0 表示成功，非0表示失败，与 go 保持一致
function was_go_yuanzhang()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_go_yuanzhang ］")
    local dst
    if profile.mole > 0 then
        dst = 2582   -- 朱元璋
    else
        dst = 2836   -- 赵一伤
    end
    if env.current.id[1] ~= dst then
        local rc = go(dst, "flyto")
        if rc ~= 0 then return rc end
    end
    return 0   -- 已在目标或移动成功
end

function was_go(dst)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ was_go ］参数：dst = "..tostring(dst))
    if env.current.id[1] ~= dst then
        return go(dst, "walk")   -- 直接返回 go 的返回值（0成功，负数失败，1特殊状态）
    else
        return 0                 -- 已在目标，视为成功，返回 0
    end
end

config.jobs["万安寺任务"].func = was_job
config.jobs["万安寺任务"].efunc = enable_was_job
config.jobs["万安寺任务"].dfunc = disable_was_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")