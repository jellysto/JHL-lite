function statistics(mode, shift, classify)
    if global.debug.level >= 2 then
        message("trace",dbg_src(2), "函数［ statistics ］参数：mode = "..tostring(mode)..", shift = "..tostring(shift)..", classify = "..tostring(classify))
    end
    local list = { end_time = time.epoch(), death = 0, idle = 0, connect = 0, reset = 0 }
    if type(shift) ~= "number" then
        show("统计时间不正确", "red")
        return false
    end
    list.begin_time = list.end_time - 3600000 * shift
    list = statistics_get_range(list)
    if mode == "summary" then
        return statistics_summary(list)
    elseif mode == "list" then
        return statistics_list(list)
    elseif mode == "classify" then
        return statistics_classify(list, classify)
    end
end

function statistics_get_range(list)
    for _,v in ipairs({"death", "idle", "connect", "reset"}) do
        for i=#automation.statistics[v],1,-1 do
            if automation.statistics[v][i] >= list.begin_time then
                list[v] = list[v] + 1
            end
        end
    end
    for i=#automation.statistics,1,-1 do
        local item = automation.statistics[i]
        if type(item) == "table" and item.end_time ~= nil and item.end_time >= list.begin_time then
            set.insert(list, 1, item)
        end
    end
    return list
end

function format_elapsed(e)
    if e == nil or e <= 0 then
        return "1秒内"
    end
    return time.tohms(e)
end

function trim_tail(s)
    return (string.gsub(s, "%s+$", ""))
end

function dispw(s)
    local w = #s
    for _ in string.gmatch(s, "[\192-\255]") do
        w = w - 1
    end
    return w
end

function ljw(s, n)
    local pad = n - dispw(s)
    if pad < 0 then
        pad = 0
    end
    return s..string.rep(" ", pad)
end

function stat_row(cols)
    local parts = {}
    for i,c in ipairs(cols) do
        parts[i] = ljw(c[1], c[2])
    end
    return trim_tail(table.concat(parts))
end

function statistics_summary(list)
    local font_color,back_color = "yellow","dimgray"
    local span = list.end_time - list.begin_time
    local summary = { total = {exp = 0, pot = 0, elapsed = 0} }
    for _,i in ipairs(list) do
        if i.name ~= nil and summary[i.name] == nil then
            set.append(summary, { name = i.name, exp = 0, pot = 0, elapsed = 0, success = 0, fail = 0 })
            summary[i.name] = set.last(summary)
        end
    end
    for _,v in ipairs(config.jobs) do
        if config.jobs[v] and config.jobs[v].enable == true and summary[v] == nil then
            set.append(summary, { name = v, exp = 0, pot = 0, elapsed = 0, success = 0, fail = 0 })
            summary[v] = set.last(summary)
        end
    end
    for _,i in ipairs(list) do
        if summary[i.name] ~= nil then
            summary[i.name].exp = summary[i.name].exp + i.exp
            summary.total.exp = summary.total.exp + i.exp
            summary[i.name].pot = summary[i.name].pot + i.pot
            summary.total.pot = summary.total.pot + i.pot
            summary[i.name].elapsed = summary[i.name].elapsed + i.elapsed
            summary.total.elapsed = summary.total.elapsed + i.elapsed
            if i.result == "成功" then
                summary[i.name].success = summary[i.name].success + 1
            else
                summary[i.name].fail = summary[i.name].fail + 1
            end
        end
    end
    show(trim_tail(string.format("%2s统计概览（%19s ~ %19s）%25s", "", time.todate(list.begin_time, "%Y-%m-%d %H:%M:%S"), time.todate(list.end_time, "%Y-%m-%d %H:%M:%S"), "")), "olivedrab", "ivory")
    show(stat_row({{"", 2}, {"重置次数："..tostring(list.reset), 16}, {"重连次数："..tostring(list.connect), 16}, {"死亡次数："..tostring(list.death), 16}, {"发呆次数："..tostring(list.idle), 16}}), "yellow", "black")
    show(stat_row({{"", 2}, {"任务", 12}, {"获得经验", 10}, {"效率/时", 12}, {"获得潜能", 10}, {"效率/时", 12}, {"总用时（占比）", 19}, {"完成数（成功率）", 17}}), "white", "dimgray")
    local lxmsg
    for _,v in ipairs(summary) do
        local ratio = string.format("%.2f", span > 0 and math.decimal(v.elapsed/span*100, 2) or 0)
        local exp_rate,pot_rate,success_rate
        if span <= 0 then
            exp_rate,pot_rate = "-","-"
        else
            exp_rate = string.format("%.2f", math.decimal(v.exp*3600000/span, 2))
            pot_rate = string.format("%.2f", math.decimal(v.pot*3600000/span, 2))
        end
        if v.success + v.fail == 0 then
            success_rate = "-"
        else
            success_rate = string.format("%.2f", math.decimal(v.success/(v.success+v.fail)*100, 2))
        end
        if v.name == "龙象破障" then
            lxmsg = stat_row({{"", 2}, {v.name, 12}, {"-", 10}, {"-", 12}, {"-", 10}, {"-", 12}, {format_elapsed(v.elapsed).."（"..ratio.."%）", 19}, {tostring(v.fail).."（ - ）", 17}})
        else
            if back_color == "black" then
                back_color = "dimgray"
            else
                back_color = "black"
            end
            show(stat_row({{"", 2}, {v.name, 12}, {tostring(v.exp), 10}, {exp_rate, 12}, {tostring(v.pot), 10}, {pot_rate, 12}, {format_elapsed(v.elapsed).."（"..ratio.."%）", 19}, {tostring(v.success).."（"..success_rate.."%）", 17}}), font_color, back_color)
        end
    end
    if lxmsg ~= nil then
        if back_color == "black" then
            back_color = "dimgray"
        else
            back_color = "black"
        end
        show(lxmsg, font_color, back_color)
    end
    local total_ratio = string.format("%.2f", span > 0 and math.decimal(summary.total.elapsed/span*100, 2) or 0)
    local total_exp_rate,total_pot_rate
    if span <= 0 then
        total_exp_rate,total_pot_rate = "-","-"
    else
        total_exp_rate = string.format("%.2f", math.decimal(summary.total.exp*3600000/span, 2))
        total_pot_rate = string.format("%.2f", math.decimal(summary.total.pot*3600000/span, 2))
    end
    show(stat_row({{"", 2}, {"总计", 12}, {tostring(summary.total.exp), 10}, {total_exp_rate, 12}, {tostring(summary.total.pot), 10}, {total_pot_rate, 12}, {format_elapsed(summary.total.elapsed).."（"..total_ratio.."%）", 19}, {"", 17}}), "olivedrab", "ivory")
end

function statistics_list(list)
    local font_color,back_color = "yellow","dimgray"
    local sum = { exp = 0, pot = 0, elapsed = 0 }
    show(stat_row({{"", 2}, {"完成时间", 20}, {"任务", 12}, {"任务结果", 10}, {"获得经验", 12}, {"获得潜能", 12}, {"用时", 10}}), "white", "dimgray")
    for _,v in ipairs(list) do
        if v.name ~= "龙象破障" then
            if back_color == "black" then
                back_color = "dimgray"
            else
                back_color = "black"
            end
            show(stat_row({{"", 2}, {time.todate(v.end_time, "%Y/%m/%d %H:%M:%S"), 20}, {v["name"], 12}, {(v.result or "-"), 10}, {tostring(v.exp), 12}, {tostring(v.pot), 12}, {format_elapsed(v.elapsed), 10}}), font_color, back_color)
            sum.exp = sum.exp + v.exp
            sum.pot = sum.pot + v.pot
            sum.elapsed = sum.elapsed + v.elapsed
        end
    end
    show(stat_row({{"", 2}, {"", 20}, {"总计", 12}, {"-", 10}, {tostring(sum.exp), 12}, {tostring(sum.pot), 12}, {format_elapsed(sum.elapsed), 10}}), "olivedrab", "ivory")
end

function statistics_classify(list, classify)
    local sum = { exp = 0, pot = 0, elapsed = 0 }
    for _,v in ipairs(list) do
        if v.name == classify then
            sum.exp = sum.exp + v.exp
            sum.pot = sum.pot + v.pot
            sum.elapsed = sum.elapsed + v.elapsed
        end
    end
    return sum.exp,sum.pot,sum.elapsed
end

function statistics_index()
    if automation.statistics == nil then
        automation.statistics = { processing = {} }
    end
    if automation.statistics.index == nil then
        automation.statistics.index = {}
        for _,item in ipairs(automation.statistics) do
            if type(item) == "table" and item.name ~= nil then
                local idx = automation.statistics.index[item.name] or {}
                set.append(idx, item.end_time or 0)
                automation.statistics.index[item.name] = idx
            end
        end
        for _,times in pairs(automation.statistics.index) do
            table.sort(times)
        end
    end
    return automation.statistics.index
end

function statistics_count(name, shift)
    local times = statistics_index()[name]
    if times == nil then
        return 0
    end
    if type(shift) ~= "number" then
        shift = 1
    end
    local begin_time = time.epoch() - 3600000 * shift
    local count = 0
    for i=#times,1,-1 do
        if times[i] >= begin_time then
            count = count + 1
        else
            break
        end
    end
    return count
end

function job_limit_ok(name)
    local jc = config.jobs[name]
    if jc == nil then
        return true
    end
    if jc.count_limit ~= nil then
        return statistics_count(name, 1) < jc.count_limit
    elseif jc.limit ~= nil then
        return statistics_count(name, 1) < jc.limit
    end
    return true
end

function statistics_append(job)
    if global.debug.level >= 2 then
        message("trace",dbg_src(2), "函数［ statistics_append ］参数：job = "..tostring(job))
    end
    if var ~= nil and var.job ~= nil and var.job.statistics ~= nil then
        var.job.statistics.exp = (state.exp or 0) - (var.job.statistics.exp or state.exp or 0)
        var.job.statistics.pot = (state.pot or 0) - (var.job.statistics.pot or state.pot or 0)
        var.job.statistics.end_time = time.epoch()
        var.job.statistics.elapsed = var.job.statistics.end_time - var.job.statistics.begin_time
        if automation.statistics.processing[job] == nil then
            if var.job.statistics.result == nil then
                automation.statistics.processing[job] = var.job.statistics
            else
                var.statistics = var.job.statistics
            end
        else
            automation.statistics.processing[job].exp = var.job.statistics.exp + automation.statistics.processing[job].exp
            automation.statistics.processing[job].pot = var.job.statistics.pot + automation.statistics.processing[job].pot
            automation.statistics.processing[job].end_time = var.job.statistics.end_time
            automation.statistics.processing[job].elapsed = var.job.statistics.elapsed + automation.statistics.processing[job].elapsed
            automation.statistics.processing[job].result = var.job.statistics.result
            if automation.statistics.processing[job].result ~= nil then
                var.statistics = automation.statistics.processing[job]
                automation.statistics.processing[job] = nil
            end
        end
        var.job.statistics = nil
    end
    statistics_archive()
end

function statistics_archive()
    message("trace",dbg_src(2), "函数［ statistics_archive ］")
    if var.statistics ~= nil then
        set.append(automation.statistics, var.statistics)
        if type(var.statistics.name) == "string" then
            local index = statistics_index()
            local key = var.statistics.name
            index[key] = index[key] or {}
            set.append(index[key], var.statistics.end_time or time.epoch())
            table.sort(index[key])
        end
        var.statistics = nil
    end
    local cutoff = time.epoch() - 86400000
    for i=#automation.statistics,1,-1 do
        local item = automation.statistics[i]
        if type(item) ~= "table" or item.end_time == nil or item.end_time < cutoff then
            table.remove(automation.statistics, i)
        end
    end
    for name,item in pairs(automation.statistics.processing or {}) do
        if type(item) == "table" and item.end_time ~= nil and item.end_time < cutoff then
            automation.statistics.processing[name] = nil
        end
    end
    for name,times in pairs(statistics_index()) do
        for i=#times,1,-1 do
            if times[i] < cutoff then
                table.remove(times, i)
            end
        end
        if #times == 0 then
            automation.statistics.index[name] = nil
        end
    end
    for _,k in ipairs({"death", "idle", "connect", "reset"}) do
        local t = automation.statistics[k]
        if t ~= nil then
            for i=#t,1,-1 do
                if t[i] < cutoff then
                    table.remove(t, i)
                end
            end
        end
    end
end

timer.add("statistics_archive", 60, "statistics_archive()", "statistics", {Enable=true})

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")