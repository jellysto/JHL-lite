trigger.add("fight_snake", "fight_stop(1)", "fight", {Enable=false}, nil, "^忽然一阵腥风袭来，一条巨蟒从身旁大树上悬下，把你卷走了。$")
trigger.add("fight_danger", "fight_stop()", "fight", {Enable=false}, nil, "^\\( 你(?:已经一副头重脚轻的模样，正在勉力支撑著不倒下去|已经陷入半昏迷状态，随时都可能摔倒晕去|受伤过重，已经有如风中残烛，随时都可能断气)。 \\)$")
trigger.add("fight_faint", "fight_stop(2)", "fight", {Enable=false}, nil, "^你的眼前一黑，接著什么也不知道了....$")
trigger.add("fight_idle", "fight_idle()", "fight", {Enable=false}, nil, "^\\S+只能对战斗中的对手使用。$|^\\S+只有在战斗中才能使用。$|^\\S+只能在战斗中对对手使用。$|^\\S+只能在战斗中使用。$|^\\S+只能在战斗中用。$|^你不在战斗中。$|^你必须在战斗中才能使用。$|^只有在战斗中才能使用。$|^不在战斗中，如何横扫天下？$|^你不在战斗，如何破阵。$")
trigger.add("fight_lost_weapon", "fight_lost_weapon(get_matches(1) or get_matches(2))", "fight", {Enable=false}, 99, "^你只觉得手中(\\S+)把持不定，脱手飞出！$|^只听见「啪」地一声，你手中的(\\S+)已经断为两截！$|^「铮」地一声轻响，你手中的(\\S+)已被\\S+削成两截。$")

function unwield()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ unwield ］")
    if wait_line("unwield all;set 卸除武器", 30, {Gag=true}, nil, "^你目前还没有任何为 卸除武器 的变量设定。$", "^> $") == false then
        return -1
    end
    carryon.wield = {"", ""}
    return 0
end

function wield(weapon)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wield ］参数：weapon = "..table.tostring(weapon))
    var.wield = var.wield or { weapon = weapon, lun_num = 5, personal_weapon = "" }
    if carryon.wield[1] ~= weapon[1] and carryon.wield[1] ~= "" then
        if unwield() < 0  then
            return wield_return(-1)
        end
    end
    if carryon.wield[2] ~= weapon[2] and carryon.wield[2] ~= "" then
        if unwield() < 0  then
            return wield_return(-1)
        end
    end
    if carryon.weapon.name ~= "" then
        var.wield.personal_weapon = "^"..carryon.weapon.wield.."$|"
    end
    local rc = wield_position(1)
    if rc ~= nil then
        return wield_return(rc)
    end
    rc = wield_position(2)
    if rc ~= nil then
        return wield_return(rc)
    end
    return wield_return(0)
end

function wield_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wield_return ］参数：rc = "..tostring(rc))
    if var.wield == nil then
        return rc
    end
    var.wield = nil
--    wait(0.1)
    return rc
end

function wield_position(pos)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wield_position ］参数：pos = "..tostring(pos))
    if var.wield.weapon[1] == "" then
        return
    end
    if carryon.wield[pos] == var.wield.weapon[pos] then
        return
    end
    if is_own(var.wield.weapon[pos]) ~= true then
        if var.job ~= nil then
            if items[var.wield.weapon[pos]].spare ~= nil then
                var.job.weapon = var.job.weapon or table.copy(var.wield.weapon)
                var.job.weapon_ori = var.wield.weapon
                var.wield.weapon[pos] = items[var.wield.weapon[pos]].spare
                return wield(var.wield.weapon)
            end
            if pos == 2 then
                var.job.weapon = var.job.weapon or table.copy(var.wield.weapon)
                var.job.weapon_ori = var.wield.weapon
                var.wield.weapon[pos] = ""
                return wield(var.wield.weapon)
            end
        end
        show("dbg1")
        printf(var.wield.weapon[pos])
        printf(carryon.inventory)
        return 1
    end
    local wid
    if var.wield.weapon[1] == var.wield.weapon[2] then
        if pos == 2 then
            if carryon.inventory[var.wield.weapon[pos]].count < 2 then
                show("dbg2")
                printf(var.wield.weapon[pos])
                printf(carryon.inventory)
                return 1
            end
            wid = carryon.inventory[var.wield.weapon[pos]].id.." "..carryon.inventory[var.wield.weapon[pos]].seq[2]
        end
    end
    if wid == nil then
        wid = carryon.inventory[var.wield.weapon[pos]].id.." "..carryon.inventory[var.wield.weapon[pos]].seq[1]
    end
    if string.match(wid, "lun") then
        if carryon.inventory[var.wield.weapon[pos]].count > var.wield.lun_num then
            if drop({[var.wield.weapon[pos]] = carryon.inventory[var.wield.weapon[pos]].count - var.wield.lun_num}) < 0 then
                return -1
            end
        end
    end
    local l = wait_line("wield "..wid..";set 装备武器",
                        30, nil, 10,
                        "^你正忙着呢。$|"..
                        "^你现在正忙着呢。$|"..
                        "^你身上没有这样东西。$|"..
                        "^你使不了那么多法轮。$|"..
                        "^你已经装备著了。$|"..
                        "^你必须空出一只手来使用武器。$|"..
                        "^你必须先放下你目前装备的武器。$|"..
                        "^你目前还没有任何为 装备武器 的变量设定。$")
    if l == false then
        return -1
    elseif l[0] == "你正忙着呢。" or l[0] == "你现在正忙着呢。" then
        if wait_no_busy("halt") < 0  then
            wait(0.1)
            return -1
        end
    elseif l[0] == "你身上没有这样东西。" then
        if run_i() < 0 then
            return -1
        end
    elseif l[0] == "你使不了那么多法轮。" then
        carryon.wield[pos] = var.wield.weapon[pos]
        return nil   -- 直接返回，不再递归
    elseif string.match(l[0], "你必须") or string.match(l[0], "你已经装备") then
        if unwield() < 0  then
            return -1
        end
        return wield(var.wield.weapon)
    else
        if wait_line(nil, 30, nil, nil, "^> $") == false then
            return -1
        end
        carryon.wield[pos] = var.wield.weapon[pos]
        return
    end
    return wield_position(pos)
end

function process_killer()
    return false
end

function fight_job_config(job)
    if config.fight == nil or config.fight["通用"] == nil then
        return nil
    end
    if type(job) ~= "string" or config.fight[job] == nil then
        show("警告: 战斗配置缺少「"..tostring(job).."」，改用通用配置", "yellow")
        return "通用"
    end
    return job
end

function fight()  -- 0 成功， 1 未知， 2 失败， 3 普攻
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ fight ］")
    var.fight = var.fight or { idle = 0, refresh = false }
    var.fight.job = var.fight.job or config.jobs[global.jid or 0] or "通用"
    local job = fight_job_config(var.fight.job)
    if job == nil then
        show("错误: 缺少通用战斗配置，无法战斗", "red")
        return fight_return(2)
    end
    var.fight.job = job
    trigger.enable_group("fight")
    if prepare_skills() < 0 then
        return -1
    end
    if run_hp() < 0 then
        return fight_return(-1)
    end
    var.fight.refresh = false
    if state.qx < state.qx_max and
       state.qx / state.qx_max < 0.7 then
        if state.nl >= 20 then
            var.fight.refresh = true
            run("yun recover")
        else
            return fight_return(2)
        end
    end
    if state.jl / state.jl_max < 0.7 then
        if state.nl >= 20 then
            var.fight.refresh = true
            run("yun refresh")
        else
            return fight_return(2)
        end
    end
    if var.fight.refresh == true then
        if run_hp() < 0 then
            return fight_return(-1)
        end
    end
    if state.qx / state.qx_max < 0.5 then
        return fight_return(2)
    end
    if state.jl / state.jl_max < 0.3 then
        return fight_return(2)
    end
    if (var.fight.stop or 3) < 3 then
        return fight_return(var.fight.stop)
    end
    if prepare_skills() < 0 then
        return fight_return(-1)
    end
    if var.wield == nil then
        local rc = wield(config.fight[job].weapon or config.fight["通用"].weapon)
        if rc < 0 then
            return fight_return(-1)
        elseif rc == 1 then
            return fight_return(2)
        end
    end
    if (var.fight.stop  or 0) < 3 then
        if state.nl <= profile.power * 7 and state.power > 0 then
            run("jiali none")
        elseif state.nl > profile.power * 7 and 
               (config.fight[job].power or config.fight["通用"].power) ~= "none" then
            if state.power == 0 then
                run("jiali "..(config.fight[job].power or config.fight["通用"].power))
            end
        end
        if state.jl <= profile.energy * 7 and state.energy > 1 then
            run("jiajin 1")
        elseif state.jl > profile.energy * 7 and 
               (config.fight[job].energy or config.fight["通用"].energy) ~= 1 then
            if state.energy == 1 then
                run("jiajin "..(config.fight[job].energy or config.fight["通用"].energy))
            end
        end
        trigger.enable("fight_idle")
        run(set.concat((config.fight[job].yuns or config.fight["通用"].yuns), ";")..";"..set.concat((config.fight[job].performs or config.fight["通用"].performs), ";"))
    end
    wait_line(nil,
              2, nil, 100,
              "^"..((var.job or {}).enemy_name or "\\S+").."倒在地上，挣扎了几下就死了。$|"..
              "^"..((var.job or {}).enemy_name or "\\S+").."急急忙忙地离开了。$|"..
              "^你只觉得手中\\S+把持不定，脱手飞出！$|"..
              "^只听见「啪」地一声，你手中的\\S+已经断为两截！$|"..
              "^「铮」地一声轻响，你手中的\\S+已被\\S+削成两截。$|"..
              "^你目前还没有任何为 中断事件 的变量设定。$")
    return fight()
end

function fight_return(rc)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ fight_return ］参数：rc = "..tostring(rc))
    if var.fight == nil then
        return rc
    end
    var.fight = nil
    trigger.disable_group("fight")
    if rc < 2 then
        if state.buff["riyue-lun_dazhuan"] ~= nil then
            wait_line(nil,
                      3, nil, 100,
                      "^\\S+在你身旁绕了个圈子，你伸手一招，那飞行中的\\S+便重新飞回你的手中！$")
            state.buff["riyue-lun_dazhuan"] = nil
        elseif state.buff["hunyuan-yiqi_luohan"] ~= nil then
            wait_line(nil,
                      3, nil, 100,
                      "^你双掌合十作揖，脸上依然笑容可掬，缓缓收回了罗汉伏魔功。$")
            state.buff["hunyuan-yiqi_luohan"] = nil
        elseif state.buff["ranmu-dao_xianfo"] ~= nil then
            wait_line(nil,
                      3, nil, 100,
                      "^你向后一跃，收回燃木刀法，说道：阿弥陀佛，善哉，善哉。$")
            state.buff["ranmu-dao_xianfo"] = nil
        elseif state.buff["yuxiao-jian_jianzhi"] ~= nil then
            wait_line(nil,
                      3, nil, 100,
                      "^你见战局已毕，便即收起了剑指相配的功法。$")
            state.buff["yuxiao-jian_jianzhi"] = nil        
        end
    end
    return rc
end

function fight_lost_weapon(weapon)
    for k,v in ipairs(carryon.wield) do
        if v ~= "" and items[v] ~= nil and items[v].name == weapon then
            weapon = v
            carryon.wield[k] = ""
            break
        end
    end
    if items[weapon] == nil then
        fight_stop(2)
        return
    end
    if carryon.inventory[weapon] == nil then
        fight_stop(2)
        return
    end
    local cnt = (carryon.inventory[weapon].count or 0) - 1
    if weapon == "金轮:jin lun" or
       weapon == "法轮:fa lun" or
       weapon == "铜轮:fa lun" then
        cnt = 0
    end
    if cnt <= 0 then
        carryon.inventory[weapon] = nil
    else
        carryon.inventory[weapon].count = cnt
    end
end

function fight_stop(rc)
    var.fight.stop = rc or var.fight.stop
    run("set 中断事件")
end

function fight_idle()
    show("dbg fight idle")
--  printf(var.fight)
    if var.fight.idle > 3 then
        trigger.disable("fight_idle")
        fight_stop(0)
    else
        var.fight.idle = var.fight.idle + 1
    end
end