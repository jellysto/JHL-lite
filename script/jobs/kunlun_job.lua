local phase = {
    ["任务获取"] = 1,
    ["任务执行"] = 2,
    ["任务完成"] = 3,
    ["任务失败"] = 4,
}

config.jobs["昆仑任务"] = config.jobs["昆仑任务"] or {}
config.jobs["昆仑任务"].exclude = config.jobs["昆仑任务"].exclude or {}

-- 冷却计时器处理
if automation.timer["kunlun_cd"] ~= nil then
    config.jobs["昆仑任务"].active = false
    local seconds = math.max(0.001, automation.timer["kunlun_cd"].remain - (time.epoch() - automation.epoch) / 1000 )
    timer.add(automation.timer["kunlun_cd"], seconds)
    automation.timer["kunlun_cd"] = nil
else
    config.jobs["昆仑任务"].active = true
end

-- 初始化配置字段
if config.jobs["昆仑任务"].phase and config.jobs["昆仑任务"].phase >= 2 then
    config.jobs["昆仑任务"].phase = 1
    config.jobs["昆仑任务"].dest_room_name = nil
    config.jobs["昆仑任务"].dest = nil
    config.jobs["昆仑任务"].npc_name = nil
    config.jobs["昆仑任务"].npc_id = nil
    config.jobs["昆仑任务"].search_count = 0
end

function enable_kunlun_job()
    trigger.delete_group("kunlun_job")
end

function disable_kunlun_job()
    trigger.delete_group("kunlun_job")
end

-- ============ 战斗胜利回调 ============
function kunlun_win()
    var.kunlun_win = true
    if var.fight ~= nil then
        var.fight.stop = 0
    end
    jia_min()
end

--===========================================================================
-- 主任务函数
function kunlun_job()
    automation.idle = false
    var.job = var.job or { name = "昆仑任务" }
    var.job.statistics = var.job.statistics or { name = "昆仑任务" }
    var.job.statistics.begin_time = var.job.statistics.begin_time or time.epoch()
    var.job.statistics.exp = var.job.statistics.exp or state.exp
    var.job.statistics.pot = var.job.statistics.pot or state.pot

    if config.jobs["昆仑任务"].phase == nil then
        config.jobs["昆仑任务"].phase = phase["任务获取"]
    end

    if config.jobs["昆仑任务"].phase == phase["任务获取"] then
        local rc = kunlun_job_p1()
        if rc ~= nil then return kunlun_job_return(rc) end
    end
    if config.jobs["昆仑任务"].phase == phase["任务执行"] then
        local rc = kunlun_job_p2()
        if rc ~= nil then return kunlun_job_return(rc) end
    end
    if config.jobs["昆仑任务"].phase == phase["任务完成"] then
        return kunlun_job_return(kunlun_job_p3())
    end
    if config.jobs["昆仑任务"].phase == phase["任务失败"] then
        return kunlun_job_return(kunlun_job_p4())
    end
end

function kunlun_job_return(rc)
    if var.job == nil then return rc end
    trigger.disable_group("kunlun_job")
    config.jobs["昆仑任务"].dest            = nil
    config.jobs["昆仑任务"].dest_room_name  = nil
    config.jobs["昆仑任务"].npc_name        = nil
    config.jobs["昆仑任务"].npc_id          = nil
    config.jobs["昆仑任务"].search_count    = 0
    config.jobs["昆仑任务"].exclude         = {}
    var.job.spare                           = nil
    statistics_append("昆仑任务")
    local last = set.last(automation.statistics)
    if automation.statistics.processing["昆仑任务"] == nil
        and last ~= nil
        and last.name == "昆仑任务"
        and last.result == "成功" then
        if last.exp < 10 then
            config.jobs["昆仑任务"].active = false
            timer.add("kunlun_cd", 1800, "config.jobs['昆仑任务'].active = true", "kunlun_job", {Enable=true, OneShot=true})
        end
    end
    var.job = nil
    return rc
end

-- ============ Phase 1: 任务获取 ============
function kunlun_job_p1()
    local rc = kunlun_go_taichong()
    if rc ~= 0 then return rc end

    while true do
        local l = wait_line("ask he taichong about job", 30, nil, nil,
            "^何太冲说道：据说(.+)正在(.+)，你速去将此人除去，以免我昆仑剑法流传于外人。$|"..
            "^何太冲说道：现在没什么要紧的事去作，你去休息吧。$|"..
            "^何太冲说道：你刚回来，先下去休息一下吧。$|"..
            "^何太冲说道：那(.+)小贼的首级呢？$|"..
            "^何太冲说道：干的不错！(.+)自己偷窥我派剑法，便怨不得我派！$|"..
            "^何太冲说道：你还在忙着干别的事呢！$|"..
            "^这里没有 .+ 这个人。$|"..
            "^(\\S+)忙着呢，你等会儿在问话吧。$")

        if l == false then
            return -1
        elseif string.match(l[0], "你还在忙着干别的事呢") then
            show("\n自身忙碌，稍后再要任务", "yellow")
            wait(3)
        elseif string.match(l[0], "忙着呢，你等会儿") then
            if l[1] == "你" then run("halt") end
            wait(3)
        elseif string.match(l[0], "这里没有") then
            config.jobs["昆仑任务"].active = false
            timer.add("kunlun_cd", 180, "config.jobs['昆仑任务'].active = true", "kunlun_job", {Enable=true, OneShot=true})
            config.jobs["昆仑任务"].phase = phase["任务失败"]
            if var.job.statistics ~= nil then
                var.job.statistics.result = "失败"
            end
            return 1
        elseif string.match(l[0], "那") and string.match(l[0], "小贼的首级呢") then
            return kunlun_job_p4()
        elseif string.match(l[0], "干的不错") then
            wait(5)
        elseif string.match(l[0], "现在没什么要紧的事去作") then
            wait(5)
        elseif string.match(l[0], "你刚回来") then
            wait(5)
        elseif string.match(l[0], "你速去将此人除去") then
            local line = l[0]

            -- 先尝试带“的”的形式：据说夏集咯正在广东佛山的林间道，你速去…
            local npc_name, area, place = string.match(
                line, "据说(.-)正在(.+)的(.+)，你速去将此人除去")
            local dest_room
            if npc_name and area and place then
                dest_room = area .. place
            else
                npc_name, dest_room = string.match(
                    line, "据说(.-)正在(.+)，你速去将此人除去")
            end

            if not npc_name or not dest_room then
                show("\n无法解析目标或地点，放弃任务", "red")
                return kunlun_job_p4()
            end

            npc_name  = npc_name:gsub("^%s*(.-)%s*$", "%1")
            dest_room = dest_room:gsub("^%s*(.-)%s*$", "%1")

            show("\n目标：" .. npc_name .. " 在 " .. dest_room, "yellow")
            config.jobs["昆仑任务"].npc_name       = npc_name
            config.jobs["昆仑任务"].dest_room_name = dest_room
            config.jobs["昆仑任务"].dest            = nil
            config.jobs["昆仑任务"].search_count   = 0
            config.jobs["昆仑任务"].exclude        = {}
            config.jobs["昆仑任务"].phase          = phase["任务执行"]
            return
        end
    end
end

-- ============ Phase 2 区域构建（参照 ftb_job_get_area） ============
function kunlun_job_get_area(dest)
    if dest == nil or #dest == 0 then
        return
    end
    config.jobs["昆仑任务"].dest = { dest[1] }
    map_adjust("门派接引", "禁用", "过河", "大圣", "丐帮密道", "禁用")
    for _, v in ipairs(dest) do
        local path = get_path(config.jobs["昆仑任务"].dest[1], v)
        if path and path[v] and path[v].cost > 10 then
            var.job.spare = var.job.spare or {}
            set.append(var.job.spare, v)
        else
            local range = get_room_id_by_range(4, v)
            if range and #range > 0 then
                config.jobs["昆仑任务"].dest =
                    set.union(config.jobs["昆仑任务"].dest, range)
            end
        end
    end
    config.jobs["昆仑任务"].dest =
        get_room_id_by_tag("nojob", config.jobs["昆仑任务"].dest, "exclude")
end

-- ============ Phase 2: 搜索敌人并战斗 ============
function kunlun_job_p2()
    local dest_core = config.jobs["昆仑任务"].dest_room_name
    if not dest_core then
        show("\n目标地名为空，放弃任务", "yellow")
        return kunlun_job_p4()
    end

    -- 首次进入或切换备用点时，dest 为空则重新构建
    if config.jobs["昆仑任务"].dest == nil then
        local center_rooms = {}
        if get_room_id_by_name then
            local ids = get_room_id_by_name(dest_core)
            if ids and #ids > 0 then center_rooms = ids end
        end
        if #center_rooms == 0 and parse then
            local parsed = parse(dest_core)
            if parsed and #parsed > 0 then center_rooms = parsed end
        end
        if #center_rooms == 0 then
            show("\n无法解析地名 '" .. dest_core .. "'，放弃任务", "yellow")
            return kunlun_job_p4()
        end
        kunlun_job_get_area(center_rooms)
    end

    local rooms = config.jobs["昆仑任务"].dest or {}
    if #rooms == 0 then
        show("\n无可搜索房间，放弃任务", "yellow")
        return kunlun_job_p4()
    end

    -- 用「剥离绰号后精确比较」的方式查找，避免「」中绰号误命中
    local target_name = config.jobs["昆仑任务"].npc_name
    local found, npc_name, npc_id = false, nil, nil

    for _, room in ipairs(rooms) do
        local rc = go(room)
        if rc ~= 0 then
            show("\n跳过房间 "..room, "red")
        else
            for _, obj in ipairs(env.current.objs or {}) do
                local id_start, id_end, inner = string.find(obj, "%((.-)%)")
                if id_start and inner then
                    local raw_name  = string.sub(obj, 1, id_start - 1)  -- 去掉 (id)
                    local pure_name = raw_name:gsub("^「.-」", "")       -- 去掉「绰号」
                    pure_name = pure_name:gsub("^%s*(.-)%s*$", "%1")     -- 去首尾空白

                    if pure_name == target_name then                     -- 精确比较纯名字
                        if set.has(config.jobs["昆仑任务"].exclude, inner) then
                            show("\n跳过已排除的敌人: "..obj, "yellow")
                        else
                            npc_name = pure_name
                            npc_id   = string.lower(inner)
                            config.jobs["昆仑任务"].npc_name = npc_name
                            config.jobs["昆仑任务"].npc_id   = npc_id
                            show("\n找到敌人: "..obj, "green")
                            found = true
                            break
                        end
                    end
                end
            end
            if found then break end
        end
    end

    if not found then
        config.jobs["昆仑任务"].search_count = (config.jobs["昆仑任务"].search_count or 0) + 1
        if config.jobs["昆仑任务"].search_count >= 3 then
            show("\n搜索三次未找到敌人，放弃任务", "yellow")
            return kunlun_job_p4()
        end
        -- 尝试切换到远距离备用点
        if var.job.spare ~= nil and #var.job.spare > 0 then
            local spare = var.job.spare
            var.job.spare = nil
            kunlun_job_get_area(spare)
        end
        wait(2)
        return kunlun_job_p2()
    end

    -- 直接 follow + kill
    run("follow "..npc_id)

    local kill_resp = wait_line("kill "..npc_id, 30, nil, nil,
        "^你对著"..npc_name.."喝道：「.*」$|"..
        "^这里没有这个人。$|"..
        "^你现在正忙着呢。$|"..
        "^这里不准战斗。$")

    if kill_resp == false then
        return kunlun_job_p2()
    elseif string.match(kill_resp[0], "这里没有这个人") then
        show("\n敌人已消失，重新搜索", "yellow")
        run("look")
        return kunlun_job_p2()
    elseif string.match(kill_resp[0], "你现在正忙着呢") then
        wait(1)
        return kunlun_job_p2()
    elseif string.match(kill_resp[0], "这里不准战斗") then
        show("\n此地禁止战斗，直接放弃", "yellow")
        wait(1)
        return kunlun_job_p4()
    elseif string.match(kill_resp[0], "你对著"..npc_name.."喝道") then
        trigger.delete_group("kunlun_fight")
        var.kunlun_win = false
        trigger.add("kunlun_win", "kunlun_win()", "kunlun_fight", {Enable=true}, 99,
            "^你提起一枚喂毒丧门钉用力一掷，钉在"..npc_name.."咽喉，喝道：“叫尝尝本派丧门钉的滋味！”$|"..
            "^"..npc_name.."倒在地上，挣扎了几下就死了。$")

        local fc = fight()
        if fc == 0 then
            wait(1)
            wait_no_busy("halt")
            recover(config.job_nl)
        end

        trigger.disable_group("kunlun_fight")
        if var.kunlun_win or fc == 0 then
            show("\n战斗胜利！", "green")
            config.jobs["昆仑任务"].phase = phase["任务完成"]
            return
        else
            show("\n战斗失败！", "red")
            return kunlun_job_p4()
        end
    else
        show("\n未知响应，放弃任务", "yellow")
        return kunlun_job_p4()
    end
end

-- ============ Phase 3: 交付任务 ============
function kunlun_job_p3()
    local rc = kunlun_go_taichong()
    if rc ~= 0 then return rc end

    local l = wait_line("ask he taichong about job", 30, nil, nil,
        "^何太冲说道：干的不错！(.+)自己偷窥我派剑法，便怨不得我派！$|"..
        "^何太冲说道：那(.+)小贼的首级呢？$|"..
        "^何太冲说道：现在没什么要紧的事去作，你去休息吧。$|"..
        "^何太冲说道：你还在忙着干别的事呢！$|"..
        "^这里没有 .+ 这个人。$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then
        return -1
    elseif string.match(l[0], "干的不错") then
        if recover(config.job_nl) < 0 then return -1 end
        if run_score() < 0 then return -1 end
        feed("full")
        config.jobs["昆仑任务"].phase          = phase["任务获取"]
        config.jobs["昆仑任务"].dest           = nil
        config.jobs["昆仑任务"].dest_room_name = nil
        config.jobs["昆仑任务"].npc_name       = nil
        config.jobs["昆仑任务"].npc_id         = nil
        config.jobs["昆仑任务"].search_count   = 0
        var.job.spare                          = nil
        var.job.statistics.result = "成功"
        return 0
    elseif string.match(l[0], "小贼的首级呢") then
        show("\n何太冲追问首级，进入放弃流程", "yellow")
        return kunlun_job_p4()
    elseif string.match(l[0], "你还在忙着干别的事呢") then
        wait(3)
        return kunlun_job_p3()
    elseif string.match(l[0], "你等会儿在问话吧") then
        wait(3)
        wait_no_busy("halt")
        return kunlun_job_p3()
    else
        return kunlun_job_p4()
    end
end

-- ============ Phase 4: 任务失败 / 放弃 ============
function kunlun_job_p4()
    local rc = kunlun_go_taichong()
    if rc ~= 0 then return rc end

    local l = wait_line("ask he taichong about 放弃", 30, nil, nil,
        "^何太冲说道：连(.+)这种货色都解决不了，还嫌丢脸丢的不够么！赶快滚开！$|"..
        "^何太冲说道：我又没吩咐你去做事，这话从何说起？$|"..
        "^这里没有 .+ 这个人。$|"..
        "^何太冲说道：那(.+)小贼的首级呢？$|"..
        "^何太冲说道：你还在忙着干别的事呢！$|"..
        "^(\\S+)忙着呢，你等会儿在问话吧。$")

    if l == false then
        return -1
    elseif string.match(l[0], "忙着") then
        if l[1] == "你" then run("halt") end
        wait(3)
        return kunlun_job_p4()
    else
        config.jobs["昆仑任务"].active = false
        timer.add("kunlun_cd", 95, "config.jobs['昆仑任务'].active = true", "kunlun_job", {Enable=true, OneShot=true})
        config.jobs["昆仑任务"].phase          = phase["任务获取"]
        config.jobs["昆仑任务"].dest           = nil
        config.jobs["昆仑任务"].dest_room_name = nil
        config.jobs["昆仑任务"].npc_name       = nil
        config.jobs["昆仑任务"].npc_id         = nil
        config.jobs["昆仑任务"].search_count   = 0
        var.job.spare                          = nil
        if var.job.statistics ~= nil then
            var.job.statistics.result = "失败"
        end
        return 1
    end
end

-- ============ 辅助函数 ============
function kunlun_go_taichong()
    if env.current.id[1] ~= 2895 then
        return go(2895)
    else
        return 0
    end
end

-- 注册任务
config.jobs["昆仑任务"].func  = kunlun_job
config.jobs["昆仑任务"].efunc = enable_kunlun_job
config.jobs["昆仑任务"].dfunc = disable_kunlun_job

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")