function statistics(mode, shift, classify)
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline,
            "函数［ statistics ］参数：mode = "..tostring(mode)..", shift = "..tostring(shift)..", classify = "..tostring(classify))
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
            else
                break
            end
        end
    end
    for i=#automation.statistics,1,-1 do
        local item = automation.statistics[i]
        if type(item) == "table" and item.end_time ~= nil then
            if item.end_time >= list.begin_time then
                set.insert(list, 1, item)
            else
                return list
            end
        end
    end
    local date_epoch = time.toepoch(automation.statistics.date, "^(%d%d%d%d)(%d%d)(%d%d)(%d%d)$")
    if date_epoch ~= nil and date_epoch > 0 then
        for i=date_epoch-3600000,list.begin_time-3599999,-3600000 do
            if io.exists(get_work_path().."log/statistics."..time.todate(i, "%Y%m%d%H")) then
                local history = table.load(get_work_path().."log/statistics."..time.todate(i, "%Y%m%d%H"))
                for j=#history,1,-1 do
                    if history[j].end_time >= list.begin_time then
                        set.insert(list, 1, history[j])
                    else
                        break
                    end
                end
            end
        end
    end
    return list
end

local function trim_tail(s)
    return (string.gsub(s, "%s+$", ""))
end

local function dispw(s)
    local w = #s
    for _ in string.gmatch(s, "[\192-\255]") do
        w = w - 1
    end
    return w
end

local function ljw(s, n)
    local pad = n - dispw(s)
    if pad < 0 then
        pad = 0
    end
    return s..string.rep(" ", pad)
end

local function stat_row(cols)
    local parts = {}
    for i,c in ipairs(cols) do
        parts[i] = ljw(c[1], c[2])
    end
    return trim_tail(table.concat(parts))
end

local function format_elapsed(e)
    if e == nil or e <= 0 then
        return "1秒内"
    end
    return time.tohms(e)
end

function statistics_summary(list)
    local font_color,back_color = "yellow","dimgray"
    local span = list.end_time - list.begin_time
    local summary = { total = {exp = 0, pot = 0, elapsed = 0} }
    local recorded = {}
    for _,i in ipairs(list) do
        if i.name ~= nil then recorded[i.name] = true end
    end
    -- 按 config.jobs 中任务的定义顺序排列：有统计记录的任务 + 已启用的空任务
    for _,v in ipairs(config.jobs) do
        if summary[v] == nil and (recorded[v] or (config.jobs[v] and config.jobs[v].enable == true)) then
            set.append(summary, { name = v, exp = 0, pot = 0, elapsed = 0, success = 0, fail = 0 })
            summary[v] = set.last(summary)
        end
    end
    -- config.jobs 中已移除但本时段仍有记录的任务追加到末尾，避免统计丢失
    for _,i in ipairs(list) do
        if i.name ~= nil and summary[i.name] == nil then
            set.append(summary, { name = i.name, exp = 0, pot = 0, elapsed = 0, success = 0, fail = 0 })
            summary[i.name] = set.last(summary)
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

function statistics_append(job)
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ statistics_append ］参数：job = "..tostring(job))
    if var.job.statistics ~= nil then
        var.job.statistics.exp = state.exp - (var.job.statistics.exp or state.exp)
        var.job.statistics.pot = state.pot - (var.job.statistics.pot or state.pot)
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
    message("trace", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ statistics_archive ］")
    if var.statistics ~= nil then
        if time.toepoch(automation.statistics.date, "^(%d%d%d%d)(%d%d)(%d%d)(%d%d)$") + 3600000 <= var.statistics.end_time then
            local idle,death,reset,connect,processing = automation.statistics.idle,automation.statistics.death,automation.statistics.reset,automation.statistics.connect,automation.statistics.processing
            automation.statistics.idle = nil
            automation.statistics.death = nil
            automation.statistics.reset = nil
            automation.statistics.connect = nil
            automation.statistics.processing = nil
--            table.save(get_work_path().."log/statistics."..automation.statistics.date, automation.statistics)
            automation.statistics = { date = time.date("%Y%m%d%H") }
            automation.statistics.idle,automation.statistics.death,automation.statistics.reset,automation.statistics.connect,automation.statistics.processing = idle,death,reset,connect,processing
        end
        set.append(automation.statistics, var.statistics)
        var.statistics = nil
    end
end

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")