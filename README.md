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

本机器人专为中文武侠类 MUD 游戏《江湖路》(8.153.69.75:7777) 制作，为实现游戏过程中全自动无人值守任务。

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

- 下载机器人（精简版：不含摸金、藏经阁、要犯三任务，推荐最新版，历史版本按需选择）：
  - [v2.9.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.0.zip) —— 精简版，当前版本（同步 v2.9.0：新增峨嵋念珠任务脚本并加入任务列表）
  - [v2.8.6](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.6.zip) —— 精简版（同步 v2.8.6：新增风行丹登记，items 表按 group 对齐（同组第一个=对齐、字段间距至少 3 空格），status.lua 按武功分组聚合并支持新条目自动落位）
  - [v2.8.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.5.zip) —— 精简版（同步 v2.8.5：神龙教毒龙打坐目标下调为 max(floor(nl_max/3), 1100)+1，毒龙任务开启新增最大内力>1000 门槛）
  - [v2.8.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.4.zip) —— 精简版（同步 v2.8.4：新增毒龙任务手动开关 config.job_dulong（默认关闭，可在 char.cfg 开启））
  - [v2.8.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.3.zip) —— 精简版（同步 v2.8.3：运功/打坐等待超时 300→120 秒，超时脱忙刷新状态后最多重试 3 次，避开 180 秒看门狗重置）
  - [v2.8.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.2.zip) —— 精简版（同步 v2.8.2：修疗伤链路取药/服药/打坐/运功多处死循环与递归失控，补疗伤失败节流，触发器参数归一）
  - [v2.8.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.1.zip) —— 精简版（同步 v2.8.1：修复同名计时器重复添加崩溃，加固计时器组操作、一次性自续与触发器组表清理）
  - [v2.8.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.0.zip) —— 精简版（同步 v2.8.0：软重置只保留任务 cd 与统计信息，清空全部任务状态并在重建后重新采集数据，仍走软重置路径）
  - [v2.7.6](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.6.zip) —— 精简版（同步 v2.7.6：新增 jifa dodge 轻功有效等级异常检查，为 0 或负数时自动 quit 重连）
  - [v2.7.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.5.zip) —— 精简版（同步 v2.7.5：平叛任务加载提示，清理夺宝等任务脚本的注释与空行）
  - [v2.7.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.4.zip) —— 精简版（同步 v2.7.4：任务遍历遇不可达房间时跳过该房间，不再触发全局脚本重载；飞马镖局 enable 修复与经验冷却）
  - [v2.7.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.3.zip) —— 精简版（同步 v2.7.3：新增「海」地点 3383 并标记 nojob，黯然销魂掌到该处练习）
  - [v2.7.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.2.zip) —— 精简版（同步 v2.7.2：修复臂力检查间隔单位错误，不再每轮多打 score）
  - [v2.7.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.1.zip) —— 精简版（同步 v2.7.1：修复房间物品采集模式，多段名称 NPC 不再漏采）
  - [v2.7.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.0.zip) —— 精简版（同步 v2.7.0：新增毒龙任务）
  - [v2.6.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.6.1.zip) —— 精简版（同步 v2.6.1：钱庄标记 nojob，任务搜索范围统一排除特殊房间）
  - [v2.6.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.6.0.zip) —— 精简版（同步 v2.6.0：新增日月神教平叛任务）
  - [v2.5.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.2.zip) —— 精简版（同步 v2.5.2：嵩山任务抓捕时机优化）
  - [v2.5.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.1.zip) —— 精简版（同步 v2.5.1：稳定性修复）
  - [v2.5.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.0.zip) —— 精简版（同步 v2.5.0：嵩山任务优化）
  - [v2.4.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.4.0.zip) —— 精简版（同步 v2.4.0）
  - [v2.3.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.3.0.zip) —— 精简版（同步 v2.3.0）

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
  - `-f`        可选参数，归零本次会话的重置、重连、死亡、发呆次数统计，并清空任务暂存状态后重新开始

- `reset [-f]` 重置机器人，机器人出错或希望终止全自动时可使用
  - `-f`        可选参数，彻底清空机器人状态（连任务 cd 与统计一并丢弃）；不带参数则与自动重置一致，只保留任务 cd、药效与统计

- `stat [-l|-s] [NUMBER]` 全自动任务信息统计
  - `-l`        可选参数，详细显示统计时间段内完成的所有任务清单
  - `-s`        可选参数，分类显示统计时间段内任务完成情况的概览
  - `NUMBER`    可选参数，需填具体数字，表示希望统计从当前时刻算起，过去多少小时内的任务情况

## 版本与修复记录

本仓库默认分支为 **mudlet**，基于最初版代码（现 tag **v2.0.0**）逐条移植纯业务 bug 修复，不引入任何性能框架改动（触发引擎、路径/编译缓存、GC 调优、日志惰性化均保持最初版原样），以保持最初版的资源占用特性。当前版本 tag 为 **v2.9.0**。性能优化版在 **OptimizePerformance** 分支（tag v1.0.0），冻结维护。console 缓冲按当前配置调整为 `setConsoleBufferSize(3000, 300)`。

> 2026-12-18
- **修复念珠任务报仇搜贼误 look 物品**：`nianzhu_find_bandit()` 原在无绰号候选（`others`，如房间里的「钢刀(Blade)」「二柄钢剑(Gangjian)」物品）上也执行 `look`，实机出现 `look blade` 查看钢刀的无效动作；服务端 `emei_bandit` 必定 `set_random_nickname`，short 形如「绰号」名字(ID)，故改为只检查带绰号前缀的对象、不再回退无绰号对象。新增两项回归：房间只有物品时不 look、绰号对象 look 失败后不回退物品。验证 `verify_nianzhu_job.lua` 50/50。两仓同步。
- **优化念珠任务善人类型2（保护）处理**：接到「你与XX一路来到...纳命来」提示后立即同步 `wait_line("look")` 按敌人名捕获 look 回显中的英文 id（形如 `「霜雪霸」邬弥道(Wu midao) <战斗中>`），随即进入战斗，不再依赖 `run("look")+wait` 异步刷新房间对象；look 超时/离开善人时回退到房间对象识别。验证 `verify_nianzhu_job.lua` 46/46。两仓同步。
- **念珠任务排序调整**：调整 `script/control/config.lua` 与 `profiles/JHL/char.cfg` 的 `config.jobs` 列表顺序，将「念珠任务」移至「寻访任务」之后；今后新增任务统一按此位置（寻访任务之后）插入。两仓同步。

> 2026-12-17
- **新增峨嵋念珠任务脚本**：新建 `script/jobs/nianzhu_job.lua`（依据服务端 `emei_nianzhu.c`/`emei_npc.c`/`emei_bandit.c`/`baoguomen.c`）——到报国寺山门(646)从北下离开触发守寺弟子发念珠，`consider` 取报点并解析区域房间，在 4 步范围搜索「峨嵋善人」；`ask <id> about emei` 后按回显识别三类：聊天等待约 20 秒自动完成、保护经剧情后与杀手战斗、报仇按线索地点找「是个狠人」的贼人击杀；成功 `recover/score/feed` 并按服务端 `emei/job_time` 300 秒冷却（经验<10 冷却 1800 秒），失败 `giveup` 放弃；`config.lua` 与 `profiles/JHL/char.cfg` 的 jobs/fight 表及 `main.lua` 的 jobcd 已登记。验证 `verify_nianzhu_job.lua` 44/44。两仓同步。
- **status.lua 新增条目按规则自动落位**：`tableEx.lua` 新增 `table.save_status(f, t)`（`status.lua` 专用排序保存），按武功分组排列——组间顺序固定（新武功组按字母序追加末尾）、组内按招式名且 valid 在前 invalid 在后、纯状态 die/qishang/alive/faint 归一组。`add_yun_desc`（`addyun` 别名）的写入由通用 `table.save`（`pairs` 哈希序、单行）改为 `table.save_status`，今后新增内功状态会自动插入到对应武功组并保持多行格式。输出为多行 LF，加载再保存字节幂等；端到端验证新增 `ranmu-dao` 招式正确落位、语义一致。两仓同步。
- **status.lua 按武功聚合条目顺序**：将 40 个状态触发器条目按武功名分组重排（如 `ranmu-dao` 的 `valid_`/`invalid_` 两条相邻、`linji-zhuang` 各招式成对相邻），组内先按招式名再按 valid 在前 invalid 在后排列；每个条目块内内容一字未改，仅调整块间顺序（该表经 `pairs` 遍历注册触发器，物理顺序不影响运行）。Lua 逐条目比对两仓各 40/40 一致、语法校验通过。两仓同步。
- **status.lua 格式化为多行可读版**：将 `script/game/status.lua` 从单行紧凑表（8466 字节、0 换行）展开为与 `map.lua` 一致的多行缩进格式（条目 2 空格、字段 4 空格，282 行）；纯空白/换行调整，40 个状态触发器条目的 key 与全部字段值不变（Lua 逐字段比对两仓各 40/40 一致、语法校验通过）。两仓同步。
- **新增风行丹物品登记**：`items.lua` 物品表登记 `风行丹:fengxing dan`（`group="misc"`、`reserve=true`），与清螺健步散、九转大还丹等丹药同类；`obj_analysis` 解析 `一颗风行丹(Fengxing dan)` 得到 key `风行丹:fengxing dan`，登记后 `get_carryon_list_end` 才能将其计入 `carryon.inventory`，避免携带风行丹时被当作未知物品忽略；同时将 `items.lua` 全部表项按 `group` 分组重排——同一 `group` 内第一个 `=` 号对齐到同列，其后字段按字段序号对齐到同一列、每两个字段之间至少保留 3 个空格，不同 `group` 各自独立不互相撑开（仅调整空格，条目内容不变）。两仓同步。

> 2026-12-15
- **毒龙开启增加内力上限条件**：`flow.lua` 毒龙任务注册判断在 `config.job_dulong == true` 总闸之后新增 `state.nl_max > 1000`（用 `tonumber(state.nl_max) or 0` 防 nil），即开关开启、毒龙大法≥120 级、潜能>10 万之外，还要求最大内力>1000 才启用；`nl_max` 在 `start()` 前由 `init()` 的 `hp` 回显刷新，取值为真实上限。内力上限不足或读取异常时按未达标处理并移除已注册任务。验证 `verify_job_dulong_switch.lua` 扩至 16/16（新增 1000/1001 边界、nil、已注册移除用例）。
- **调整神龙教毒龙打坐目标**：神龙教目标内力由 `nl_max+100` 降为 `max(floor(nl_max/3), 1100)+1`（超过最大内力 1/3 且绝对值 >1100 即可，取两下限较大者再加 1 保证严格大于），非神龙教仍为 `floor(nl_max×1.5)+100` 不变；`dulong` 模式不变，目标下调后同样严格达标。新增 `verify_dulong_target.lua` 参数扫描：192 组打坐组合验证返回 0 必达标，并对照确认 normal/固定目标/无目标模式行为不变，两仓各 773/773。
- **毒龙打坐独立模式**：毒龙目标内力为 `nl_max×系数+100`（非神龙教为 1.5 倍+100），原与家族/补内力共用 `normal` 模式，而 `normal` 在差额小于一次基础打坐量时直接返回 0，会在内力尚未达标时就把毒龙打坐判为完成；新增独立的 `dulong` 模式——差额大时按差额一次打满（保持原有速度），差额不足基础量时改用基础打坐量收尾、让内力越过目标，真正达标才返回 0，气血不足或无法推进则返回 1 交上层处理；`dulong_job_dazuo` 改用新模式并补达标复核。验证 `verify_dulong_dazuo.lua` 两仓 14/14。
- **打坐超时后重算打坐量**：`dazuo_exec` 超时重试时原只 `run_hp()` 刷新状态，仍用旧参数重发命令（如首次打坐其实已生效、只是回显丢失，内力已涨却继续按旧差额打坐，触发「练内功要有间隔」被拒或白耗气血）；改为刷新状态后重新调用 `dazuo_analysis` 重算本次打坐量，重算后已无需打坐则按目标是否达成收尾（固定目标未达成返回 1，其余返回 0），未达标则用新参数重试。验证 `verify_dazuo_timeout_recalc.lua` 两仓 7/7。
- **运功超时重试避开看门狗**：`yun_jiexue_exec`/`yun_bidu_exec`/`yun_forceheal_exec`/`yun_heal_exec`/`dazuo_exec` 五处 `wait_line` 超时由 300 秒改为 120 秒（小于 180 秒看门狗阈值，避免长时间无响应被自动重置）；超时后先置 `automation.idle = false` 刷新心跳，再用 `wait_no_busy("halt")` 脱忙、`run_hp()` 刷新气血精神后重试，最多 3 次，第 3 次仍无响应直接放弃、不再脱忙刷新，避免网络断线时反复重试把时间拖得过长；原有递归/轮次上限（50 层、`dazuo` 1000 轮）保留不变。超时后的脱忙 `wait_no_busy("halt")` 改为完整处理返回值：返回 1（中断事件）立即上抛 `1,"中断事件"` 交上层处理、返回 -1 立即退出，仅返回 0 才继续 `run_hp()` 并重试，避免中断事件被当作脱忙成功而继续重试。
- **毒龙任务手动开关**：新增 `config.job_dulong`（默认 `false` 关闭），可在 `char.cfg` 手动设为 `true` 开启毒龙任务；开启后仍沿用原有的毒龙大法≥120 级、潜能>10 万判定，避免等级/潜能不足时空转。

> 2026-12-14
- **触发器参数归一**：`trigger.add` 的 `group` 传入空串时按无组处理（原会建出 `triggers.group[""]` 这种只能按空串取回的组）；`order` 归一为 1..100 的整数，小数向下取整、NaN/非数字/越界一律回落 100（原小数会索引 `triggers.fire[1.5]` 的 nil 档位报错）。
- **修复同名计时器重复添加报错**：`timer.add` 原在删除同名旧计时器之前建组，而 `timer.delete` 会把变空的 `timers.group[group]` 整表清掉，导致同名计时器带组二次添加（如破障 cd 重挂）在索引 `timers.group[group][name]` 时崩溃（日志 `timer.lua:53: attempt to index field '?' (a nil value)`，破障免死分支挂 cd 时中断、任务卡在当轮）；改为删除旧计时器之后再重建组，并在 `timer.delete` 清理组时对已缺失的组做空值保护。
- **计时器框架审计**：`timer.enable_group`/`disable_group`/`delete_group` 原写作 `rc = rc and f(k)`，首个成员失败后其余成员被短路跳过，改为逐个执行并聚合返回值；一次性计时器在回调里重挂同名计时器（如 keepalive 自续）时，回调末尾按名字自删会误删刚建的新计时器，改为按实例代号自删（代号不符即跳过），字符串与函数两种 send 路径统一。
- **触发器组表空值保护**：`trigger.delete` 清理所属组时未判断组表是否还在，组被清空后再次删除会在 `triggers.group[group][name]` 索引 nil（与计时器同类隐患），补 `triggers.group[group] ~= nil`；`trigger.add` 本身是「先删同名旧项、后建组」的正确顺序，无同名带组重挂崩溃。
- **软重置改为只保留 cd 与统计**：死亡、断线、疗伤等自动重置统一走精简快照，仅保留任务 cd（`jobcd`）、药效、统计信息（`automation.statistics`）及重建必需的 `reconnect`/`epoch`，清空任务进度、携带/技能/物品采集数据、`var` 等其余状态；重建后由 `init()` 重新采集数据、任务从零开始。精简快照抽为 `snapshot_automation(reconnect, keep_cd)` 供复用，臂力/轻功异常 quit 也改走该快照（不再携带任务进度），两处重复的 quit 流程合并为 `quit_and_recover()`；软重置失败兜底补写 `log/global.tmp`，与其余快照保持一致。
- **重置后保留用药冷却**：快照补入 `state.buff`/`state.debuff` 及对应计时器（九花玉露丸、三黄宝蜡丸、大血藤、人参果、雪莲、气血/精神丹药、平一指大力丸），仅保留值为 `false` 的冷却标记（运功类增益随重连失效，交由重建后重新采集），重建时按剩余秒数重新挂表；修复重置后 `state.buff` 为空、`take_drugs` 的 `~= false` 判定成立而重复嗑药、浪费库存的问题；`state` 同时补上 `debuff` 空表，避免减益计时恢复时索引 nil。
- **手动 reset 与软重置统一**：手动 `reset` 不再走旧的重量级快照，与自动重置一致只保留任务 cd、药效与统计后重新采集；`reset -f` 在此基础上再把任务 cd 与统计一并丢弃（彻底重置）。
- **新增 jifa dodge 异常检查**：参照臂力检查，在 flow_prepare_job 中每 60 秒检查一次轻功（enable dodge）有效等级，若为 0 或负数（如 -1341）则 quit 并重连，复用 arm 的 quit/recover 流程；同时将 enable 技能采集正则由 `(\d+)` 改为 `(-?\d+)`，使负数等级能被正确采集。
- **疗伤取药死循环**：`aquire` 原用返回 0 同时表示「全部获得」与「无途径放弃」，`take_drugs_exec` 见 0 就重新取药，平一指 cd 未到且仓库无药时陷入无 wait 的尾递归（Mudlet 界面卡死）。现 `aquire` 无法获得物品时记入 `var.aquire.fail` 并返回 2（带回明细），`take_drugs_exec` 遇 2 立即放弃，另有 `is_own` 二次确认与会话内 `var.take_drugs.tried` 去重兜底。
- **服药成功被误判**：`take()` 的 `wait_line` 已匹配到 `^你吃下一\S+`（服药成功），却和 `^什么\?$`（角色 busy 时 `fu` 被吞）走同一分支——先 `halt` 再重发 `fu`，第二次必然拿到「你已经吃过一颗了，多吃无益。」并返回 1，`take_drugs` 于是一律判为「治疗失败」，连带触发疗伤节流。现服药成功直接返回 0（带回原始回显）；`什么?` 改用 `wait_no_busy("halt")` 循环 `halt;eat busy` 探测到脱忙后再重新服药（原来只 `halt` 一次就重发，忙时仍会连吃失败）。另给 `什么?` 分支的递归重试加 5 次上限（`var.take.retry`）：若「什么?」并非 busy 引起（命令被其他状态吞掉），`wait_no_busy` 会立即返回 0，旧逻辑约 0.3 秒一轮无限递归，且 `take_return(take(drug))` 不是尾调用、栈持续增长；现在第 6 次直接返回 1（「服药重试超限」），由上层按治疗失败处理。
- **疗伤失败节流**：`heal_regenerate`、`heal_recover`、`ask_ping` 入口检查 `recover_throttle` 计时器，门派任务与飞马镖局在疗伤返回 1（治疗失败）时调用 `recover_throttle()` 暂停疗伤 300 秒，避免 cd 未到或无药时反复空转；气血/精神已满仍优先返回 0。
- **节流期不再带伤做任务**：`flow_prepare_job` 里疗伤返回 1 达到 5 次后，原来直接放行继续做任务，现改为返回 1，由 `flow()` 本轮转练功（练功走 `yun_regenerate`/`yun_recover`，不受疗伤节流影响），并把重试计数保持不清零，后续每轮只再试一次疗伤，避免每轮空跑 5 遍准备流程；准备阶段结束前另查 `state.qx_pct`，低于 `config.fight_min_qx`（默认 60%）同样不接任务、不进战斗，先去练功回血，避免带伤打怪被打晕。`qx_max` 尚未采集时不拦。
- **气血达标线 95%**：`heal_recover` 的默认目标由 100% 改为 95%，留 5% 余量，避免「气血差一点就判治疗失败」反复空转；显式传参的调用（如 `heal_recover(50)`）不受影响。
- **疗伤链路死循环复查**：逐函数排查递归后修掉三处——① `dazuo_exec` 在「可用打坐量小于一次基础量」时判的是 `param[1] == 0`，而上一行已保证 `param[1] ~= 0`，条件恒假，既不运功也不等待，直接重算参数并递归，`qx` 低于基础打坐量且 `nl < 20` 时纯 CPU 死循环（Mudlet 冻结），改为 `else` 走 `wait_recover`；② `yun_bidu_exec` 的「内力不足」把门槛抬到 `nl+1`，若门槛高于内力上限，`dazuo` 每轮立即返回成功却永不达标，同样纯 CPU 死循环，补「打完仍不达标即放弃」；③ `linjizhuang_yun_daxiao`/`dulong_yun_powerup`/`wuji_yun_wuji` 收到「你的内力不够/不足」时落到重试分支无限刷命令，改为直接返回 1。
- **疗伤递归加界**：`yun_refresh`/`yun_jiexue`/`yun_bidu`/`yun_forceheal`/`yun_heal`/`heal_regenerate`/`heal_recover`/`recover_dazuo` 补 50 层上限（原来只有 `yun_regenerate`/`yun_recover`/`wait_recover`/`dulong_yun_cure` 有），`yun_forceheal_exec`/`yun_heal_exec` 补 50 轮上限（防止「疗伤回显一直成功」的无限确认），`dazuo_exec` 补 1000 轮上限兜住忙/回显异常等无进展重算；`yun_forceheal_exec`/`yun_heal_exec` 的 `nl < 50` 打坐分支补「打完仍不足即返回 1」。
- **打坐死循环**：`dazuo_exec` 在「已无可用打坐量」（`param[1] == 0`）和非 normal 模式「距目标不足一次打坐量」两处都静默 `return 0`，而 `linjizhuang_yun_daxiao`（2000）、`wuji_yun_wuji`（3500）、`dulong_yun_powerup`/`dulong_yun_cure`（300）见 0 就无条件重入、`state.nl` 却不再增长，形成无 wait 的纯 CPU 死循环（Mudlet 卡死）。现固定目标未达成一律返回 1（明确无法推进）；差额小于一次最大打坐量时把打坐量收缩到「刚好顶过目标」（最少 10 点，受 qx 与 `nl_max*2` 约束），nl=1990 能真正顶到 2000 再运功；`dazuo()` 无参行为不变。
- **打坐 normal 模式误判失败**：`dazuo_exec` 在「已无可用打坐量」时对固定目标未达成一律返回 1，把 `recover_dazuo` 的 normal 补内力（任务前打坐）也连带判失败——`dazuo_analysis` 在差额小于一次基础打坐量时本就返回 0，若 `nl` 恰好卡在 `target-base` 与 `target` 之间，此后每次任务准备都会失败并转练功，任务永久无法开始（`base/qx_max >= 10%` 的角色约两成概率命中，且一旦命中不会自愈）。现失败判定仅对非 normal 模式生效，normal 交回 `recover_dazuo` 补满 js/qx/jl 后再决定。

> 2026-12-13
- **平叛任务加载提示**：参照保护任务，在 pingpan_job.lua 末尾补上脚本加载成功提示（「加载 script/jobs/pingpan_job.lua …… 成功」），便于确认该任务脚本已正常载入。
- **清理任务脚本注释与空行**：去除夺宝、夺兽、美女、昆仑、灵鹫、万安寺、种子任务脚本中的注释与函数内部空行（函数之间空行保留），仅作文本清理，不改动任何代码逻辑（要犯、藏经阁为完整版专有）。
- **嵩山任务 ask 动身回显**：NPC 回答「但是很显然的，X现在的状况没有办法给你任何答覆」时，改为与「我现在正忙」同样处理（`wait(1)` 后重试），不再按次数递减、误当作不可接取而放弃该 NPC。
- **统一加载提示格式**：把锄奸、蒙面人、巡城、巡山四个任务脚本尾部写成两/三行的加载成功提示统一为一行（与其它任务一致）；龙象破障加载提示前加换行（`\n`），避免紧贴上一条回显显示。

> 2026-12-12
1. 修复哑仆等任务遍历候选房间时，单个房间不可达（如泉州新门夜间关闭导致乱石岗一带断开）直接返回 -1、冒泡到 flow 触发全局脚本重载的问题：遍历中 `go()` 失败改为跳过该房间继续搜索，全不可达时才走原有放弃流程。涉及哑仆、恒山、嵩山、万安寺（邪派搜索）、巡城任务（周常任务仅完整版有）。
2. 修复飞马镖局任务 enable 打开后不执行（做完其它任务直接去练功）的问题：feima_job.lua 顶层缺少 `active` 赋值，导致 `config.jobs["飞马镖局"].active` 永远为 false、任务函数从不被调度。按其它任务的冷却计时器模式在顶层补上 `feima_job_cd` 判断（无冷却时置 `active=true`），并在成功结算处加入「经验增加 < 10 则停用 3600 秒」的冷却；`feima_job_cd` 已加入 main.lua 的 jobcd 列表以便重载恢复。

> 2026-12-11
- **修复房间物品采集**：get_room_objs 触发模式放宽带英文括号条目的名称/英文段数上限，三段中文（如「倾城美女 灵鹫宫少宫主 公冶珞(Gongye luo)」）及以上 NPC 不再漏采；无括号的描述行与出口行匹配行为保持不变。
- **美女任务搜索方式统一**：遍历找美女改为与其他任务一致——到房间后从 env.current.objs（get_room_objs 采集结果）用名字括号匹配取英文 ID，不再用 id here 逐行解析。
- **stat 任务排序**：统计概览的任务顺序改为按 config.jobs 中的定义顺序排列（原先按本时段首次完成顺序），配置中已移除但仍有记录的任务追加到末尾。
- **皮帽获取方式**：万兽山庄皮帽改为到达地点（2731）即自动获得，不再发送 ask guan jia about 皮帽；aquire 新增 arrive 获取方式，到房间后直接刷新背包确认持有。
- **臂力检查间隔修复**：flow_prepare_job 中 last_arm_check 判定间隔原写成 60（毫秒），而 time.epoch() 单位为毫秒，导致每轮任务准备都重复检查臂力、多打一次 score；改为 60 * 1000（60 秒）恢复预期频率。
- **黑木令获取超时**：aquire_other 的等待回显模式补齐「贾布从身上拿出一块黑木令交给你。」（原只有天鹰令/铁焰令），背包缺黑木令触发实际获取时不再 30 秒超时被当成失败、一路冒泡触发脚本自动重置。
- **地图新增「海」地点**：新增房间 3383（福建泉州，无出口），海滨绝壁（2344）执行 jump down 可到达、在海 climb up 回到 2344；同步更新 map.db / map.lua、link_dir 标记 jump down 为非方向命令、cost 设为 3；房间标记 nojob，避免任务把该无出口海面当作目的地。
- **黯然销魂掌练习地点**：练习 strike 时若回显「你必须借助外物的帮助方可继续修练黯然销魂掌。」（同时兼容「炼」「消」写法），参照龙象般若功流程自动前往「海」（3383）并重新练习该基础技能；非练功阶段只跳过该技能、不做移动。
- **海地点移动繁忙处理**：新增 sea 地图事件并注册到 jump down / climb up3383，busy 回显（你还在忙着呢等 7 种变体）先 wait_no_busy 等待解除再认定到达，不再因普通移动流程误判「移动失败」而放弃练习。
- **海地点 climb up 命令键修复**：map.db / map.lua 中 3383 房间的 links 键名从 `climb up` 改为 `climb up3383`，使 go_exec 能正确匹配到 sea() 地图事件处理器，解决 climb up 时 busy 回显导致循环重试的问题。
- **海地点 sea 事件处理器完善**：wait_no_busy 统一加 halt 参数（look 后的调用是同步点，必须保留，否则 locate() 抢在回显前执行导致重复 jump down）；回显匹配补齐「海滨绝壁」和「海」的无 dash 写法；links 键最终恢复为 `climb up` 并在 gps.lua 注册 `["climb up"] = sea` 兜底，确保游戏收到正确命令且 map_event 始终可匹配。

> 2026-12-10
1. 毒龙任务九阳散功（`exert sangong`）回显「你没有运用九阳神功。」时视同散功成功、任务继续，不再等待超时重置。
2. 房间名与出口采集触发（get_room_name、get_room_abst）移除模式中的行首可选 0，行首杂符统一由 trigger 入口处理。
3. 毒龙任务新增开启条件：储存潜能须大于 100000，不足时自动关闭跳过（flow 加载门控与任务入口同步判断）。
4. 修复储存潜能取值：采集触发捕获「万/亿」单位并按小数解析，过亿数值（如 17.62 亿）不再误判为 0，毒龙任务储存潜能门槛恢复正常。

> 2026-12-09
1. 平叛任务搜索范围加固：`pingpan_job_get_area` 扩展房间时过滤 `nojob` 标记房间，不再遍历松花江冰面等特殊房间。
2. 修复服务器回显带杂质前缀（如多一个 `0`）导致斧头帮任务 `ftb_job_ask_npc` 拼接布尔值报错：忙/不存在类回显的等值判断改为尾部锚定匹配，`rex` 捕获组未参与时的 `false` 不再写入 NPC 名字；恒山任务同类三处分支同步加固。
3. 根治服务器回显杂质前缀：行处理入口 `trigger_process` 对行首杂质 `0` 统一剥离，触发器匹配失败时自动用剥前缀的行重试一次（含多行触发器），全部任务与事件无需各自防御。
4. 扬州钱庄（1028）标记 `nojob`：该房间任何 ask 均返回钱庄功能菜单，会导致搜索到该房 NPC 后问话触发异常；标记后所有任务搜索不再选中该房。
5. 补齐十处范围扩展的 `nojob` 过滤：护送、夺宝、夺手、美女、护驾、灵鹫、万安寺、要饭、哑仆、治安任务的 `get_room_id_by_range` 扩展结果统一排除特殊房间（斧头帮、昆仑、种子此前已有统一过滤）。
6. 新增毒龙任务：毒龙大法达到 120 级且储存潜能超过 10 万时自动启用（不在 config/char 中注册），先到 2399 将携带潜能补至最大潜能加 20000，切毒龙大法并打坐（神龙教至最大内力加 100，其他门派至内力 1.5 倍加 100）后执行 `yun exps` 至多三次，结束恢复原内功并冷却一小时。
7. v2.7.0 发布：同步 v2.7.0 新增毒龙任务，新增 v2.7.0 tag。

> 2026-12-08
1. 清理 `parse` 函数内部注释与空行。
2. v2.6.0 发布：新增日月神教平叛任务，新增 v2.6.0 tag。
3. v2.5.2 发布：嵩山任务讨论期抓捕时机优化打包，新增 v2.5.2 tag。
4. 嵩山任务讨论期抓捕时机拆为两条独立分支：出现 NPC 反问时确认不忙后就地抓捕，未出现仍按原方案跟随后抓捕。
5. 修复寻路目的地恰为松花江冰面（3036）时 `walk_ice` 对空路径取 `.step` 的报错，目的地为冰面时直接返回到达。
6. 修复松花江化冻且目的地恰为冰面时 `walk_ice` 截断路径导致的移动死循环，化冻分支对冰面终点直接按不可达处理。
7. lite 版重建：移除摸金、藏经阁、要犯三任务及 color_line、pinyin 依赖。
8. lite 下载清单改指 JHL-lite 仓库，只列现行版本。

> 2026-12-07
1. 删除历史 tag v2.1 / v2.2（主线与 lite 同步）。
2. v2.5.1 发布：v2.5.0 后的稳定性修复打包，新增 v2.5.1 tag。
3. 全仓笔误复查三处收尾：fight.lua 加精阈值字段改用 `state.jl`、删除恒山死代码 `hengshan_job_npc_esc`、龙象破障三回调补 nil 守卫。
4. 修复 `fight()` 在任务级战斗配置缺失时的崩溃：新增 `fight_job_config` 统一解析任务配置键并回退「通用」，family_job 同步加固。

> 2026-12-06
1. v2.4.0 覆盖更新（八）：回退 `regex.match` 闭包写法，修复 CPU 翻倍与内存水位上涨；嵩山任务 p3 改用 flyto。
2. v2.4.0 覆盖更新（七）：回滚（六）对 `kill_npc` / `hit_npc` 捕获组索引的误改。
3. v2.4.0 覆盖更新（六）：全仓 26 处 `~= false` 逐条审查，修复 2 处捕获组索引错位、加固 2 处。
4. v2.4.0 覆盖更新（五）：回滚上一轮对 `ftb_job_get_dest` 的误改，改为 `type(x) == "string" and x ~= ""` 判定。
5. v2.4.0 覆盖更新（四）：修复 2 处 v2.3.0 遗留空字段崩溃点（获取清单 place、物品 price）。
6. v2.4.0 覆盖更新（三）：以 tag v2.3.0 为基线复查 v2.3.0→v2.4.0 全部改动，修复 5 处改错/隐患（集合比较语义、正则未匹配返回值、重试溢出挂起等）。
7. v2.4.0 覆盖更新（二）：业务主干（script/game、script/control）审查后修复 8 处。
8. v2.4.0 覆盖更新（一）：任务层（script/jobs）逐文件审查后修复 12 处 + 夺宝交付分支清理。
9. v2.4.0 发布：全量业务级代码审查后集中修复 19 处。
10. v2.3.0 发布：摸金颜色采集移植 v1.0.0 color_line 模块 + pinyin 按需加载。
11. v2.2 tag 随最新提交前移。
12. 移植 v1.0.0 剩余业务加固（9 项）：防崩溃守卫、防死循环、寻路特殊出口、背包快照回滚、基础库加固等。
13. tag 体系重排：v4.0.1→v1.0.0（性能线）、v5.0→v2.0.0、v5.7→v2.1、v5.8→v2.2。
14. 性能线分支改名：V4.0 → OptimizePerformance（冻结不变）。
15. v5.8 发布（后更名 v2.2）：移植 V4.0 业务层修复（P0 bug + P1 稳定性 + P2 增强）。
16. stat 显示靠左对齐并样式对齐 V4.0。
17. v5.7 发布（后更名 v2.1）：摸金数字识别增强（flip_bits 反相匹配）。
18. 主分支 tag 重命名：v1.0.0/v1.5/v1.6 → v5.0/v5.5/v5.6。
19. tag 归属定稿：主线与性能线各自的下载版本确定。
20. v1.6 发布：基于 v1.0.0 移植三批业务修复，移除未使用的 UI 代码与图片资源，console 缓冲调整为 3000,300。
