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
  - [v2.3](https://github.com/jellysto/JHL/archive/refs/tags/v2.3.zip) —— 业务修复版，当前版本（摸金颜色采集移植 v1.0 color_line 模块 + pinyin 改为藏经阁任务内按需加载）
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

本仓库默认分支为 **mudlet**，基于最初版代码（现 tag **v2.0**）逐条移植纯业务 bug 修复，不引入任何性能框架改动（触发引擎、路径/编译缓存、GC 调优、日志惰性化均保持最初版原样），以保持最初版的资源占用特性。当前版本 tag 为 **v2.2**（随最新提交更新）。性能优化版在 **OptimizePerformance** 分支（tag v1.0），冻结维护。console 缓冲按当前配置调整为 `setConsoleBufferSize(3000, 300)`。

> 2026-12-07：v2.3 —— 摸金颜色采集移植 v1.0 color_line 模块 + pinyin 按需加载。
- **color_line 模块入库**：从 v1.0 移植 `script/base/color_line.lua`（纯 Lua：decho/ANSI 解析、锚点背景判定 `bits_original`、单白色字符提取 `white_char`）与 `client.lua` 的 `color_line_source()`（优先 `copy2decho`，失败退 `getCurrentLine()`），Mudlet 依赖收敛到 client 一处。
- **摸金识别改造**：`weekjob_mojin.lua` 头部 `require "color_line"`；`mojin_online` 数字点阵采集与 `mojin_get_info` 纸条白色字符提取改用 color_line（背景锚点自适应，游戏调背景色不再失效）；点阵字典、`flip_bits` 反相匹配与识别失败直接转 `mojin_job_p5()` 的失败路径保持不变。
- **pinyin 按需加载**：`main.lua` 移除全局 `require "pinyin"`，改为 `weekjob_cjg.lua` 头部按需加载（参考 v1.0）；软重置时 `package.loaded` 清理后由任务文件重新加载恢复。
- **验证**：5 个改动文件 luac 语法校验通过；color_line 端到端功能模拟通过（decho/ANSI 解析、锚点点阵还原、7 行组装识别数字 8、反相场景兜底、白色字符单/多/无三场景、无来源降级）；weekjob_cjg 真实文件加载链验证 `require "pinyin"` 与 `get_pinyin_combinations("长沙")` 正常。
- **性能影响**：颜色识别仅每周摸金任务少数几行触发，非热路径，两方案单次开销均在毫秒级以下，对整体挂机无可感知影响。

> 2026-12-07：v2.2 tag 随最新提交前移 + README 清理。
- **v2.2 前移**：主线 v2.2 tag 由 bc2379f 前移到最新提交（含 12-07 九项移植），此后主线 v2.2 保持随最新提交更新；lite 的 v2.2 同步随 lite HEAD 前移。下载链接不变，zip 内容自动为最新代码。下文历史记录中的"v2.2=bc2379f"为改名当天快照，非当前指向。
- **README 清理**：开头介绍段的旧 tag 体系说法（"基于 v5.0 最初版，对应 tag v5.6"）更新为当前 v2.x 体系与分支布局；v2.2 下载行描述补充九项移植内容。主分支曾用名 JHL-mudlet，现已更名为 **mudlet**，历史记录中提到的 JHL-mudlet / V4.0 均指相应分支的改名前名称。

> 2026-12-07：移植 v1.0 剩余业务加固（9 项）。
- **防崩溃守卫**：藏经阁 `online()` 数字识别缺块时不再索引 nil 崩溃（`blocks[p][r]` 为 nil 直接判不匹配）；`check_arm()` 增加 profile / talent / name 未加载守卫；`admin.add_yun_desc()` 的 `status_triggers` 读取补 `or {}`（与 v2.2 已修的 info.lua 同类漏网点）；`statistics_summary()` 对损坏统计条目跳过不再直接索引崩溃。
- **防死循环**：`string.split` 增加 `d == nil` / `d == ""` 守卫（空分隔符原实现会死循环）；纯练功模式 `flow_prepare_job` 连续失败 20 次执行重置、准备途中检测到已启用任务立即回任务流程、正常练功后 1 秒节流。
- **寻路增强**：`one_step_get_dir()` 支持 `link_dir` 特殊出口键映射（如 `knock gate;north` → north，`out2048` → out）与中文描述出口归一（`北` → north），并按映射取得正确的目标房间号（此前一律取 `links[dir]`，特殊出口场景取空导致移动失败）。所依赖的 `link_dir` 数据表两版本就一致，仅补算法。
- **背包快照回滚**：读取背包清单（`i` 命令）开始时对 inventory / container 做快照并挂 5 秒一次性恢复定时器，读取正常结束则撤销；被中断（断线、触发丢失）则自动回滚旧数据，防止背包数据被截半损坏。
- **基础库加固**：`set.combine` 增加 `n < 0` / `n > #s` 守卫，`set.is_empty` / `set.is_set` / `table.is_empty` 增加类型守卫，`table.save` 对 nil / 非表入参先守卫后写文件；以上对现有正常调用行为完全不变。
- 以上 9 项均来自 v1.0（性能优化版）业务层，经 luac 语法校验与 lua5.1 功能模拟逐项验证通过，不引入任何性能框架改动。

> 2026-12-06：tag 体系重排（v5.x → v2.x）。
- **tag 重排**：删除性能线旧 tag v2.0 / v2.1 / v3.5 / v4.0 与主分支线 v5.5 / v5.6；改名 v4.0.1 → **v1.0**（性能优化版，性能线 OptimizePerformance 分支）、v5.0 → **v2.0**（最初版）、v5.7 → **v2.1**、v5.8 → **v2.2**（当前版本）。改名仅更新 tag 对象内部名称，tagger 日期与注记均保留；下载清单同步更新。历史记录中提到的 v5.x tag 均对应本次改名前的名称。
- **命名对应**：v1.0=ca97e650（原 v4.0.1）、v2.0=735dbd2（原 v5.0，最初版）、v2.1=626060e（原 v5.7）、v2.2=bc2379f（原 v5.8）。

> 2026-12-06：性能线分支改名。
- **分支改名**：性能线分支 V4.0 更名为 **OptimizePerformance**（git 分支名不允许空格，"Optimize performance" 改用驼峰拼写）；分支指向的提交（6f579e8）、内容与 tag（v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1）均不变，冻结状态不变。历史记录中提到的"V4.0 分支"均指本分支（改名前名称）。

> 2026-12-06：v5.8 —— 移植 V4.0 业务层修复（P0 bug 修复 + P1 稳定性 + P2 增强）。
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

> 2026-12-06：stat 显示靠左对齐。
- **stat 显示对齐**：`script/control/statistics.lua` 的统计概览与明细列表改用 `stat_row` 靠左对齐（移植 V4.0 的 `dispw/ljw/trim_tail/stat_row`，按中文显示宽度补齐），替换原 `string.format` 的右对齐数字列。
- **stat 换行修复**：概览列宽由原方案（总宽 123，超出控制台宽度导致折行）收窄为 V4.0 的窄列方案（总宽 106），效率合并为单列"效率/时"（去掉 " / " 前缀）；同日首次对齐版中总计行效率内容超列宽与相邻列粘连的问题一并修正。
- **stat 样式对齐 V4.0**：概览进一步对齐 V4.0 的最终效果——效率为纯数值（`exp*3600000/时间跨度`，保留两位小数，不再区分"每秒/每小时"），新增 `format_elapsed`（0 或负值显示"1秒内"）并用于概览与明细的用时列，列宽取 V4.0 原版（总宽 94）；标题行尾部空白裁剪、重置/重连/死亡/发呆次数行改 `stat_row` 输出；概览聚合逻辑同步 V4.0（先按记录出现、再按已启用任务补行）。`statistics_get_range` 的历史文件加载等主线自有特性保持不变。

> 2026-12-06：v5.7 —— 摸金数字识别增强。
- **摸金识别增强**：`script/jobs/weekjob_mojin.lua` 的 `match()` 移植 V4.0 的 `flip_bits` 反相匹配（点阵既比对原色图案也比对颜色反相图案），仅此一处；不引入 `color_line` 模块、不改触发器交互，颜色提取与识别失败流程保持原样。经模拟验证：9 个原图案识别不受影响、反相图案全部命中正确数字、反相图案与原图案无跨数字碰撞。

> 2026-12-06：主分支 tag 重命名。
- **tag 重命名**：主分支线 v1.0 / v1.5 / v1.6 分别更名为 **v5.0 / v5.5 / v5.6**（tag 对象与指向的提交均未变，原注记保留），下载链接同步更新；V4.0 分支的 v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1 保持不变。

> 2026-12-06：tag 归属定稿。
- **tag 归属**：主分支 `JHL-mudlet` 保留 v1.0 / v1.5 / v1.6 三个下载版本；V4.0 分支保留 v2.0 / v2.1 / v3.5 / v4.0 / v4.0.1。其中 v1.5、v2.0、v2.1 指向 mudlet 线历史重建前的旧历史提交（不在任何现存分支上，靠 tag 归档，下载链接有效）。

> 2026-12-06：flood 统一调整为 40。
- **flood=40**：`script/control/config.lua` 的 `flood` 由 30 调整为 40，完整版与 lite 统一；V4.0 分支（flood=60）冻结不受影响。

> 2026-12-06：README 清理 —— 删除失效下载链接与错误说法。
- **下载链接修正**：机器人下载原指向旧域名 `zhenzh/JHL` 及已不存在的 `mudlet`/`tintin` 分支归档；改为 v1.6 / v1.5 / v1.0 三个 tag 归档下载链接（jellysto/JHL）。
- **移除 Tintin++ 安装章节**：仓库自 v1.0 起即不含 tintin/docker 相关文件，整章安装指引与"Tintin++ 90% 已完成"的说法与代码不符；支持状态中 Mushclient / Tintin++ 调整为待扩展。

> 2026-12-06：v1.6 —— 基于 v1.0 移植三批业务修复。
- **第1批（v1.0→v1.5 历史修复）**：girl_job 等待窗口/目的地判空与"什么?"匹配、ask 无应答不超时（baohu/chujian/yapu）、recover 重试上限与只重试不重跑、 statistics 概览口径与 i.name 保护、char.cfg 加载失败禁止自动启动、重连快照 pcall/yield 修正、负数天符合条件的正则。
- **第2批（code review 业务 bug）**：open_door 失败分支+重试上限、baohu p1 兜底、换钱到账货币改累加+nil 保护、is_fighting 超时删触发器、屠龙刀 id 与矿石名修正、chs2num 支持"两"、skills 三处判空与形参阈值、recover 两处"中断事件"返回、逃跑重试上限、住店推进 id、方向表补 in/left/right、恒山放弃计"放弃"、巡庄持久计数、夺兽大小写与 busy 上限、统计概览以记录为准、get_lines(-3) 判空、巡城 remove jian zhang、采花子索贿提示、visit 定时器清理、气血阈值去平方。
- **第3批（低危工具函数）**：tohms 跨年、decimal 负数对称、show 的 `<` 转义。
- **验证**：全量 53 个 Lua 文件通过 `luac5.1 -p` 语法检查；decimal/tohms/chs2num/换钱逻辑功能模拟测试通过。
- **移除未使用的 UI 代码**：删除 `script/ui.lua`（Geyser 壁纸/地图窗/信息栏/状态血条，未被 main.lua 加载）与 `script/image/` 图片资源，并移除 `client.lua` 中仅供 UI 使用的 `window_size()`。
- **console 缓冲调整为 3000,300**：`setConsoleBufferSize` 由 v1.0 的 5000,500 改为 3000,300。
- **chs2num 修正"两"字**：第2批移植的 `gsub(s,"两","二")` 把量词"两"当数字 2（如"三十二两"→52）；改为删除量词，使"三十二两"=32、"二十二两"=22、"一两"=1。已验证"三十二两黄金换二十二两白银"端到端识别与到账正确（trigger 传入纯中文数字，此改为直接传入含"两"字符串时的加固）。