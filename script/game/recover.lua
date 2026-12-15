function yun_regenerate(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_regenerate ］参数：layer = "..tostring(layer))
    if (layer or 0) > 50 then
        return yun_regenerate_return(-1)
    end
    if var.yun_regenerate == nil then
        var.yun_regenerate = { layer = 0 }
    else
        if var.yun_regenerate.layer + 1 ~= (layer or 0) then
            return yun_regenerate_return(1, "重复循环")
        end
        var.yun_regenerate.layer = var.yun_regenerate.layer + 1
    end
    local l,rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
    else
        l = wait_line("yun regenerate",
                      30, nil, 10,
                      "^你现在精神饱满。$|"..
                      "^你深深吸了几口气，精神看起来好多了。$|"..
                      "^你的内力不够。$|"..
                      "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                      "^你正要有所动作，突然身旁有人将你一拍：好好看比武，别乱动！$|"..
                      "^这里是武当弟子讲玄清谈之处，不是给你练功的。$")
        if l == false then
            return yun_regenerate_return(-1)
        elseif l[0] == "你深深吸了几口气，精神看起来好多了。" or 
               l[0] == "你现在精神饱满。" then
            if run_hp() < 0 then
                return yun_regenerate_return(-1)
            end
            return yun_regenerate_return(0)
        elseif l[0] == "你的内力不够。" then
            if run_hp() < 0 then
                return yun_regenerate_return(-1)
            end
            rc = dazuo()
            if rc < 0 then
                return yun_regenerate_return(-1)
            elseif rc == 1 then
                rc = wait_recover()
                if rc < 0 then
                    return yun_regenerate_return(-1)
                elseif rc == 1 then
                    rc,msg = feed()
                    if rc ~= 0 then
                        return yun_regenerate_return(rc, msg)
                    end
                else
                    return yun_regenerate_return(0)
                end
            else
                return yun_regenerate((layer or 0)+1)
            end
        elseif l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
            wait(0.1)
        else
            if wait_line("look", 30, nil, 10, "^\\S+\\s+- ", "^> $") then
                return yun_regenerate_return(-1)
            end
        end
    end
    return yun_regenerate_return(yun_regenerate((layer or 0)+1))
end

function yun_regenerate_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_regenerate_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_regenerate == nil then
        return rc,msg
    end
    var.yun_regenerate = nil
    return rc,msg
end

function yun_recover(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_recover ］参数：layer = "..tostring(layer))
    if var.yun_recover == nil then
        var.yun_recover = { layer = 0 }
    else
        if var.yun_recover.layer + 1 ~= (layer or 0) then
            return yun_recover_return(1, "重复循环")
        end
        var.yun_recover.layer = var.yun_recover.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_recover_return(-1, "恢复次数过多")
    end
    local l,rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return yun_recover_return(rc, msg)
        end
    else
        l = wait_line("yun recover",
                      30, nil, 10,
                      "^你现在气力充沛。$|"..
                      "^你深深吸了几口气，脸色看起来好多了。$|"..
                      "^你的内力不够。$|"..
                      "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                      "^你正要有所动作，突然身旁有人将你一拍：好好看比武，别乱动！$|"..
                      "^这里是武当弟子讲玄清谈之处，不是给你练功的。$")
        if l == false then
            return yun_recover_return(-1)
        end
        if l[0] == "你深深吸了几口气，脸色看起来好多了。" or 
           l[0] == "你现在气力充沛。" then
            if run_hp() < 0 then
                return yun_recover_return(-1)
            end
            return yun_recover_return(0)
        elseif l[0] == "你的内力不够。" then
            if run_hp() < 0 then
                return yun_recover_return(-1)
            end
            rc = dazuo()
            if rc < 0 then
                return yun_recover_return(-1)
            elseif rc == 1 then
                rc = wait_recover()
                if rc < 0 then
                    return yun_recover_return(-1)
                elseif rc == 1 then
                    rc,msg = feed()
                    if rc ~= 0 then
                        return yun_recover_return(rc, msg)
                    end
                else
                    return yun_recover_return(0)
                end
            else
                return yun_recover((layer or 0)+1)
            end
        end
        if l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
            wait(0.1)
        else
            if wait_line("look", 30, nil, 10, "^\\S+\\s+- ", "^> $") then
                return yun_recover_return(-1)
            end
        end
    end
    return yun_recover_return(yun_recover((layer or 0)+1))
end

function yun_recover_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_recover_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_recover == nil then
        return rc,msg
    end
    var.yun_recover = nil
    return rc,msg
end

function yun_refresh(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_refresh ］参数：layer = "..tostring(layer))
    if var.yun_refresh == nil then
        var.yun_refresh = { layer = 0 }
    else
        if var.yun_refresh.layer + 1 ~= (layer or 0) then
            return yun_refresh_return(1, "重复循环")
        end
        var.yun_refresh.layer = var.yun_refresh.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_refresh_return(-1, "恢复次数过多")
    end
    local l,rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return yun_refresh_return(rc, msg)
        end
    else
        l = wait_line("yun refresh",
                      30, nil, 10,
                      "^你现在精力充沛。$|"..
                      "^你伸了伸腰，长长地吸了口气。$|"..
                      "^你的内力不够。$|"..
                      "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                      "^你正要有所动作，突然身旁有人将你一拍：好好看比武，别乱动！$|"..
                      "^这里是武当弟子讲玄清谈之处，不是给你练功的。$")
        if l == false then
            return yun_refresh_return(-1)
        end
        if l[0] == "你伸了伸腰，长长地吸了口气。" or 
           l[0] == "你现在精力充沛。" then
            if run_hp() < 0 then
                return yun_refresh_return(-1)
            end
            return yun_refresh_return(0)
        elseif l[0] == "你的内力不够。" then
            if run_hp() < 0 then
                return yun_refresh_return(-1)
            end
            rc = dazuo()
            if rc < 0 then
                return yun_refresh_return(-1)
            elseif rc == 1 then
                rc = wait_recover()
                if rc < 0 then
                    return yun_refresh_return(-1)
                elseif rc == 1 then
                    rc,msg = feed()
                    if rc ~= 0 then
                        return yun_refresh_return(rc, msg)
                    end
                else
                    return yun_refresh_return(0)
                end
            else
                return yun_refresh((layer or 0)+1)
            end
        end
        if l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
            wait(0.1)
        else
            if wait_line("look", 30, nil, 10, "^\\S+\\s+- ", "^> $") then
                return yun_refresh_return(-1)
            end
        end
    end
    return yun_refresh_return(yun_refresh((layer or 0)+1))
end

function yun_refresh_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_refresh_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_refresh == nil then
        return rc,msg
    end
    var.yun_refresh = nil
    return rc,msg
end

function wait_recover(layer)
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wait_recover ］参数：")
    layer = layer or 0
    var.wait_recover = var.wait_recover or { layer = layer }
    if layer > 50 then
        return wait_recover_return(-1)
    end
    if state.food * state.drink == 0 then
        return wait_recover_return(1,"缺少饮食")
    end
    local base_js,base_jl,base_qx,base_nl = state.js,state.jl,state.qx,state.nl
    wait(0.1)
    if run_hp() < 0 then
        return wait_recover_return(-1)
    end
    if state.js > base_js then
        return wait_recover_return(0)
    end
    if state.jl > base_jl then
        return wait_recover_return(0)
    end
    if state.qx > base_qx then
        return wait_recover_return(0)
    end
    if state.nl > base_nl then
        return wait_recover_return(0)
    end
    if state.js >= state.js_max and
       state.jl >= state.jl_max and
       state.qx >= state.qx_max and
       state.nl >= state.nl_max then
        return wait_recover_return(0)
    end
    return wait_recover_return(wait_recover(layer+1))
end

function wait_recover_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wait_recover_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.wait_recover == nil then
        return rc,msg
    end
    var.wait_recover = nil
    return rc,msg
end

function yun_jiexue(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_jiexue ］参数：layer = "..tostring(layer))
    if var.yun_jiexue == nil then
        var.yun_jiexue = { layer = 0 }
    else
        if var.yun_jiexue.layer + 1 ~= (layer or 0) then
            return yun_jiexue_return(1, "重复循环")
        end
        var.yun_jiexue.layer = var.yun_jiexue.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_jiexue_return(-1, "解穴次数过多")
    end
    if var.fight ~= nil then
        return yun_jiexue_return(1, "治疗失败")
    end
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        local rc,msg = one_step()
        if rc ~= 0 then
            return yun_jiexue_return(rc,msg)
        end
        return yun_jiexue_return(yun_jiexue((layer or 0)+1))
    end
    return yun_jiexue_return(yun_jiexue_exec())
end

function yun_jiexue_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_jiexue_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_jiexue == nil then
        return rc,msg
    end
    var.yun_jiexue = nil
    return rc,msg
end

function yun_jiexue_exec()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_jiexue_exec ］")
    -- 超时重试：120 秒无响应则脱忙、刷新状态后重试，最多 3 次（防网络断线长时间等待）
    local l = false
    for retry = 1, 3 do
        l = wait_line("yun jiexue",
                        120, {StopEval=true}, 10,
                        "^你运功良久，终于解开了所有行气受阻的经脉窍穴。$|"..
                        "^你并未被封住穴道。$|"..
                        "^你无法在战斗中专心解穴。$|"..
                        "^你现在正忙着呢。$|"..
                        "^你正忙着呢。$|"..
                        "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                        "^\\( 你多处窍穴被封，行气线路受阻。\\)$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$")
        if l ~= false then break end
        if retry == 3 then break end   -- 第 3 次仍无响应，直接放弃，不再脱忙/刷新
        -- 超时：先刷新看门狗心跳，再脱忙、刷新气血精神，然后重试
        automation.idle = false
        local wrc = wait_no_busy("halt")
        if wrc < 0 then
            return -1
        elseif wrc == 1 then
            return 1, "中断事件"
        end
        if run_hp() < 0 then return -1 end
        show("yun jiexue 超时，第 " .. retry .. "/3 次重试", "yellow")
    end
    
    if l == false then
        return -1
    elseif l[0] == "你并未被封住穴道。" then
            return 0
    elseif l[0] == "你无法在战斗中专心解穴。" then
        if break_event() == true then
            return 1,"中断事件"
        end
        if wait_no_fight() < 0 then
            return -1
        end
        if break_event() == true then
            return 1,"中断事件"
        end
    elseif l[0] == "你现在正忙着呢。" or 
           l[0] == "你正忙着呢。" or 
           l[0] == "( 你多处窍穴被封，行气线路受阻。)" or 
           l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
        local rc = wait_no_busy("halt")
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1,"中断事件"
        end
    elseif l[0] == "你目前还没有任何为 中断事件 的变量设定。" then
        return 1,"中断事件"
    end
    return yun_jiexue_exec()
end

function yun_bidu(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_bidu ］参数：layer = "..tostring(layer))
    if var.yun_bidu == nil then
        var.yun_bidu = { layer = 0, base = 50 }
    else
        if var.yun_bidu.layer + 1 ~= (layer or 0) then
            return yun_bidu_return(1, "重复循环")
        end
        var.yun_bidu.layer = var.yun_bidu.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_bidu_return(-1, "逼毒次数过多")
    end
    if var.fight ~= nil then
        return yun_bidu_return(1, "治疗失败")
    end
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        local rc,msg = one_step()
        if rc ~= 0 then
            return yun_bidu_return(rc,msg)
        end
        return yun_bidu_return(yun_bidu((layer or 0)+1))
    end
    return yun_bidu_return(yun_bidu_exec())
end

function yun_bidu_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_bidu_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_bidu == nil then
        return rc,msg
    end
    var.yun_bidu = nil
    return rc,msg
end

function yun_bidu_exec()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_bidu_exec ］")
    if state.nl < var.yun_bidu.base then
        local rc,msg = dazuo()
        if rc ~= 0 then
            return rc,msg
        end
        -- 打完坐仍够不到门槛（「内力不足」回显把 base 提到 nl+1，而 nl 已到上限）时
        -- 必须放弃，否则 dazuo 每轮立即返回 0，形成无 wait 的纯 CPU 死循环
        if state.nl < var.yun_bidu.base then
            return 1, "内力不足以逼毒"
        end
        return yun_bidu_exec()
    end
    -- 超时重试：120 秒无响应则脱忙、刷新状态后重试，最多 3 次（防网络断线长时间等待）
    local l = false
    for retry = 1, 3 do
        l = wait_line("yun bidu",
                        120, {StopEval=true}, 10,
                        "^你闭目而坐，急呼缓吸，过了一顿饭工夫，脸色略复红润。$|"..
                        "^你并未中毒。$|"..
                        "^你无法在战斗中运功疗毒。$|"..
                        "^你现在正忙着呢。$|"..
                        "^你正忙着呢。$|"..
                        "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$|"..
                        "^你现在的内力不足以运使内功逼出身上毒质。$")
        if l ~= false then break end
        if retry == 3 then break end   -- 第 3 次仍无响应，直接放弃，不再脱忙/刷新
        -- 超时：先刷新看门狗心跳，再脱忙、刷新气血精神，然后重试
        automation.idle = false
        local wrc = wait_no_busy("halt")
        if wrc < 0 then
            return -1
        elseif wrc == 1 then
            return 1, "中断事件"
        end
        if run_hp() < 0 then return -1 end
        show("yun bidu 超时，第 " .. retry .. "/3 次重试", "yellow")
    end
    
    if l == false then
        return -1
    elseif l[0] == "你并未中毒。" then
        return 0
    elseif l[0] == "你无法在战斗中运功疗毒。" then
        if break_event() == true then
            return 1,"中断事件"
        end
        if wait_no_fight() < 0 then
            return -1
        end
        if break_event() == true then
            return 1,"中断事件"
        end
    elseif l[0] == "你现在正忙着呢。" or 
           l[0] == "你正忙着呢。" or 
           l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
        local rc = wait_no_busy("halt")
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1,"中断事件"
        end
    elseif l[0] == "你现在的内力不足以运使内功逼出身上毒质。" then
        var.yun_bidu.base = math.max(50, state.nl+1)
    elseif l[0] == "你目前还没有任何为 中断事件 的变量设定。" then
        return 1,"中断事件"
    end
    return yun_bidu_exec()
end

function yun_forceheal(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_forceheal ］参数：layer = "..tostring(layer))
    if var.yun_forceheal == nil then
        var.yun_forceheal = { layer = 0 }
    else
        if var.yun_forceheal.layer + 1 ~= (layer or 0) then
            return yun_forceheal_return(1, "重复循环")
        end
        var.yun_forceheal.layer = var.yun_forceheal.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_forceheal_return(-1, "疗伤次数过多")
    end
    if var.fight ~= nil then
        return yun_forceheal_return(1, "治疗失败")
    end
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        local rc,msg = one_step()
        if rc ~= 0 then
            return yun_forceheal_return(rc,msg)
        end
        return yun_forceheal_return(yun_forceheal((layer or 0)+1))
    end
    return yun_forceheal_return(yun_forceheal_exec())
end

function yun_forceheal_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_forceheal_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_forceheal == nil then
        return rc,msg
    end
    var.yun_forceheal = nil
    return rc,msg
end

function yun_forceheal_exec()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_forceheal_exec ］")
    -- 每次运功疗伤成功都会再确认一轮，正常几次即结束；上限兜住「回显一直成功但内伤不解」的循环
    var.yun_forceheal.exec = (var.yun_forceheal.exec or 0) + 1
    if var.yun_forceheal.exec > 50 then
        return 1, "疗伤次数过多"
    end
    local rc,msg
    if state.qx_pct < 50 then
        rc,msg = heal_recover(50)
        if rc ~= 0 then
            return rc,msg
        end
    end
    if state.js_pct < 70 then
        rc,msg = heal_regenerate(70)
        if rc ~= 0 then
            return rc,msg
        end
    end
    if state.js / state.js_max < 0.7 then
        if state.nl >= 20 then
            rc = yun_regenerate()
            if rc ~= 0 then
                return rc
            end
            return yun_forceheal_exec()
        end
        rc = wait_recover()
        if rc < 0 then
            return -1
        elseif rc == 1 then
            rc,msg = feed()
            if rc ~= 0 then
                return rc,msg
            end
        end
        return yun_forceheal_exec()
    end
    if state.nl < 50 then
        rc,msg = dazuo()
        if rc ~= 0 then
            return rc,msg
        end
        -- 打坐返回成功但内力仍不到 50（nemesis：内力上限本身 < 50）时放弃，避免立即重入
        if state.nl < 50 then
            return 1, "内力不足"
        end
        return yun_forceheal_exec()
    end
    -- 超时重试：120 秒无响应则脱忙、刷新状态后重试，最多 3 次（防网络断线长时间等待）
    local l = false
    for retry = 1, 3 do
        l = wait_line("yun forceheal",
                        120, {StopEval=true}, 10,
                        "^你没有内伤。$|"..
                        "^有人正在给他疗伤。$|"..
                        "^你无法在战斗中运功疗伤。$|"..
                        "^你现在正忙着呢。|"..
                        "^你正忙着呢。|"..
                        "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                        "^在坐骑上运功疗伤，会走火入魔。$|"..
                        "^你必须先用 enable 选择你要用的内功心法。$|"..
                        "^你对内功的认识还不够，不知如何搬运内息疗伤。$|"..
                        "^你已经受伤过重，只怕一运真气便有生命危险！$|"..
                        "^你体内\\S+胶固於经络百脉之中，凭你的\\S+修为化解十分困难。$|"..
                        "^你现在精不够，无法控制内息的流动！$|"..
                        "^你现在的内力太少不足以治疗内伤。$|"..
                        "^你\\S+，自觉经脉顺畅，内伤尽去，\\S+。$|"..
                        "^你只觉\\S+，将真气还合丹田，站起身来。$|"..
                        "^你\\S+疗伤\\S+运转无碍，\\S+。$|"..
                        "^你疗伤片刻，体内真气运转无碍，内伤已经平复，当即站起身来。$|"..
                        "^过了片刻，你感觉自己已经将玄天无极神功气聚丹田，深吸口气站了起来。$|"..
                        "^你暗自提了三次气，自觉内息顺畅，於是在南方丙火乾位停下了脚步。$|"..
                        "^你依法盘旋得数下，真气便如是细流归支流、支流汇大川，内息畅通无碍。$|"..
                        "^你将寒冰真气按周天之势搬运了一周，感觉精神充沛多了。$|"..
                        "^过了一会，雾气消去，你看起来脸色好多了。$|"..
                        "^你慢慢收气，归入丹田，睁开眼睛，轻轻的吐了一口气。$|"..
                        "^你正\\S+，祗得\\S+。$|"..
                        "^你吐气纳息，硬生生地将内息压了下去，缓缓站了起来。$|"..
                        "^你渐感真气\\S+，不得不将在体内搬运的内息收回。$|"..
                        "^你闭目运气，忽觉内力不继，哇哇两声，喷出几口鲜血，站了起来。$|"..
                        "^你双眼一睁，极速压下内息站了起来。$|"..
                        "^过了一会，你头晕脑涨，热血上涌，骤觉这伤势，非浅薄的琴音所能调理。$|"..
                        "^你渐感真气不纯，后劲不继，内息一转，迅速收气，停止了内息的运转。$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$|"..
                        "^忽然你一阵头晕目眩，你所中的\\S+发作了！$")
        if l ~= false then break end
        if retry == 3 then break end   -- 第 3 次仍无响应，直接放弃，不再脱忙/刷新
        -- 超时：先刷新看门狗心跳，再脱忙、刷新气血精神，然后重试
        automation.idle = false
        local wrc = wait_no_busy("halt")
        if wrc < 0 then
            return -1
        elseif wrc == 1 then
            return 1, "中断事件"
        end
        if run_hp() < 0 then return -1 end
        show("yun forceheal 超时，第 " .. retry .. "/3 次重试", "yellow")
    end
    
    if l == false then
        return -1
    elseif l[0] == "你没有内伤。" or 
           l[0] == "有人正在给他疗伤。" then
        return 0
    elseif l[0] == "你无法在战斗中运功疗伤。" then
        if break_event() == true then
            return 1,"中断事件"
        end
        if wait_no_fight() < 0 then
            return 1,"中断事件"
        end
        if break_event() == true then
            return 1,"中断事件"
        end
    elseif l[0] == "你现在正忙着呢。" or 
           l[0] == "你正忙着呢。" or 
           l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
        rc = wait_no_busy("halt")
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return 1,"中断事件"
        end
    elseif l[0] == "你目前还没有任何为 中断事件 的变量设定。" then
        if wait_no_busy("halt") < 0 then
            return -1
        end
        return 1,"中断事件"
    elseif l[0] == "你现在的内力太少不足以治疗内伤。" then
        rc,msg = dazuo()
        if rc ~= 0 then
            return rc,msg
        end
    elseif l[0] == "在坐骑上运功疗伤，会走火入魔。" or 
           l[0] == "你必须先用 enable 选择你要用的内功心法。" or 
           l[0] == "你对内功的认识还不够，不知如何搬运内息疗伤。" or 
           string.match(l[0], "化解十分困难") then
        return 1,"治疗失败"
    else
        if run_hp() < 0 then
            return -1
        end
    end
    return yun_forceheal_exec()
end

function yun_heal(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_heal ］参数：layer = "..tostring(layer))
    if var.yun_heal == nil then
        var.yun_heal = { layer = 0 }
    else
        if var.yun_heal.layer + 1 ~= (layer or 0) then
            return yun_heal_return(1, "重复循环")
        end
        var.yun_heal.layer = var.yun_heal.layer + 1
    end
    if (layer or 0) > 50 then
        return yun_heal_return(-1, "疗伤次数过多")
    end
    if var.fight ~= nil then
        return yun_heal_return(1, "治疗失败")
    end
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        local rc,msg = one_step()
        if rc ~= 0 then
            return yun_heal_return(rc,msg)
        end
        return yun_heal_return(yun_heal((layer or 0)+1))
    end
    return yun_heal_return(yun_heal_exec())
end

function yun_heal_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_heal_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.yun_heal == nil then
        return rc,msg
    end
    var.yun_heal = nil
    return rc,msg
end

function yun_heal_exec()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ yun_heal_exec ］")
    -- 同 yun_forceheal_exec：兜住「疗伤回显一直成功」的无限确认
    var.yun_heal.exec = (var.yun_heal.exec or 0) + 1
    if var.yun_heal.exec > 50 then
        return 1, "疗伤次数过多"
    end
    local rc,msg
    if state.qx_pct < 50 then
        return 1,"治疗失败"
    end
    if state.qx_pct >= 100 then
        return 0
    end
    if state.js_pct < 70 then
        rc,msg = heal_regenerate(70)
        if rc ~= 0 then
            return rc,msg
        end
    end
    if state.js / state.js_max < 0.7 then
        if state.nl >= 20 then
            rc = yun_regenerate()
            if rc ~= 0 then
                return rc
            end
            return yun_heal_exec()
        end
        rc = wait_recover()
        if rc < 0 then
            return -1
        elseif rc == 1 then
            rc,msg = feed()
            if rc ~= 0 then
                return rc,msg
            end
        end
        return yun_heal_exec()
    end
    if state.nl < 50 then
        rc,msg = dazuo()
        if rc ~= 0 then
            return rc,msg
        end
        if state.nl < 50 then
            return 1, "内力不足"
        end
        return yun_heal_exec()
    end
    -- 超时重试：120 秒无响应则脱忙、刷新状态后重试，最多 3 次（防网络断线长时间等待）
    local l = false
    for retry = 1, 3 do
        l = wait_line("yun heal",
                        120, {StopEval=true}, 10, 
                        "^你并未受到内伤。$|"..
                        "^战斗中运功疗伤？找死吗？$|"..
                        "^你现在正忙着呢。$|"..
                        "^你正忙着呢。$|"..
                        "^\\( 你上一个动作还没有完成，不能施用内功。\\)$|"..
                        "^在坐骑上运功疗伤，会走火入魔。$|"..
                        "^你必须先用 enable 选择你要用的内功心法。$|"..
                        "^你对内功的认识还不够，不知如何搬运内息疗伤。$|"..
                        "^你的内力修为太低，尚无法搬运内息疗伤。$|"..
                        "^你已经受伤过重，只怕一运真气便有生命危险！$|"..
                        "^你现在精不够，无法控制内息的流动！$|"..
                        "^你体内的真气不够。$|"..
                        "^你\\S+，自觉经脉顺畅，内伤尽去，\\S+。$|"..
                        "^你只觉\\S+，将真气还合丹田，站起身来。$|"..
                        "^你\\S+疗伤\\S+运转无碍，\\S+。$|"..
                        "^你疗伤片刻，体内真气运转无碍，内伤已经平复，当即站起身来。$|"..
                        "^过了片刻，你感觉自己已经将玄天无极神功气聚丹田，深吸口气站了起来。$|"..
                        "^你暗自提了三次气，自觉内息顺畅，於是在南方丙火乾位停下了脚步。$|"..
                        "^你依法盘旋得数下，真气便如是细流归支流、支流汇大川，内息畅通无碍。$|"..
                        "^你将寒冰真气按周天之势搬运了一周，感觉精神充沛多了。$|"..
                        "^过了一会，雾气消去，你看起来脸色好多了。$|"..
                        "^你慢慢收气，归入丹田，睁开眼睛，轻轻的吐了一口气。$|"..
                        "^你正\\S+，祗得\\S+。$|"..
                        "^你吐气纳息，硬生生地将内息压了下去，缓缓站了起来。$|"..
                        "^你渐感真气\\S+，不得不将在体内搬运的内息收回。$|"..
                        "^你闭目运气，忽觉内力不继，哇哇两声，喷出几口鲜血，站了起来。$|"..
                        "^你双眼一睁，极速压下内息站了起来。$|"..
                        "^过了一会，你头晕脑涨，热血上涌，骤觉这伤势，非浅薄的琴音所能调理。$|"..
                        "^你渐感真气不纯，后劲不继，内息一转，迅速收气，停止了内息的运转。$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$|"..
                        "^忽然你一阵头晕目眩，你所中的\\S+发作了！$")
        if l ~= false then break end
        if retry == 3 then break end   -- 第 3 次仍无响应，直接放弃，不再脱忙/刷新
        -- 超时：先刷新看门狗心跳，再脱忙、刷新气血精神，然后重试
        automation.idle = false
        local wrc = wait_no_busy("halt")
        if wrc < 0 then
            return -1
        elseif wrc == 1 then
            return 1, "中断事件"
        end
        if run_hp() < 0 then return -1 end
        show("yun heal 超时，第 " .. retry .. "/3 次重试", "yellow")
    end
    
    if l == false then
        return -1
    elseif l[0] == "战斗中运功疗伤？找死吗？" then
        if break_event() == true then
            return 1,"中断事件"
        end
        if wait_no_fight() < 0 then
            return 1,"中断事件"
        end
        if break_event() == true then
            return 1,"中断事件"
        end
    elseif l[0] == "你现在正忙着呢。" or 
           l[0] == "你正忙着呢。" or 
           l[0] == "( 你上一个动作还没有完成，不能施用内功。)" then
        if wait_no_busy("halt") < 0 then
            return -1
        end
    elseif l[0] == "你目前还没有任何为 中断事件 的变量设定。" then
        if wait_no_busy("halt") < 0 then
            return -1
        end
        return 1
    elseif l[0] == "在坐骑上运功疗伤，会走火入魔。" or 
           l[0] == "你必须先用 enable 选择你要用的内功心法。" or 
           l[0] == "你对内功的认识还不够，不知如何搬运内息疗伤。" or 
           l[0] == "你的内力修为太低，尚无法搬运内息疗伤。" then
        return 1,"治疗失败"
    else
        if run_hp() < 0 then
            return -1
        end
    end
    return yun_heal_exec()
end

function take_drugs(drugs, layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ take_drugs ］参数：drugs = "..table.tostring(drugs)..", layer = "..tostring(layer))
    if var.take_drugs == nil then
        var.take_drugs = { layer = 0, tried = {} }
    else
        if var.take_drugs.layer + 1 ~= (layer or 0) then
            return take_drugs_return(1, "重复循环")
        end
        var.take_drugs.layer = var.take_drugs.layer + 1
    end
    var.take_drugs.tried = var.take_drugs.tried or {}
    for _,v in ipairs(drugs) do
        if state.buff[v] ~= false then
            local rc = take_drugs_exec(v)
            if (rc or 1) <= 0 then
                return take_drugs_return(rc)
            end
        end
    end
    return take_drugs_return(1, "治疗失败")
end

function take_drugs_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ take_drugs_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.take_drugs == nil then
        return rc,msg
    end
    var.take_drugs = nil
    return rc,msg
end

function take_drugs_exec(drug)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ take_drugs_exec ］参数：drug = "..tostring(drug))
    local msg = is_own(drug)
    local rc
    if msg == true then
        rc,msg = take(items[drug].id)
        if rc == 0 then
            if run_hp() < 0 then
                return -1
            end
        end
        if rc ~= 1 or msg == "你已经吃过一颗了，多吃无益。" then
            return rc
        else
            if run_i() < 0 then
                return -1
            end
            return take_drugs_exec(drug)
        end
    elseif msg == false then
        if var.move == nil then
            -- 同一次服药会话内每种药最多尝试获取一次，避免拿不到药时反复原地重试
            if var.take_drugs ~= nil and var.take_drugs.tried[drug] == true then
                return 1, "无法获得"
            end
            rc = aquire({[drug] = 1})
            if rc < 0 then
                return -1
            elseif rc == 2 then
                if var.take_drugs ~= nil then
                    var.take_drugs.tried[drug] = true
                end
                return 1, "无法获得"
            elseif rc == 0 then
                if is_own(drug) ~= true then
                    if var.take_drugs ~= nil then
                        var.take_drugs.tried[drug] = true
                    end
                    return 1, "无法获得"
                end
                return take_drugs_exec(drug)
            end
        end
        return
    end
    if env.current.name == "擂台下" then
        rc = one_step()
        if rc < 0 then
            return -1
        elseif rc == 1 then
            return
        end
    end
    local l = wait_line("get "..string.split(drug, ":")[2].." from "..msg,
                        30, nil, 10,
                        "^你从\\S+中拿出\\S+。$|"..
                        "^你找不到 \\S+ 这样东西。$|"..
                        "^你附近没有这样东西。$|"..
                        "^那里面没有任何东西。$")
    if l == false then
        return -1
    elseif string.match(l[0], "中拿出") then
        carryon.inventory[drug] = table.copy(carryon.container[msg][drug])
        carryon.inventory[drug].count = 1
        carryon.inventory[drug].seq = { "1" }
        carryon.container[msg][drug].count = carryon.container[msg][drug].count - 1
        if carryon.container[msg][drug].count == 0 then
            carryon.container[msg][drug] = nil
        end
    else
        carryon.container[msg][drug] = nil
    end
    return take_drugs_exec(drug)
end

function ask_ping()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ ask_ping ］")
    if timer.is_exist("recover_throttle") then
        return 1, "疗伤节流"
    end
    if var.ask_ping == nil then
        var.ask_ping = { layer = 0 }
    else
        if var.ask_ping.layer + 1 > 0 then
            return ask_ping_return(1, "重复循环")
        end
        var.ask_ping.layer = var.ask_ping.layer + 1
    end
    if state.buff.ask_ping ~= nil and state.buff.ask_ping == false then
        show("dbg ask_ping_buff", "red")
        printf(state.buff)
        return ask_ping_return(1, "治疗失败")
    end
    if profile.family ~= "日月神教" and 
       profile.balance + carryon.money < 100000 then
        return ask_ping_return(1, "治疗失败")
    end
    if var.move == false then
        show("dbg ask_ping_move", "red")
        printf(var.move)
        return ask_ping_return(1, "治疗失败")
    end
    local rc = go(1024)
    if rc ~= 0 then
        return ask_ping_return(1, "治疗失败")
    end
    if wait_line("ask ping yizhi about 疗伤", 30, nil, 10, "^你向平一指打听有关「疗伤」的消息。$")  == false then
        return ask_ping_return(-1)
    end
    local l = wait_line(nil,
                        30, nil, 10,
                        "^你吃下大力丸之后，顿时感觉百病全消。$|"..
                        "^平一指说道：上次你吃的药药性未过，不能重复吃药。$|"..
                        "^平一指说道：你付不起老夫的诊金。$")
    if l == false then
        return ask_ping_return(-1)
    elseif l[0] == "你吃下大力丸之后，顿时感觉百病全消。" then
        if run_hp() < 0 then
            return ask_ping_return(-1)
        else
            return ask_ping_return(0)
        end
    else
        return ask_ping_return(1, "治疗失败")
    end
end

function ask_ping_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ ask_ping_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.ask_ping == nil then
        return rc,msg
    end
    var.ask_ping = nil
    return rc,msg
end

function force_recover()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ force_recover ］")
    if var.force_recover == nil then
        var.force_recover = { layer = 0 }
    else
        if var.force_recover.layer + 1 > 0 then
            return force_recover_return(1, "重复循环")
        end
        var.force_recover.layer = var.force_recover.layer + 1
    end
    if state.qx_pct >= 100 then
        return force_recover_return(0)
    end
    local rc,msg
    if skills.enable.force ~= nil and
       skills.enable.force.name == "临济十二庄" and
       skills.special["linji-zhuang"] ~= nil and
       skills.special["linji-zhuang"].level ~= nil and
       skills.special["linji-zhuang"].level >= 150 then
        rc,msg = linjizhuang_yun_daxiao()
        if rc <= 0 then
            return force_recover_return(rc, msg)
        end
    end
    if skills.enable.force ~= nil and
       skills.enable.force.name == "毒龙大法" and
       skills.special["dulong-dafa"] ~= nil and
       skills.special["dulong-dafa"].level ~= nil and
       skills.special["dulong-dafa"].level >= 30 then
        rc,msg = dulong_yun_powerup()
        if rc <= 0 then
            return force_recover_return(rc, msg)
        end
    end
    if skills.enable.force ~= nil and
       skills.enable.force.name == "玄天无极" and
       skills.special["xuantian-wuji"] ~= nil and
       skills.special["xuantian-wuji"].level ~= nil and
       skills.special["xuantian-wuji"].level >= 600 then
        rc,msg = wuji_yun_wuji()
        if rc <= 0 then
            return force_recover_return(rc, msg)
        end
    end
    return force_recover_return(1, "治疗失败")
end

function force_recover_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ force_recover_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.force_recover == nil then
        return rc,msg
    end
    var.force_recover = nil
    return rc,msg
end

function force_regenerate()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ force_regenerate ］")
    if var.force_regenerate == nil then
        var.force_regenerate = { layer = 0 }
    else
        if var.force_regenerate.layer + 1 > 0 then
            return force_regenerate_return(1, "重复循环")
        end
        var.force_regenerate.layer = var.force_regenerate.layer + 1
    end
    if state.js_pct >= 100 then
        return force_regenerate_return(0)
    end
    local rc,msg
    if skills.enable.force ~= nil and
       skills.enable.force.name == "临济十二庄" and
       skills.special["linji-zhuang"] ~= nil and
       skills.special["linji-zhuang"].level ~= nil and
       skills.special["linji-zhuang"].level >= 150 then
        rc,msg = linjizhuang_yun_daxiao()
        if rc <= 0 then
            return force_regenerate_return(rc, msg)
        end
    end
    if skills.enable.force ~= nil and
       skills.enable.force.name == "毒龙大法" and
       skills.special["dulong-dafa"] ~= nil and
       skills.special["dulong-dafa"].level ~= nil and
       skills.special["dulong-dafa"].level >= 50 then
        rc,msg = dulong_yun_cure()
        if rc <= 0 then
            return force_regenerate_return(rc, msg)
        end
    end
    return force_regenerate_return(1, "治疗失败")
end

function force_regenerate_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ force_regenerate_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.force_regenerate == nil then
        return rc,msg
    end
    var.force_regenerate = nil
    return rc,msg
end

function linjizhuang_yun_daxiao()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ linjizhuang_yun_daxiao ］")
    if state.buff["linji-zhuang_daxiao"] ~= nil then
        return 1,"治疗失败"
    end
    if state.qx_pct < 50 then
        return 1,"治疗失败"
    end
    local rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
        return linjizhuang_yun_daxiao()
    end
    if state.nl < 2000 then
        if state.qx_pct < 70 then
            rc = wait_recover()
            if rc < 0 then
                return -1
            elseif rc == 1 then
                rc,msg = feed()
                if rc ~= 0 then
                    return rc,msg
                end
            end
            return linjizhuang_yun_daxiao()
        end
        rc,msg = dazuo(2000)
        if rc ~= 0 then
            return rc,msg
        end
        return linjizhuang_yun_daxiao()
    end
    local l = wait_line("yun daxiao",
                        30, nil, 10,
                        "^你屏息静气，交错运行大小二庄，只觉一股暖流出天门，穿地户，沿着全身经脉运行一周，汇入丹田气海。$|"..
                        "^你已经运功调节精气大小了。$|"..
                        "^你的内力不够。$|"..
                        "^以你现在的状态，不需要运功调节精气大小。$|"..
                        "^你已经受伤过重，只怕一运真气便有生命危险！$")
    if l == false then
        return -1
    elseif l[0] == "你已经运功调节精气大小了。" or 
           l[0] == "以你现在的状态，不需要运功调节精气大小。" or
           l[0] == "你的内力不够。" then
        return 1,"治疗失败"
    else
        if run_hp() < 0 then
            return -1
        end
    end
    if l[0] == "你屏息静气，交错运行大小二庄，只觉一股暖流出天门，穿地户，沿着全身经脉运行一周，汇入丹田气海。" then
        return 0
    else
        return linjizhuang_yun_daxiao()
    end
end

function dulong_yun_powerup()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_yun_powerup ］")
    if profile.family ~= "神龙教" then 
        return 1,"治疗失败"
    end
    if state.buff["dulong-dafa_powerup"] ~= nil then
        return 1,"治疗失败"
    end
    if state.qx_pct < 50 then
        return 1,"治疗失败"
    end
    local rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
        return dulong_yun_powerup()
    end
    if state.nl < 300 then
        if state.qx_pct < 70 then
            rc = wait_recover()
            if rc < 0 then
                return -1
            elseif rc == 1 then
                rc,msg = feed()
                if rc ~= 0 then
                    return rc,msg
                end
            end
            return dulong_yun_powerup()
        end
        rc,msg = dazuo(300)
        if rc ~= 0 then
            return rc,msg
        end
        return dulong_yun_powerup()
    end
    local l = wait_line("yun powerup",
                        30, nil, 10,
                        "^只见你高声叫道：“洪教主万年不老，永享仙福，寿与天齐！”$|"..
                        "^你已经在运功中了。$|"..
                        "^你的内力不够。$|"..
                        "^你已经受伤过重，只怕一运真气便有生命危险！$")
    if l == false then
        return -1
    elseif l[0] == "你已经在运功中了。" or 
           l[0] == "你的内力不够。" then
        return 1,"治疗失败"
    else
        if run_hp() < 0 then
            return -1
        end
    end
    if l[0] == "只见你高声叫道：“洪教主万年不老，永享仙福，寿与天齐！”" then
        return 0
    else
        return dulong_yun_powerup()
    end
end

function dulong_yun_cure(layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dulong_yun_cure ］")
    if (layer or 0) > 50 then
        return -1
    end
    if state.qx_pct < 50 then
        return 1,"治疗失败"
    end
    local rc,msg
    if env.current.name == "擂台下" or
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
        return dulong_yun_cure((layer or 0)+1)
    end
    if state.nl < 300 then
        if state.qx_pct < 70 then
            rc = wait_recover()
            if rc < 0 then
                return -1
            elseif rc == 1 then
                rc,msg = feed()
                if rc ~= 0 then
                    return rc,msg
                end
            end
            return dulong_yun_cure((layer or 0)+1)
        end
        rc,msg = dazuo(300)
        if rc ~= 0 then
            return rc,msg
        end
        return dulong_yun_cure((layer or 0)+1)
    end
    local l = wait_line("yun cure",
                        30, nil, 10,
                        "^你默念神龙口诀，将手指划破，开始凝神疗精。$|"..
                        "^你现在不须要疗精！$|"..
                        "^你的内力不够。$|"..
                        "^你已经在运功中了。$")
    if l == false then
        return -1
    elseif l[0] == "你现在不须要疗精！" then
        return 0
    elseif l[0] == "你的内力不够。" then
        return -1
    elseif l[0] == "你已经在运功中了。" then
        return 1,"治疗失败"
    end
    if run_hp() < 0 then
        return -1
    end
    if state.js >= state.js_max then
        return 0
    end
    return dulong_yun_cure((layer or 0)+1)
end

function wuji_yun_wuji()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ wuji_yun_wuji ］")
    if state.buff["xuantian-wuji_wuji"] ~= nil then
        return 1,"治疗失败"
    end
    local rc,msg
    if env.current.name == "擂台下" or 
       env.current.name == "讲玄室" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
        return wuji_yun_wuji()
    end
    if state.nl < 3500 then
        if state.qx_pct < 70 then
            rc = wait_recover()
            if rc < 0 then
                return -1
            elseif rc == 1 then
                rc,msg = feed()
                if rc ~= 0 then
                    return rc,msg
                end
            end
            return wuji_yun_wuji()
        end
        rc,msg = dazuo(3500)
        if rc ~= 0 then
            return rc,msg
        end
        return wuji_yun_wuji()
    end
    local l = wait_line("yun wuji",
                        30, nil, 10,
                        "^你将玄天无极功第\\S+层功力充塞全身。$|"..
                        "^你已经在运功中了。$|"..
                        "^你的内力不足。$")
    if l == false then
        return -1
    elseif l[0] == "你已经在运功中了。" or 
           l[0] == "你的内力不足。" then
        return 1,"治疗失败"
    else
        if run_hp() < 0 then
            return -1
        end
    end
    if string.match(l[0], "充塞全身") then
        return 0
    else
        return wuji_yun_wuji()
    end
end

-- 疗伤失败节流：任务层收到 recover 返回 1（治疗失败）后调用，
-- 在 seconds 秒内 heal_regenerate/heal_recover 直接返回 1，不再空转重试
function recover_throttle(seconds)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ recover_throttle ］参数：seconds = "..tostring(seconds))
    seconds = seconds or 300
    if timer.is_exist("recover_throttle") then
        return 1
    end
    timer.add("recover_throttle", seconds,
              function () timer.delete("recover_throttle") end,
              "state", {Enable=true, OneShot=true})
    show("疗伤未能完成，暂停疗伤 "..seconds.." 秒", "orange")
    return 1
end

function heal_regenerate(pct, layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ heal_regenerate ］参数：pct = "..tostring(pct)..", layer = "..tostring(layer))
    if var.heal_regenerate == nil then
        var.heal_regenerate = { layer = 0 }
    else
        if var.heal_regenerate.layer + 1 ~= (layer or 0) then
            return heal_regenerate_return(1, "重复循环")
        end
        var.heal_regenerate.layer = var.heal_regenerate.layer + 1
    end
    if (layer or 0) > 50 then
        return heal_regenerate_return(1, "恢复次数过多")
    end
    if state.js_pct >= (pct or 100) then
        return heal_regenerate_return(0)
    end
    if timer.is_exist("recover_throttle") then
        return heal_regenerate_return(1, "疗伤节流")
    end
    local rc = force_regenerate()
    if rc < 0 then
        return heal_regenerate_return(-1)
    elseif rc == 0 then
        return heal_regenerate_return(heal_regenerate(pct, (layer or 0) + 1))
    end
    rc = ask_ping()
    if rc < 0 then
        return heal_regenerate_return(-1)
    elseif rc == 0 then
        return heal_regenerate_return(0)
    end
    rc = take_drugs(drugs.js)
    if rc < 0 then
        return heal_regenerate_return(-1)
    elseif rc == 0 then
        return heal_regenerate_return(heal_regenerate(pct, (layer or 0) + 1))
    end
    return heal_regenerate_return(1, "治疗失败")
end

function heal_regenerate_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ heal_regenerate_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.heal_regenerate == nil then
        return rc,msg
    end
    var.heal_regenerate = nil
    return rc,msg
end

function heal_recover(pct, layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ heal_recover ］参数：pct = "..tostring(pct)..", layer = "..tostring(layer))
    if var.heal_recover == nil then
        var.heal_recover = { layer = 0 }
    else
        if var.heal_recover.layer + 1 ~= (layer or 0) then
            return heal_recover_return(1, "重复循环")
        end
        var.heal_recover.layer = var.heal_recover.layer + 1
    end
    if (layer or 0) > 50 then
        return heal_recover_return(1, "恢复次数过多")
    end
    -- 气血默认恢复到 95% 即视为达标：留 5% 余量，避免「差一点就判失败」反复空转
    if state.qx_pct >= (pct or 95) then
        return heal_recover_return(0)
    end
    if timer.is_exist("recover_throttle") then
        return heal_recover_return(1, "疗伤节流")
    end
    local rc
    if state.qx_pct < 80 then
        rc = force_recover()
        if rc < 0 then
            return heal_recover_return(-1)
        elseif rc == 0 then
            return heal_recover_return(heal_recover(pct, (layer or 0) + 1))
        end
        rc = ask_ping()
        if rc < 0 then
            return heal_recover_return(-1)
        elseif rc == 0 then
            return heal_recover_return(0)
        end
        rc = take_drugs(drugs.qx)
        if rc < 0 then
            return heal_recover_return(-1)
        elseif rc == 0 then
            return heal_recover_return(heal_recover(pct, (layer or 0) + 1))
        end
        return heal_recover_return(yun_heal())
    end
    rc = force_recover()
    if rc < 0 then
        return heal_recover_return(-1)
    elseif rc == 0 then
        return heal_recover_return(heal_recover(pct, (layer or 0) + 1))
    end
    rc = yun_heal(pct)
    if rc <= 0 then
        return heal_recover_return(rc)
    end
    rc = take_drugs(drugs.qx)
    if rc < 0 then
        return heal_recover_return(-1)
    elseif rc == 0 then
        return heal_recover_return(heal_recover(pct, (layer or 0) + 1))
    end
    return heal_recover_return(ask_ping())
end

function heal_recover_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ heal_recover_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.heal_recover == nil then
        return rc,msg
    end
    var.heal_recover = nil
    return rc,msg
end

local dazuo_forbiden = {
    "客店二楼", "擂台下", "存物室", "武庙", "神仙会客厅", "交流厅", "鲜花店", "驿站",
    "当铺", "潜能存储室", "兵器坊", "矿坑", "讲玄室",
}

function dazuo(target, mode)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dazuo ］")
    if var.dazuo == nil then
        var.dazuo = { layer = 0, mode = mode }
    else
        if var.dazuo.layer + 1 > 0 then
            return dazuo_return(1, "重复循环")
        end
        var.dazuo.layer = var.dazuo.layer + 1
    end
    if var.fight ~= nil then
        return dazuo_return(1)
    end
    if tostring(target) == "double" then
        if (skills.enable.force ~= nil and 
            skills.enable.force.name == "九阳神功" and 
            skills.special["jiuyang-shengong"] ~= nil and 
            skills.special["jiuyang-shengong"].level ~= nil and 
            skills.special["jiuyang-shengong"].level >= 1000) then
            target = state.nl_max - 1
        else
            target = math.floor(state.nl_max * 1.2)
        end
    end
    var.dazuo.goal = target
    var.dazuo.param = { dazuo_analysis(target, mode) }
    return dazuo_return(dazuo_exec(target))
end

function dazuo_return(rc, msg)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dazuo_return ］参数：rc = "..tostring(rc)..", msg = "..tostring(msg))
    if var.dazuo == nil then
        return rc,msg
    end
    var.dazuo = nil
    return rc,msg
end

function dazuo_exec(target)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dazuo_exec ］参数：target = "..tostring(target))
    -- 递归轮次上限：正常打坐每轮都有 wait，只有「状态不推进」的异常循环才会撞到，
    -- 兜住忙/回显异常/参数不变等所有无进展重算
    var.dazuo.retry = (var.dazuo.retry or 0) + 1
    if var.dazuo.retry > 1000 then
        return 1, "打坐次数过多"
    end
    if var.dazuo.param[1] == 0 then
        -- 已无可用打坐量：固定目标仍未达成时必须明确失败，否则调用方见 0 就无条件重入，
        -- 而 state.nl 不再增长，形成无 wait 的纯 CPU 死循环（linjizhuang/wuji/dulong powerup）。
        -- normal 模式（recover_dazuo 任务前补内力）不能在这里判失败：差额小于一次基础打坐量时
        -- dazuo_analysis 本就返回 0，须交回 recover_dazuo 补满 js/qx/jl 后再决定，
        -- 否则 nl 卡在 target-base 区间会永久判失败，任务永远无法准备完成
        if var.dazuo.mode ~= "normal" and var.dazuo.goal ~= nil and state.nl < var.dazuo.goal then
            return 1, "打坐无法推进"
        end
        return 0
    end
    if carryon.inventory["炼心石:lianxin shi"] == nil then
        var.dazuo.param[2] = var.dazuo.param[3] + 1
    else
        var.dazuo.param[2] = (var.dazuo.param[3] + 1) * 2
    end
    if target == nil then
        target = math.min(state.nl + var.dazuo.param[2], state.nl_max * 2 - 1)
    end
    if state.nl > target - var.dazuo.param[2] then
        if var.dazuo.mode == "normal" then
            if state.nl + var.dazuo.param[2] >= state.nl_max * 2 then
                return 0
            end
        elseif var.dazuo.goal == nil or state.nl >= var.dazuo.goal then
            return 0
        else
            -- 固定目标：差额已小于一次最大打坐量时按差额收缩（最少 10 点），
            -- 把 nl 顶过目标，避免「只差几点却判定完成」后调用方原地重入
            local outcome = math.max(var.dazuo.goal - state.nl - 1, 10)
            outcome = math.min(outcome, var.dazuo.param[3], state.qx - 1)
            if outcome < 10 then
                return 1, "打坐无法推进"
            end
            var.dazuo.param[1] = outcome
            var.dazuo.param[3] = outcome
            local income
            if carryon.inventory["炼心石:lianxin shi"] == nil then
                income = outcome + 1
            else
                income = (outcome + 1) * 2
            end
            if state.nl + income > state.nl_max * 2 then
                return 1, "打坐无法推进"
            end
            var.dazuo.param[2] = income
        end
    end
    local rc,msg
    if set.has(dazuo_forbiden, env.current.name) then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        else
            return dazuo_exec(target)
        end
    end
    if state.js_pct < 70 then
        rc,msg = heal_regenerate(70)
        if rc ~= 0 then
            return rc,msg
        end
        return dazuo_exec(target)
    end
    if state.js / state.js_max < 0.7 then
        if state.nl >= 20 then
            rc = yun_regenerate()
            if rc < 0 then
                return -1
            end
            if rc == 0 then
                return dazuo_exec(target)
            end
        end
        rc = wait_recover()
        if rc < 0 then
            return -1
        elseif rc == 1 then
            rc,msg = feed()
            if rc ~= 0 then
                return rc,msg
            end
        end
        return dazuo_exec(target)
    end
    if var.dazuo.param[1] < var.dazuo.param[3] then
        if state.nl >= 20 then
            rc,msg = yun_recover()
            if rc ~= 0 then
                return rc,msg
            end
        else
            -- nl < 20 无法运功，只能等自然恢复；原来这里写的是 param[1] == 0，
            -- 而 param[1] 在上方已保证非 0，条件恒假 → 既不运功也不等待，
            -- 直接重算参数并递归，形成无 wait 的纯 CPU 死循环（qx 低于一次基础打坐量时必现）
            rc = wait_recover()
            if rc < 0 then
                return -1
            elseif rc == 1 then
                rc,msg = feed()
                if rc ~= 0 then
                    return rc,msg
                end
            end
        end
        var.dazuo.param = { dazuo_analysis(target, var.dazuo.mode) }
        return dazuo_exec(target)
    end
    -- 超时重试：120 秒无响应则脱忙、刷新状态后重试，最多 3 次（防网络断线长时间等待）
    local l = false
    for retry = 1, 3 do
        l = wait_line("dazuo "..tostring(var.dazuo.param[1]),
                        120, nil, 10,
                        "^你运功完毕，深深吸了口气，站了起来。$|"..
                        "^你现在正忙着呢。$|"..
                        "^你正忙着呢。$|"..
                        "^你现在的气太少了，无法产生内息运行全身经脉。$|"..
                        "^你现在精不够，无法控制内息的流动！$|"..
                        "^这里空气不好，不能打坐。$|"..
                        "^此处不宜打坐。$|"..
                        "^赌场里喧嚷吵闹，你根本静不下心来。$|"..
                        "^你双手攀着树枝，实在没闲暇再做其他事。$|"..
                        "^这里是武当弟子讲玄清谈之处，不是给你练功的。$|"..
                        "^战斗中不能练内功，会走火入魔。$|"..
                        "^你一声长啸，脚下踩著奇门步法，趋前抢后，尤如天神行法，鬼魅遁影，瞬间只见数十个身影飞射而出，游走不定！$|"..
                        "^你的九阳神功运行完毕，将内力收回丹田。$|"..
                        "^你双掌合十作揖，脸上依然笑容可掬，缓缓收回了罗汉伏魔功。$|"..
                        "^你目前还没有任何为 中断事件 的变量设定。$|"..
                        "^练内功要有间隙，太劳累会走火入魔的。$")
        if l ~= false then break end
        if retry == 3 then break end   -- 第 3 次仍无响应，直接放弃，不再脱忙/刷新
        -- 超时：先刷新看门狗心跳，再脱忙、刷新气血精神，然后重试
        automation.idle = false
        local wrc = wait_no_busy("halt")
        if wrc < 0 then
            return -1
        elseif wrc == 1 then
            return 1, "中断事件"
        end
        if run_hp() < 0 then return -1 end
        -- 第一次打坐可能已生效、只是回显丢失：
        -- state 已刷新，必须重算本次打坐量，否则重试
        -- 仍发旧参数（nl 已涨却按旧差额打坐），
        -- 会触发"练内功要有间隔"被拒或白耗气血。
        var.dazuo.param = { dazuo_analysis(target, var.dazuo.mode) }
        if var.dazuo.param[1] == 0 then
            -- 重算后已无需打坐：固定目标未达成才判失败，
            -- 其余（含 normal 模式达标）按成功收尾，不再发命令。
            if var.dazuo.mode ~= "normal" and var.dazuo.goal ~= nil and state.nl < var.dazuo.goal then
                return 1, "打坐无法推进"
            end
            return 0
        end
        show("dazuo 超时，第 " .. retry .. "/3 次重试", "yellow")
    end
    
    if l == false then
        return -1
    end
    automation.idle = false
    if l[0] == "你运功完毕，深深吸了口气，站了起来。" then
        if run_hp() < 0 then
            return -1
        end
        if state.qx <= var.dazuo.param[3] then
            if yun_recover() < 0 then
                return -1
            end
        end
    elseif l[0] == "你双掌合十作揖，脸上依然笑容可掬，缓缓收回了罗汉伏魔功。" or
           l[0] == "你的九阳神功运行完毕，将内力收回丹田。" then
        if run_hp() < 0 then
            return -1
        end
        wait(0.3)
        return dazuo_exec(target)
    elseif l[0] == "你现在正忙着呢。" or 
           l[0] == "你正忙着呢。" or 
           l[0] == "练内功要有间隙，太劳累会走火入魔的。" then
        if break_event() == true then
            return 1
        end
        wait(0.1)
        return dazuo_exec(target)
    elseif l[0] == "战斗中不能练内功，会走火入魔。" or 
           l[0] == "你一声长啸，脚下踩著奇门步法，趋前抢后，尤如天神行法，鬼魅遁影，瞬间只见数十个身影飞射而出，游走不定！" then
        if break_event() == true then
            return 1
        end
        if wait_no_fight() < 0 then
            return -1
        end
        if run_hp() < 0 then
            return -1
        end
    elseif l[0] == "这里空气不好，不能打坐。" or
           l[0] == "此处不宜打坐。" or
           l[0] == "赌场里喧嚷吵闹，你根本静不下心来。" or
           l[0] == "你双手攀着树枝，实在没闲暇再做其他事。" or
           l[0] == "这里是武当弟子讲玄清谈之处，不是给你练功的。" then
        rc,msg = one_step()
        if rc ~= 0 then
            return rc,msg
        end
    elseif l[0] == "你目前还没有任何为 中断事件 的变量设定。" then
        run("halt")
        return 1
    else
        if run_hp() < 0 or 
           run_score() < 0 or 
           run_i() < 0 then
            return -1
        end
    end
    var.dazuo.param = { dazuo_analysis(target, var.dazuo.mode) }
    return dazuo_exec(target)
end

function dazuo_analysis(target, mode)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ dazuo_analysis ］参数：target = "..tostring(target)..", mode = "..tostring(mode))
    local base,income,outcome = profile.dazuo,nil,nil
    if env.room.name == "观潮台" and (env.weather_time == "傍晚" or env.weather_time == "凌晨") then
        base = math.modf(base * 1.5)
    elseif env.room.id == 1422  and env.weather_time == "午夜" then
        base = math.modf(base * 1.25)
    elseif carryon.inventory["《神照经》:shenzhao jing"] ~= nil then
        base = base * 2
    elseif carryon.inventory["《玄门内功心法》:xuanmen xinfa"] ~= nil then
        if skills.enable.force ~= nil and skills.enable.force.name == "先天功" then
            if profile.family_name == "全真教" and env.room.name == "养心殿" then
                base = base * 2
            else
                base = math.modf(base * 1.5)
            end
        else
            base = math.modf(base * 1.25)
        end
    end
    if mode == "dulong" then
        -- 毒龙目标随门派而定（神龙教约 nl_max/3 且 >1100，其余 1.5×nl_max+100），
        -- 必须严格打到达标值：
        -- 差额大时按差额一次打满（与 normal 同样快），差额不足一次基础量时
        -- 改用基础量收尾顶过目标；不能像 normal 那样 outcome<10 就返回 0
        -- （那会在 nl 尚未达标时被当成打坐完成）。
        income = math.max(target - state.nl, 0)
        if income == 0 then
            return 0, 0, base
        end
        if carryon.inventory["炼心石:lianxin shi"] == nil then
            outcome = math.min(income - 1, math.max(state.qx - 1, 0))
        else
            outcome = math.min(math.max(math.modf(income / 2 - 1), 0), math.max(state.qx - 1, 0))
        end
        if outcome < 10 then
            -- 差额偏小：改用一次基础打坐量收尾，让 nl 越过 target（允许略微超过）
            outcome = math.min(base, math.max(state.qx - 1, 0))
            if carryon.inventory["炼心石:lianxin shi"] == nil then
                income = outcome + 1
            else
                income = (outcome + 1) * 2
            end
        end
        if (outcome < 10) or (state.nl + income > state.nl_max * 2) then
            outcome = 0
            income = 0
        end
    elseif mode == "normal" then
        income = math.max(target - state.nl, 0)
        if carryon.inventory["炼心石:lianxin shi"] == nil then
            outcome = math.min(income - 1, math.max(state.qx - 1, 0))
        else
            outcome = math.min(math.max(math.modf(income / 2 - 1), 0), math.max(state.qx - 1, 0))
        end
        if (outcome < 10) or (outcome < base and state.qx > base) then
            outcome = 0
            income = 0
        end
    else
        outcome = math.min(base, state.qx - 1)
        if carryon.inventory["炼心石:lianxin shi"] == nil then
            income = outcome + 1
        else
            income = (outcome + 1) * 2
        end
        if (outcome < 10) or (state.nl + income > state.nl_max * 2) then
            outcome = 0
            income = 0
        end
    end
    return outcome,income,base
end

function recover_go()
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ recover_go ］")
    if state.qx * state.js > 0 and 
       state.jl >= state.jl_max / 10 then
        return 0
    end
    if state.js == 0 then
        if yun_regenerate() < 0  then
            return -1
        end
    end
    if state.qx == 0 then
        if yun_recover() < 0  then
            return -1
        end
    end
    if state.jl < state.jl_max / 10 then
        return yun_refresh()
    end
    return 0
end

function recover(nl)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ recover ］参数：nl = "..tostring(nl))
    local rc,msg = yun_jiexue()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        if msg == "中断事件" then
            return rc,msg
        else
            return ask_ping()
        end
    end
    rc,msg = yun_bidu()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        if msg == "中断事件" then
            return rc,msg
        else
            return ask_ping()
        end
    end
    rc,msg = yun_forceheal()
    if rc < 0 then
        return -1
    elseif rc == 1 then
        if msg == "中断事件" then
            return rc,msg
        else
            return ask_ping()
        end
    end
    rc,msg = heal_regenerate(70)
    if rc ~= 0  then
        return rc,msg
    end
    rc,msg = heal_recover()
    if rc ~= 0  then
        return rc,msg
    end
    return recover_dazuo(nl)
end

function recover_dazuo(nl, layer)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ recover_dazuo ］参数：nl = "..tostring(nl))
    if (layer or 0) > 50 then
        return 1, "打坐恢复次数过多"
    end
    local rc,msg = dazuo(nl or "double", "normal")
    if rc ~= 0 then
        return rc,msg
    end
    if state.js > state.js_max - 10 and 
       state.qx > state.qx_max - 10 and 
       state.jl > state.jl_max - 10 then
        return 0
    end
    if state.js <= state.js_max - 10 then
        rc,msg = yun_regenerate()
        if rc ~= 0 then
            return rc,msg
        end
    end
    if state.qx <= state.qx_max - 10 then
        rc,msg = yun_recover()
        if rc ~= 0 then
            return rc,msg
        end
    end
    if state.jl <= state.jl_max - 10 then
        rc,msg = yun_refresh()
        if rc ~= 0 then
            return rc,msg
        end
    end
    return recover_dazuo(nl, (layer or 0) + 1)
end