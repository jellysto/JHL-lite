<h2 align="center">江湖路 MUD 全自动机器人</h2>

## 目录

- [目录](#目录)
- [简介](#简介)
  - [使用语言](#使用语言)
  - [编码格式](#编码格式)
  - [支持客户端](#支持客户端)
    - [支持度状态及进展](#支持度状态及进展)
- [安装及配置](#安装及配置)
  - [Mudlet](#mudlet)
    - [Windows](#windows)
    - [MacOS](#macos)
    - [Linux](#linux)
    - [机器人配置](#机器人配置)
  - [Mushclient](#mushclient)
- [游戏角色配置](#游戏角色配置)
- [开始游戏](#开始游戏)
- [机器人指令](#机器人指令)
- [版本与修复记录](#版本与修复记录)

## 简介

本机器人专为中文武侠类 MUD 游戏《江湖路》(106.225.179.81:8888) 制作，为实现游戏过程中全自动无人值守任务。

机器人作为 MUD 游戏的一大特色，减少了大量繁琐的重复操作，是理想的游戏辅助。

希望能以此吸引到更多有相同爱好，对 MUD 感兴趣的朋友一起交流学习。

### 使用语言

机器人主体采用 LUA 语言，尽量做到最少依赖不通用的库以及客户端所独有的库

少量代码段包含不同客户端所采用的独立语言，主要集中在机器人加载项与客户端接口模块

### 编码格式

机器人脚本完全采用 UTF-8 编码，需要使用支持 UTF-8 的 MUD 客户端读取运行

### 支持客户端

机器人计划支持多客户端，理论上可适用于任何支持 LUA 的 MUD 客户端，运行环境取决于客户端所支持的操作系统

- [X] Mudlet
- [ ] Mushclient
- [ ] Tintin++

#### 支持度状态及进展

- Mudlet 95% 已完成，可以实现全自动无人值守任务，持续测试维护中
- Mushclient / Tintin++ 等待后续扩展

## 安装及配置

### [Mudlet](https://www.mudlet.org)

<p align="left">
    <a href="https://www.mudlet.org/download/">下载地址</a> •
    <a href="https://forums.mudlet.org/index.php">论坛</a> •
    <a href="https://wiki.mudlet.org/w/Manual:Contents">使用手册</a>
</p>

#### Windows

双击执行 `Mudlet-<version>-windows-installer.exe`，将会打开 Mudlet 主界面，首次执行后安装即已自动完成。

用户无需额外操作，可直接关闭主界面退出。后续用户可改从本地已安装的应用程序 Mudlet.exe 处启动，`Mudlet-<version>-windows-installer.exe` 文件无需保留。

- 本地安装路径在用户目录 `AppData` 下，以 Administrator 用户为例：
  
  应用程序和相关库文件将被自动安装到 `C:\Users\Administrator\AppData\Local\Mudlet`

  用户配置文件将被放置在 `C:\Users\Administrator\.config\mudlet`

#### MacOS

直接安装 `Mudlet-<version>.dmg` 文件。

安装完成后，用户配置文件将被放置在 `$HOME/.config/mudlet` 目录下。

#### Linux

解压 `Mudlet-<version>-linux-x64.AppImage.tar`

```sh
tar xf Mudlet-<version>-linux-x64.AppImage.tar
```

在图形终端内直接运行解压后的 .AppImage 文件，使其自动完成配置文件目录的初始化。

首次运行后，用户配置文件将被放置在 `$HOME/.config/mudlet` 目录下。

#### 机器人配置

- 下载机器人（推荐最新版，历史版本按需选择）：
  - [v2.5.1](https://github.com/jellysto/JHL/archive/refs/tags/v2.5.1.zip) —— 业务修复版，当前版本（稳定性修复）
  - [v2.5](https://github.com/jellysto/JHL/archive/refs/tags/v2.5.zip) —— 业务修复版（嵩山任务优化）
  - [v2.4](https://github.com/jellysto/JHL/archive/refs/tags/v2.4.zip) —— 业务修复版（全量业务审查集中修复 19 处：逻辑 Bug 5 + 防御性 5 + 低级 9）
  - [v2.3](https://github.com/jellysto/JHL/archive/refs/tags/v2.3.zip) —— 业务修复版（摸金颜色采集移植 v1.0 color_line 模块 + pinyin 改为藏经阁任务内按需加载）
  - [v2.2](https://github.com/jellysto/JHL/archive/refs/tags/v2.2.zip) —— 业务修复版（含性能线 OptimizePerformance 业务层修复移植 + v1.0 剩余业务加固九项：防崩溃守卫/防死循环/寻路增强/背包快照回滚等）
  - [v2.1](https://github.com/jellysto/JHL/archive/refs/tags/v2.1.zip) —— 业务修复版（摸金识别增强 + stat 显示对齐）
  - [v2.0](https://github.com/jellysto/JHL/archive/refs/tags/v2.0.zip) —— 最初版
  - [v1.0](https://github.com/jellysto/JHL/archive/refs/tags/v1.0.zip) —— CPU/性能优化版（性能线 OptimizePerformance 分支）

- 解压至用户配置目录 .config 下，与原 mudlet 目录合并。

- 修改客户端环境配置文件 `.config/mudlet/profiles/current/autosave.xml`

将 `<filepath>` 中 `.config/mudlet/script/江湖路全自动机器人.xml` 文件所在路径改为当前用户配置目录

```xml
<mInstalledModules>
    <key>江湖路全自动机器人</key>
        <filepath>C:/Users/Administrator/.config/mudlet/script/江湖路全自动机器人.xml</filepath>
        <globalSave>0</globalSave>
    <priority>0</priority>
</mInstalledModules>
```

### [Mushclient](http://www.gammon.com.au/mushclient/mushclient.htm)

<p align="left">
    <a href="http://www.gammon.com.au/downloads/dlmushclient.htm">下载地址</a> •
    <a href="http://www.gammon.com.au/scripts/forum.php?bbsection_id=1">论坛</a> •
    <a href="http://www.gammon.com.au/scripts/doc.php?general=contents">使用手册</a>
</p>

待更新

## 游戏角色配置

- 从用户配置目录中整体复制 `profiles/JHL` 并更名为 `profiles/<角色 ID>`。注意 `profiles/JHL` 目录为默认模板，不可删除。

- 修改 `profiles/<角色 ID>/char.cfg` 文件，根据游戏角色自身情况调整相关配置

注意：修改配置文件请使用支持 UTF-8 格式的文本编辑器，Windows 自带的记事本和写字板编辑可能出现乱码及添加隐藏字符等问题，造成机器人加载失败。

Windows 上可使用 vscode，notepad++，notpad2，ultraedit 等编辑工具

## 开始游戏

启动客户端，进入游戏后会有机器人加载信息，确认所有模块都加载成功

```sh
加载 client.lua ...................... 成功
加载 common.lua ...................... 成功
加载 gps/gps.lua ..................... 成功
加载 game/info.lua ................... 成功
加载 game/action.lua ................. 成功
加载 control/admin.lua ............... 成功
加载 control/statistics.lua .......... 成功
加载 main.lua ........................ 成功
```

## 机器人指令

- `auto [-f]` 开始全自动挂机
  - `-f`        可选参数，清空先前记录的所有任务暂存状态

- `reset [-f]` 重置机器人，机器人出错或希望终止全自动时可使用
  - `-f`        可选参数，重置后将归零当前记录的重置、重连、死亡次数统计

- `stat [-l|-s] [NUMBER]` 全自动任务信息统计
  - `-l`        可选参数，详细显示统计时间段内完成的所有任务清单
  - `-s`        可选参数，分类显示统计时间段内任务完成情况的概览
  - `NUMBER`    可选参数，需填具体数字，表示希望统计从当前时刻算起，过去多少小时内的任务情况

## 版本与修复记录

本仓库默认分支为 **mudlet**，基于最初版代码（现 tag **v2.0**）逐条移植纯业务 bug 修复，不引入任何性能框架改动（触发引擎、路径/编译缓存、GC 调优、日志惰性化均保持最初版原样），以保持最初版的资源占用特性。当前版本 tag 为 **v2.5.1**。性能优化版在 **OptimizePerformance** 分支（tag v1.0），冻结维护。console 缓冲按当前配置调整为 `setConsoleBufferSize(3000, 300)`。

> 2026-12-07 21:09：v2.5.1 —— 当前版本发布。
- **版本定义**：将 v2.5 之后的稳定性修复（战斗配置缺失时 `fight()` 崩溃修复、全仓笔误复查三处收尾、README 修复记录时间精确到分钟）打包为 v2.5.1，主线与 lite 同步发布。
- **tag / 下载**：主线与 lite 各新增 v2.5.1 tag，README 下载清单新增 v2.5.1 并标为当前版本，v2.5 保留为历史版本。

> 2026-12-07 20:57：README 修复记录时间精确到分钟。

> 2026-12-07 20:50：全仓笔误复查后的三处收尾修正。
- **加精阈值字段（1）**：`fight.lua` 加精（`jiajin`）判断误用内力 `state.nl`，与消耗精力的语义不符；门派任务同一逻辑两分支均用 `state.jl`。改为 `state.jl`，与门派任务一致（v1.0 起历史遗留）。
- **恒山死代码（1）**：删除 `hengshan_job_npc_esc`（函数定义后无任何调用/回调引用，`var.job.esc` 全仓仅在函数内写入、从未读取；恒山任务流程无嵩山那种 discuss 劝降逃离场景，属残留死代码）。
- **龙象破障 nil 守卫（1）**：`flow.lua` 在师父非金轮法王时会把 `config.jobs["龙象破障"]` 置 nil，但常驻触发器回调仍会触发并索引 nil。给 `get_longxiang_status` / `get_longxiang_progress` / `get_longxiang_pozhang` 三个回调加 `config.jobs["龙象破障"] == nil` 提前返回守卫，任务存在时行为不变。
- **验证**：`verify_typo_fixes.lua` 11 项全过（dofile 真实源码 + 桩：内力低/精力高不误降级、精力低正确 `jiajin 1`、三回调任务不存在时不崩且无副作用、任务存在时逻辑不变）；`hengshan_job_npc_esc` 全局零引用；两仓 58/53 个 lua 语法通过。

> 2026-12-07 16:20：修复 `fight()` 在任务级战斗配置缺失时的崩溃（美女任务实机报错 `fight.lua:198: attempt to index field '?'`）。
- **崩溃原因（1，重要）**：`fight()` 内 6 处直接索引 `config.fight[var.fight.job]`。`var.fight.job` 取自 `config.jobs[global.jid]`，一旦该任务在 `config.fight` 里没有对应项（个人 `char.cfg` 的 `config.fight` 未随任务清单更新时最常见），`config.fight[任务名]` 为 nil，Lua 直接抛 `attempt to index field '?' (a nil value)`。协程当场死掉，但 `trigger.enable_group("fight")` 已经生效、`var.fight` 也没被清理，人物会继续自动出招而任务流程停摆，表现为「发呆」。
- **改法**：新增 `fight_job_config(job)` 统一解析任务配置键——`config.fight` 或其中 `通用` 项缺失时返回 nil（`fight()` 打红字并 `fight_return(2)` 正常收尾，不再崩协程）；任务名非字符串或 `config.fight` 无该项时打黄色告警并回退 `"通用"`，同时把 `var.fight.job` 归一化为实际使用的键。`fight()` 内 6 处索引改用解析后的 `job`。
- **同步加固（1）**：`family_job.lua` 中 `config.fight[config.jobs[global.jid]]` 两处（`jiali` / `jiajin`）同样可能为 nil，改为按「任务项 → 通用项 → 空表」逐级回退，取值为 nil 时不再拼出 `jiali nil`。
- **验证**：`verify_fight_config.lua` 18 项全过（dofile 真实 `config.lua` + 真实 `fight.lua` + 桩环境：正常路径、缺任务项回退通用并告警、未知任务名、`var.fight.job` 为非字符串、缺 `通用` 项返回 2、`config.fight` 整体为 nil 返回 2、`fight_job_config` 四种入参）；另用改动前的 `fight.lua` 复现出与实机完全一致的 `fight.lua:198: attempt to index field '?' (a nil value)`，确认根因。全仓 58 个 lua 语法通过。
- **提示**：个人 `profiles/*/char.cfg` 若没有 `["美女任务"] = {},` 这一项，更新后战斗时会打一行黄色告警并按通用配置作战；想显式配置补上该项即可。

> 2026-12-07 13:09：v2.5 —— 嵩山任务优化。

> 2026-12-07 11:29：v2.4 覆盖更新（八）—— 回退 `regex.match` 的闭包写法，修复 CPU 翻倍与内存水位上涨。
- **`regex.match` 改回表构造器（1，性能回归）**：v2.4 把它改成了"每次调用创建 `pack` 闭包 + `for i = 2, n do mch[i-1] = select(i, ...) end` 逐个取变参"。实测 10 万次调用：单次分配 168 → 208 字节（+24%），200 万次耗时 1.5s → 3.0s（**翻倍**）。该函数在每行回显 × 每个触发器上都要走，3 个号同进程时表现为 CPU 压力上升、回显消费积压；且 Lua 5.1 的堆只增不还 OS，分配率升高直接抬高 RSS 水位（实机反馈 v2.3 挂数小时约 200MB，v2.4 数分钟即 240MB）。
- **改法**：恢复 `local mch = { rex.match(text, "("..pattern..")") }` + `set.remove(mch, 1)`，保留 v2.4 新增的 `mch[0] == nil` 守卫。安全性依据：Mudlet 可选捕获组返回 `false` 而非 `nil`，`{...}` 不会产生 nil 洞，`#mch` 与 `set.remove` 可靠；捕获组映射（`mch[0]`=整行、`mch[1..]`=各组）与闭包版逐项一致。
- **验证**：`verify_regex_match.lua` 19 项全过（从真实源码抽取函数执行：无匹配、无捕获组、正常捕获、`false` 组在首/中/末、空串捕获、与闭包版六种返回值逐项对照一致、单次分配与耗时均不高于闭包版）；全仓 58 个 lua 语法通过。
- **嵩山任务 p3 改用 flyto（1）**：`songshan_job_p3` 原为 `map_adjust("丐帮密道", "关闭")` + `songshan_job_go_zuolengchan("walk")`。`go(dst, mode)` 的 mode 只有三支：`keep` 不动、`walk` 禁用门派接引/过河/丐帮密道、其余（含 `flyto`/nil）全部启用。原写法先手动关闭丐帮密道，再走 walk 分支又关一次，属重复且限制了通行方式。改为注释掉该行、mode 传 `flyto`，由 `go` 统一启用门派接引/过河/大圣/丐帮密道，与 `p1`（不传 mode，落 else 分支）行为一致。

> 2026-12-06 21:26：v2.4 覆盖更新（七）—— 回滚（六）对 `kill_npc` / `hit_npc` 捕获组索引的误改。
- **捕获组索引改回 `l[2]`（2，回归修复）**：（六）把 `kill_npc_list[l[2]]` / `hit_npc_list[l[2]]` 改成 `l[1]`，依据是"模式里只有一个内层捕获组"。实际上两个 `wait_line` 模式开头都有 `^(\S+)\s+- |`，`(\S+)` 才是内层组1（`l[1]`：房间行是房间名、拦截行是 false），NPC 组 `(虚(?:明|通))` / `((?:武将|官兵|明苦|明难))` 是内层组2（`l[2]`）。改成 `l[1]` 后拦截行 `hit_npc_list[false]` 恒为 nil，`hit` 命令回退到 path step 的解析值；`hit ming ku;hit ming nan;enter` 这类多目标路径按顺序解析会停在最后一个 `hit ming nan`，被明苦拦住时反而去打明难。恢复 `l[2]` 查表，保留 `~= nil` 守卫（查不到才保留 path 解析出的原命令）。
- **验证**：`verify_l2.lua` 13 项全过（PCRE 实测捕获分布、房间行/拦截行的 `l[1]`/`l[2]` 取值、`l[1]` 查表落空、`l[2]` 命中、多目标路径纠正、NPC 组为 false 时保留原命令）。

> 2026-12-06 21:13：v2.4 覆盖更新（六）—— 全仓 26 处 `~= false` 逐条审查，修复 2 处捕获组索引错位、加固 2 处。
- **kill_npc / hit_npc 捕获组错位（2，重要）**：`events.lua` 里 `var.go.kill_npc.kill = kill_npc_list[l[2]]`、`var.go.hit_npc.hit = hit_npc_list[l[2]]` 用的是组3，而对应 `wait_line` 模式只有一个内层捕获组（`(虚(?:明|通))` / `((?:武将|官兵|明苦|明难))`），它落在 `l[1]`；`l[2]` 恒为 nil，`nil ~= false` 放行后把 `kill`/`hit` 命令清成 nil，下一行 `wait_line(nil, 180, ...)` 里 `run(nil)` 被 `string.is_empty` 拦下，静默空等 180 秒后返回 -1，整次任务白等 3 分钟失败。改为按 `l[1]` 查表并加 `~= nil` 判断（查不到就保留 1118 行从 path step 解析出的原命令）。
- **phase 4 上岸判断加固（1）**：`go <方向>` 后的 `if l ~= false then` 补 `and l[1] ~= false`，命中"移动暂停"时不再误切 `phase = 3` 并 `run("start")`。
- **regular_dir 判断修正（2）**：`locate.lua` 的 `get_room_id_by_roomsfrom` / `get_room_id_by_roomsto` 里 `i = regular_dir(i)` 后写的是 `if i ~= false`，但 `regular_dir` 只返回 nil（`link_dir[dir] == false` 的特殊命令如 `climb up`、`jump wall`）或字符串，判断恒真、特殊命令没被跳过。改为 `~= nil`。四个调用点传的 `dir` 都非 nil，此前无实际影响，属清理。
- **其余 21 处确认正确**：捕获组未参与（`l[1]`/`l[2]` 为 false 时跳过）、`timer.is_exist`/`is_own` 的 true/false、`wait_line` 的表/false、`state.buff[v]` 的三态语义（nil 表示未知要吃药）均自洽；`ftb_job` 那处本来就是 `~= nil and ~= false` 全判。`== false` 的 460 处全是配置参数，无比较类用法。
- **验证**：2 个改动文件 luac -p 通过、全仓 58 个 lua 全量语法通过；`verify_audit_fix.lua` 15 项全过（新旧写法对照：旧写法命中目标/拦截都清空 kill，新写法分别覆盖与保留；phase4 三种取值；locate 特殊命令计入与排除）。

> 2026-12-06 21:00：v2.4 覆盖更新（五）—— 回滚上一轮对 `ftb_job_get_dest` 的误改。
- **around 判断（1，回归修复）**：上一轮把 `around ~= false` 当成死判断改成 `~= nil and ~= ""`，但 Mudlet 的 `rex.match` 在可选捕获组未参与匹配时返回的是 **false** 而不是 nil（`ftb_job_wait_info` 的模式 `(?:（该处靠近(\S+)）|)` 就是可选分支）。false 会通过新判断进入 `string.split(false, "，")`，实机报 `bad argument #1 to 'find' (string expected, got boolean)`，斧头帮任务在"目的地多于一个且任务未给靠近地点"时直接被打断。改为 `type(around) == "string" and around ~= ""`，nil / false / 空串三种全部跳过，正常字符串路径行为不变。
- **教训**：全仓 `~= false` 有 30 余处，这是 Mudlet 捕获组返回值的通用约定（未参与匹配即 false），不能按标准 Lua `string.match` 的 nil 语义判为死代码。
- **验证**：`verify_ftb_around.lua` 11 项全过（复现 false 放行导致 split 抛错、nil/false/空串三种非法值全部拦下、字符串正常拆分、`{ string.split(...) }` 的嵌套结构保持不变——这层嵌套是给 `set.le` 做子集比较用的）。

> 2026-12-06 20:42：v2.4 覆盖更新（四）—— 复查中确认的 2 处 v2.3 遗留空字段崩溃点修复。
- **获取清单空 place（1）**：`aquire_plan` 直接 `#items[item].place`，而 93 条物品（宝物类武器、草药、矿物、货币，均为 `treasure = true`）没有 `place` 字段，一旦进入获取规划就是 "attempt to get length of a nil value" 打断协程。改为 `#(items[item].place or {})` 走"无法获得"分支并从清单剔除；同函数 `set.copy(items[item].get)` 一并加 `or {}` 兜底。
- **价格空 price（1）**：`prepare_items` 估算开销时 `set.max(items[k].price)`，36 条物品无 `price` 字段，`table.copy(nil)` 内 `pairs(nil)` 直接报错。改为 `set.max(items[k].price or {})`，无价格按 0 计。
- **验证**：2 个改动文件 luac -p 通过；`verify_guard.lua` 9 项全过（旧写法在 nil 字段上确实抛错、新写法三种物品形态——无字段/有字段/空表——均正确分类，混合清单的 money 计算不崩溃）。

> 2026-12-06 20:27：v2.4 覆盖更新（三）—— 以 tag v2.3（长期稳定版）为基线复查 v2.3→v2.4 全部改动，修复 5 处改错/隐患。
- **集合比较语义（1，重要）**：`set.le` 在 v2.4 被改成"两集合互含"（末尾 `#table.keys(s)+#s == 0`），而 v2.3 的 `>= 0` 实为恒真、语义是"a 包含于 b"（子集）。语义变化影响两个调用点：`locate.lua` 的 `get_room_id_by_around`（斧头帮目的地按"该处靠近"收窄几乎恒失败，退回第一个目的地）与 `action.lua` 的 `search_room`（"当前房间挪到队尾"失效，每次搜索多跑一遍当前房间）。恢复为循环后直接 `return true`。
- **正则未匹配返回值（1，重要）**：`regex.match` 的 `pack` 只在实参个数为 0 时返回 nil；若 `rex.match` 返回单个 nil 则得到空表（truthy），使 `trigger.lua` 的 `global.regex == nil` 守卫失效、`search_room` 把每行都当命中、`hujia`/`was`/`zhian` 对 `string.lower(nil)` 报错。改为 `mch == nil or mch[0] == nil` 一律返回 nil，两种返回个数下都与 v2.3 等价，同时保留 nil 洞不错位的修复。
- **重试溢出挂起（1）**：`wait_line_resume` 重试超过 50 次后只清状态不唤醒协程，任务会静默永久卡死（v2.3 是空转）。超限时若协程仍 suspended 则 `coroutine.resume(thread)` 唤醒，`wait_line` 按超时返回 false。
- **手动描述无法覆盖（1）**：`admin.lua` 的 `add_yun_desc` 遇到同名触发器直接 `return`，导致 alias `addyun` 只能新增、改错描述得先删触发器。改为先 `trigger.delete` 再重新添加，正确与错误的描述都可以覆盖。
- **复核后未改（2）**：`duobao_job_p3` 奖励行末尾的全角引号是游戏原始回显，按实际文字保留；`events.lua` 的 `knock_lou` 两条模式是 `wait_line` 的**顺序匹配多参数**（各自独立注册触发器），v2.4 补的 `|` 已让第二个模式的三条备选正确分开，第一个模式再加 `|` 会变成"空备选匹配任意行"，故不动。
- **验证**：5 个改动文件 luac -p 全部通过；`verify_review.lua` 29 项全过（`set.le` 六种子集场景、`regex.match` 两种未匹配返回个数 + nil 洞对齐、`add_yun_desc` 覆盖与首次添加、`wait_line_resume` 超限唤醒与未超限续排、`qu_exec` 命令格式与 `deposit` 一致性）。

> 2026-12-06 19:42：v2.4 覆盖更新（二）—— 业务主干（script/game、script/control）审查后修复 8 处。
- **不可获取装备（1）**：`items.lua` 中 9 件无法正常采购/击杀获取的装备（破军服、军服、环状甲、板状甲、锁子甲、云龙铠甲、唐猊铠甲、高筒钢靴、《金蛇秘笈》）统一改为 `place = {}`、`price = {}`（与《紫霞秘笈》一致）；`aquire_plan` 补 `get` 未定义的 nil 守卫（原来 `set.shift({})` 取到 nil，会以 `table index is nil` 直接打断协程），并把无法获取的物品从待办清单剔除，不再让 `aquire` 恒返回 1 反复触发重置。
- **容器内食物/饮品（2）**：`feed_eat_exec` / `feed_drink_exec` 里的 `elseif msg ~= true` 是死代码（`is_own` 只返回 true/false，永不返回容器名），容器里的食物永远取不出来。新增 `get_item_container_key()` 定位所在容器、`feed_from_container()` 取出并按 `take_drugs_exec` 的既有写法补记背包与扣减容器；`feed_choose_eat` 补 nil 守卫。
- **回存命令（1）**：`qu_exec` 回存写成 `cun 名称:id`（如 `cun 黄金:gold`），不是游戏的命令格式，改为 `cun 1 "..v.id`（与 `deposit` 的 `cun <数量> <货币id>` 两参数形式一致），不再空等 30 秒后返回 -1。
- **nil 比较（1）**：`prepare_items` 的 `jiudai_box.stage < 5` 中 `stage` 会被 `get_item_container` 置 nil（nil 与数字比较报错），改为 `(stage or 0)`。
- **wield 状态隔离（1）**：`info.lua` 背包扫描的临时表由 `var.wield` 改名为 `var.wield_scan`，不再与 `fight.lua` 装备流程的同名全局共用（`wield_position` 遇到"你身上没有这样东西"会调 `run_i()` 触发扫描，把 `var.wield` 清成 nil 后回读 `var.wield.weapon` 崩溃）。
- **调试残留（1）**：删除 `look_container` 里的 `if true then return -1 end`。
- **复核后未改（2）**：`go()` 到当前所在房间实测返回 0（`get_path` cost=0，`wait_line` 等的是 `set 移动完成` 的回显而非空指令），不会 30 秒超时；`var.wield` 冲突在常规路径不触发（`get_carryon_summary`/`get_carryon_item_end` 等触发器只在 `id` 采集期间启用），按"不误改"原则仅做改名隔离。
- **验证**：5 个改动文件 luac -p 全部通过；`verify_biz.lua` 26 项功能模拟全过（9 件装备字段、aquire_plan 不崩且剔除清单、容器定位/取出/记账三种情形、feed_choose_eat 守卫、stage nil 比较、wield 状态隔离）。

> 2026-12-06 19:11：v2.4 覆盖更新 —— 任务层（script/jobs）逐文件审查后修复 12 处 + 夺宝交付分支清理。
- **高优先级（3）**：`duobao_job_p3` 删除中间确认行 `^你给摘星子一件宝贝。$` 备选（给物品时先输出该行，命中后落进 else 分支被误判失败走放弃）；`mojin_online` 触发器回调不再直接调用 `mojin_job_p5()`（回调跑在 Mudlet 主线程，p5 内的 wait_line 直接返回 false，等于主线程改 active/挂冷却/写统计与仍卡在 p2 的协程互相覆盖），改为置 `config.jobs["摸金任务"].number_fail` 标志，由 p2 以 3 秒粒度轮询接管，总超时仍为 30 秒；`baohu_job_p2` 的 `net_retry` 由函数局部变量改为 `config.jobs["保护任务"].net_retry` 持久化（原每次超时递归重入都归零，MAX_RETRY 保护失效、网络持续超时无限重试），`baohu_clear_state` 一并清零。
- **中优先级（5）**：14 个任务文件共 14 处 `set.last(automation.statistics).result` 改为 `local last` + `last ~= nil` + `last.name == 任务名` 守卫（`automation.statistics` 首次运行/整点归档时可为空数组，原写法索引 nil 直接抛错中断 job_return）；`regex.match` 改为 `mch[0] = select(1, ...)` 后顺序赋值，不再用 `set.remove` 移位（遇可选捕获组形成的 nil 洞时，`#mch` 停在洞前导致洞后捕获错位，`get_matches(4)` 取到 nil）；`ftb_job_get_dest` 的 `around ~= false` 死判断改为 `~= nil and ~= ""`（`get_matches(3)` 对应触发器可选组，不参与即为 nil，`string.split(nil, "，")` 直接崩）；5 处 `go()` 返回负数被当"跳过房间"吞掉，改为 `rc < 0` 直接上抛（was_job / weekjob_yaofan ×2 / xuncheng / zhongzi）；`zhian_job` 背负目标的内层 `while true` 加 10 轮上限，超限转 p5 放弃（原三次 get 全超时会永久循环）。
- **低优先级（5）**：`xuncheng` / `xunshan` 删除重复的 `get_enemy_id` 二次调用（两次完全相同，第二次无意义）；`xuncheng_xuncha` 巡查超时改为返回 2，由 p2 统一调一次 p4（原 xuncha 内部已调 p4 返回 1，p2 又当"战斗失败"再调一次，双重 ask 放弃 + 双重算冷却）；`zhian_job` 7 处 message 里 `tostring(rc)` 的 rc 是未定义全局（日志恒为 nil），删除该参数段并修正 `follow_target` 误写为 lost_search 的函数名；`xunzhuang_job` 删除从未被读取的 `exclude` 死字段（初始化/重置共 3 处）；`longxiang_pozhang` 注册改用遍历查找替代 `config.jobs[2]` 下标比对，重复加载不再重复插入。
- **验证**：20 个改动文件 luac -p 全部通过；regex nil 洞捕获不错位、baohu net_retry 连续超时 3 次收敛、longxiang 幂等注册（含已存在于其它位置）、空 statistics 守卫短路、mojin 失败标志 2 轮内跳出等功能模拟全部通过。无计数空转（kunlun/duoshou/girl/chujian 等）、hujia 模式串尾锚、girl_p2 超时读行、recover/fight 递归深度属设计需要，本轮未改。

> 2026-12-06 18:26：v2.4 —— 全量业务级代码审查后集中修复 19 处。
- **逻辑 Bug（5）**：`set.le` 恒真条件 `>= 0` 改 `== 0`（search_room 区域判定与相邻房校验恢复正确过滤）；`knock_lou` 失败模式串补 `|` 分隔（"吊篮正在运转过程中，请稍候。"可正常匹配进入重试）；`table.load` 加载失败返回 nil 而非崩溃（status.lua 缺失/损坏时 `or {}` 守卫真正生效）；`drop_stack` 先算 min 再分别扣减（carry.count 不再误用已减后的 drop.count）；`add_yun_desc` 已存在记录时警告后 return（不再继续覆盖保存）。
- **防御性（5）**：`prepare_items_obtain` 备件链递归携带 visited 集防环；`hotel` 二次取款后铜钱索引加 nil 防护；`feima_job_get_dir` 递归返回 -1 时直接上抛（不再发出 "gan che to -1" 错误命令）；`feima_job_arrive` 裸等子线程改用 `feima_wait_thread_suspend(10)`；`skills_dazuo` 局部变量改名消除全局遮蔽并加 nil 守卫、空桩 `xue()` 删除、`lian_exec` 两处 `rc` 补 local。
- **低级（9）**：`string.similar` 未完成死代码删除；`set.extend` 补返回值；`table.deepcopy` 加 seen 循环引用保护；`regex.match` 改用 `select("#", ...)` 打包保留 nil 捕获并删除死代码 `trigger_regex`；`wait_line_resume` 0s 重试链加 50 次上限；`timer.add` OneShot 分支支持 function send；`trigger.add` order 越界收敛到 100；`family_job_select_enemy` 敌方门派缺配置时 nil 兜底；`statistics_get_range` 统计日期缺失时跳过历史归档扫描（避免 1970 起约 50 万次 io.exists 慢循环）。
- **验证**：15 个改动文件 luac -p 全部通过；set.le 判等/子集拒绝、set.extend 返回值、deepcopy 自环与互环、table.load 缺失文件返回 nil、nil 捕获保留等功能模拟全部通过。statistics 归档注释、recover/fight 递归深度、lian_exec "正忙着呢" 重试等属设计需要，本轮未改。

> 2026-12-06 15:27：v2.3 —— 摸金颜色采集移植 v1.0 color_line 模块 + pinyin 按需加载。
- **color_line 模块入库**：从 v1.0 移植 `script/base/color_line.lua`（纯 Lua：decho/ANSI 解析、锚点背景判定 `bits_original`、单白色字符提取 `white_char`）与 `client.lua` 的 `color_line_source()`（优先 `copy2decho`，失败退 `getCurrentLine()`），Mudlet 依赖收敛到 client 一处。
- **摸金识别改造**：`weekjob_mojin.lua` 头部 `require "color_line"`；`mojin_online` 数字点阵采集与 `mojin_get_info` 纸条白色字符提取改用 color_line（背景锚点自适应，游戏调背景色不再失效）；点阵字典、`flip_bits` 反相匹配与识别失败直接转 `mojin_job_p5()` 的失败路径保持不变。
- **pinyin 按需加载**：`main.lua` 移除全局 `require "pinyin"`，改为 `weekjob_cjg.lua` 头部按需加载（参考 v1.0）；软重置时 `package.loaded` 清理后由任务文件重新加载恢复。
- **验证**：5 个改动文件 luac 语法校验通过；color_line 端到端功能模拟通过（decho/ANSI 解析、锚点点阵还原、7 行组装识别数字 8、反相场景兜底、白色字符单/多/无三场景、无来源降级）；weekjob_cjg 真实文件加载链验证 `require "pinyin"` 与 `get_pinyin_combinations("长沙")` 正常。
- **性能影响**：颜色识别仅每周摸金任务少数几行触发，非热路径，两方案单次开销均在毫秒级以下，对整体挂机无可感知影响。

> 2026-12-06 13:42：v2.2 tag 随最新提交前移 + README 清理。
- **v2.2 前移**：主线 v2.2 tag 由 bc2379f 前移到最新提交（含 12-07 九项移植），此后主线 v2.2 保持随最新提交更新；lite 的 v2.2 同步随 lite HEAD 前移。下载链接不变，zip 内容自动为最新代码。下文历史记录中的"v2.2=bc2379f"为改名当天快照，非当前指向。
- **README 清理**：开头介绍段的旧 tag 体系说法（"基于 v5.0 最初版，对应 tag v5.6"）更新为当前 v2.x 体系与分支布局；v2.2 下载行描述补充九项移植内容。主分支曾用名 JHL-mudlet，现已更名为 **mudlet**，历史记录中提到的 JHL-mudlet / V4.0 均指相应分支的改名前名称。

> 2026-12-06 13:15：移植 v1.0 剩余业务加固（9 项）。
- **防崩溃守卫**：藏经阁 `online()` 数字识别缺块时不再索引 nil 崩溃（`blocks[p][r]` 为 nil 直接判不匹配）；`check_arm()` 增加 profile / talent / name 未加载守卫；`admin.add_yun_desc()` 的 `status_triggers` 读取补 `or {}`（与 v2.2 已修的 info.lua 同类漏网点）；`statistics_summary()` 对损坏统计条目跳过不再直接索引崩溃。
- **防死循环**：`string.split` 增加 `d == nil` / `d == ""` 守卫（空分隔符原实现会死循环）；纯练功模式 `flow_prepare_job` 连续失败 20 次执行重置、准备途中检测到已启用任务立即回任务流程、正常练功后 1 秒节流。
- **寻路增强**：`one_step_get_dir()` 支持 `link_dir` 特殊出口键映射（如 `knock gate;north` → north，`out2048` → out）与中文描述出口归一（`北` → north），并按映射取得正确的目标房间号（此前一律取 `links[dir]`，特殊出口场景取空导致移动失败）。所依赖的 `link_dir` 数据表两版本就一致，仅补算法。
- **背包快照回滚**：读取背包清单（`i` 命令）开始时对 inventory / container 做快照并挂 5 秒一次性恢复定时器，读取正常结束则撤销；被中断（断线、触发丢失）则自动回滚旧数据，防止背包数据被截半损坏。
- **基础库加固**：`set.combine` 增加 `n < 0` / `n > #s` 守卫，`set.is_empty` / `set.is_set` / `table.is_empty` 增加类型守卫，`table.save` 对 nil / 非表入参先守卫后写文件；以上对现有正常调用行为完全不变。
- 以上 9 项均来自 v1.0（性能优化版）业务层，经 luac 语法校验与 lua5.1 功能模拟逐项验证通过，不引入任何性能框架改动。

> 2026-12-06 12:34：tag 体系重排（v5.x → v2.x）。
- **tag 重排**：删除性能线旧 tag v2.0 / v2.1 / v3.5 / v4.0 与主分支线 v5.5 / v5.6；改名 v4.0.1 → **v1.0**（性能优化版，性能线 OptimizePerformance 分支）、v5.0 → **v2.0**（最初版）、v5.7 → **v2.1**、v5.8 → **v2.2**（当前版本）。改名仅更新 tag 对象内部名称，tagger 日期与注记均保留；下载清单同步更新。历史记录中提到的 v5.x tag 均对应本次改名前的名称。
- **命名对应**：v1.0=ca97e650（原 v4.0.1）、v2.0=735dbd2（原 v5.0，最初版）、v2.1=626060e（原 v5.7）、v2.2=bc2379f（原 v5.8）。

> 2026-12-06 12:28：性能线分支改名。
- **分支改名**：性能线分支 V4.0 更名为 **OptimizePerformance**（git 分支名不允许空格，"Optimize performance" 改用驼峰拼写）；分支指向的提交（6f579e8）、内容与 tag（v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1）均不变，冻结状态不变。历史记录中提到的"V4.0 分支"均指本分支（改名前名称）。

> 2026-12-06 12:07：v5.8 —— 移植 V4.0 业务层修复（P0 bug 修复 + P1 稳定性 + P2 增强）。
- **取药分支反转修复**：`script/game/recover.lua` 的 `take_drugs_exec` "中拿出"判断去掉 `not`（v1.0 原始 bug：取药成功不记账、失败反而记账并可能 nil 崩溃），失败路径改为清空容器条目。
- **恢复链递归上限**：`yun_regenerate` / `yun_recover` / `wait_recover` / `dulong_yun_cure` 增加 50 层递归上限（超限返回 -1），挂机无人值守不再可能无限递归；`wait_recover` 基线改为进入函数时快照、`dulong_yun_cure` 疗精等待 pattern 补"你已经在运功中了"并以 `state.js >= state.js_max` 判完成。
- **渡口路径节点修复**：`script/gps/events.lua` 汉水北岸渡口 else 分支改更新 `path[1048]`（原写错为 `path[1049]`，腐蚀路径数据）；`jump_boat` / `walk_ice` 的 `carryon.wield ~= ""` 恒真判断改为 `carryon.wield[1] ~= ""`（空手不再误发 unwield）。
- **战斗掉武器 nil 保护**：`script/game/fight.lua` 的 `fight_lost_weapon` 增加 `v ~= "" and items[v] ~= nil` 保护，计数改 `(count or 0) - 1` 且 `cnt <= 0` 判空。
- **胡家任务**：CD timer 挂载组名对齐为 `hujia_job_cd`（原泄漏无法清理）；`^什么?$` 转义为 `^什么\?`；look/ask 等待 1s 放宽为 3s/5s。
- **蒙面任务**：3 处 `timer.delete_group` 组名对齐为 `mengmian_cd`。
- **夺宝任务**：3 处触发器组名对齐为 `duobao_fight`；搜索前 `map_adjust` 禁用跨区边、结束恢复启用；`go(room)` / `go(2198)` 改 "keep" 模式（配合 `go(dst,"keep")` 新增支持）。
- **锄奸/寻访任务**：`var.job` 初值对齐后续判断（`"锄奸任务"` / `"寻访任务"`），首跑清理与统计分支恢复生效。
- **门派任务**：`enable_family_job` 增加 `family_info[profile.family] or {}` 保护，6 个战斗触发 pattern 不再因无家族数据 nil 崩溃。
- **自动化重置防死循环**：`script/control/flow.lua` 的 `automation_reset_die` / `automation_reset_connect` 增加 retry 参数（≥20 次或超时 → `automation_reset()` 整包重置）；登录等待加 30s deadline；`reduce_exp` 增加 `var.job` nil 保护。
- **`/自定义命令` 保护**：`script/frame/alias.lua` 的 lua 别名增加 loadstring 失败与 pcall 保护，语法/运行错误只显示错误信息不再崩协程。
- **飞马线程等待超时**：`script/jobs/feima_job.lua` 新增 `feima_wait_thread_suspend(timeout)`（10s 兜底）替换两处无限等待，防任务卡死在悬空协程。
- **灵鹫宫求助超时重试**：`msg1/msg2` 等待超时改回 `lingjiu_job_p4()` 重试不再卡死。
- **斧头帮自动激活**：任务状态冲突/无任务时补 180s 定时器自动激活（`timer.is_exist` 防重复）。
- **龙象破障守卫**：job 名守卫、wield 失败走 `longxiang_pozhang_return(-1)` 清理、结束路径 `active = false`。
- **保护任务判缺席**：`script/jobs/baohu_job.lua` 3 处把"现在的状况没有办法给你任何答覆"与"这里没有"同口径判为缺席。
- **美女任务排空**：`script/jobs/girl_job.lua` 的 `id here` 输出改为逐行读到静默（0.5s 超时）为止，去掉 2s 总 deadline，防输出晚到漏匹配。
- **地图健壮性**：`script/gps/gps.lua` 的 `go` / `gonext` 新增 "keep" 模式（跳过 map_adjust 调整）；`script/gps/template.lua` 地图加载失败自动重载、`map_attr` 初始化保护；`script/game/info.lua` 的 `status_triggers` 加 `or {}` 保护。

> 2026-12-06 11:17：stat 显示靠左对齐。
- **stat 显示对齐**：`script/control/statistics.lua` 的统计概览与明细列表改用 `stat_row` 靠左对齐（移植 V4.0 的 `dispw/ljw/trim_tail/stat_row`，按中文显示宽度补齐），替换原 `string.format` 的右对齐数字列。
- **stat 换行修复**：概览列宽由原方案（总宽 123，超出控制台宽度导致折行）收窄为 V4.0 的窄列方案（总宽 106），效率合并为单列"效率/时"（去掉 " / " 前缀）；同日首次对齐版中总计行效率内容超列宽与相邻列粘连的问题一并修正。
- **stat 样式对齐 V4.0**：概览进一步对齐 V4.0 的最终效果——效率为纯数值（`exp*3600000/时间跨度`，保留两位小数，不再区分"每秒/每小时"），新增 `format_elapsed`（0 或负值显示"1秒内"）并用于概览与明细的用时列，列宽取 V4.0 原版（总宽 94）；标题行尾部空白裁剪、重置/重连/死亡/发呆次数行改 `stat_row` 输出；概览聚合逻辑同步 V4.0（先按记录出现、再按已启用任务补行）。`statistics_get_range` 的历史文件加载等主线自有特性保持不变。

> 2026-12-06 10:46：v5.7 —— 摸金数字识别增强。
- **摸金识别增强**：`script/jobs/weekjob_mojin.lua` 的 `match()` 移植 V4.0 的 `flip_bits` 反相匹配（点阵既比对原色图案也比对颜色反相图案），仅此一处；不引入 `color_line` 模块、不改触发器交互，颜色提取与识别失败流程保持原样。经模拟验证：9 个原图案识别不受影响、反相图案全部命中正确数字、反相图案与原图案无跨数字碰撞。

> 2026-12-06 10:35：主分支 tag 重命名。
- **tag 重命名**：主分支线 v1.0 / v1.5 / v1.6 分别更名为 **v5.0 / v5.5 / v5.6**（tag 对象与指向的提交均未变，原注记保留），下载链接同步更新；V4.0 分支的 v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1 保持不变。

> 2026-12-06 09:33：tag 归属定稿。
- **tag 归属**：主分支 `JHL-mudlet` 保留 v1.0 / v1.5 / v1.6 三个下载版本；V4.0 分支保留 v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1。其中 v1.5、v2.0、v2.1 指向 mudlet 线历史重建前的旧历史提交（不在任何现存分支上，靠 tag 归档，下载链接有效）。

> 2026-12-06 09:27：flood 统一调整为 40。
- **flood=40**：`script/control/config.lua` 的 `flood` 由 30 调整为 40，完整版与 lite 统一；V4.0 分支（flood=60）冻结不受影响。

> 2026-12-06 08:54：README 清理 —— 删除失效下载链接与错误说法。
- **下载链接修正**：机器人下载原指向旧域名 `zhenzh/JHL` 及已不存在的 `mudlet`/`tintin` 分支归档；改为 v1.6 / v1.5 / v1.0 三个 tag 归档下载链接（jellysto/JHL）。
- **移除 Tintin++ 安装章节**：仓库自 v1.0 起即不含 tintin/docker 相关文件，整章安装指引与"Tintin++ 90% 已完成"的说法与代码不符；支持状态中 Mushclient / Tintin++ 调整为待扩展。

> 2026-12-06 07:42：v1.6 —— 基于 v1.0 移植三批业务修复。
- **第1批（v1.0→v1.5 历史修复）**：girl_job 等待窗口/目的地判空与"什么?"匹配、ask 无应答不超时（baohu/chujian/yapu）、recover 重试上限与只重试不重跑、 statistics 概览口径与 i.name 保护、char.cfg 加载失败禁止自动启动、重连快照 pcall/yield 修正、负数天符合条件的正则。
- **第2批（code review 业务 bug）**：open_door 失败分支+重试上限、baohu p1 兜底、换钱到账货币改累加+nil 保护、is_fighting 超时删触发器、屠龙刀 id 与矿石名修正、chs2num 支持"两"、skills 三处判空与形参阈值、recover 两处"中断事件"返回、逃跑重试上限、住店推进 id、方向表补 in/left/right、恒山放弃计"放弃"、巡庄持久计数、夺兽大小写与 busy 上限、统计概览以记录为准、get_lines(-3) 判空、巡城 remove jian zhang、采花子索贿提示、visit 定时器清理、气血阈值去平方。
- **第3批（低危工具函数）**：tohms 跨年、decimal 负数对称、show 的 `<` 转义。
- **验证**：全量 53 个 Lua 文件通过 `luac5.1 -p` 语法检查；decimal/tohms/chs2num/换钱逻辑功能模拟测试通过。
- **移除未使用的 UI 代码**：删除 `script/ui.lua`（Geyser 壁纸/地图窗/信息栏/状态血条，未被 main.lua 加载）与 `script/image/` 图片资源，并移除 `client.lua` 中仅供 UI 使用的 `window_size()`。
- **console 缓冲调整为 3000,300**：`setConsoleBufferSize` 由 v1.0 的 5000,500 改为 3000,300。
- **chs2num 修正"两"字**：第2批移植的 `gsub(s,"两","二")` 把量词"两"当数字 2（如"三十二两"→52）；改为删除量词，使"三十二两"=32、"二十二两"=22、"一两"=1。已验证"三十二两黄金换二十二两白银"端到端识别与到账正确（trigger 传入纯中文数字，此改为直接传入含"两"字符串时的加固）。