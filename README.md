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
  - [v2.9.8](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.8.zip) —— 业务修复版，当前版本（斧头帮任务接取阶段隔离其他玩家广播，避免遍历范围被他人任务地点污染）
  - [v2.9.7](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.7.zip) —— 业务修复版（灭门任务交互与状态加固、各任务战斗目标限位、重载状态复位、统计口径与复查队列）
  - [v2.9.6](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.6.zip) —— 业务修复版（新增古墓李莫愁灭门任务，含冷却与防误触发防护）
  - [v2.9.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.5.zip) —— 业务修复版（锄奸任务忽略其他玩家的目标触发，避免误触发他人奸细）
  - [v2.9.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.4.zip) —— 业务修复版（疗伤达标线由 95% 调回 100%）
  - [v2.9.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.3.zip) —— 业务修复版（无法定位时逐个 look 出口优选可定位方向，最多 10 次；失败后用 home 保底回武庙，冷却期间练功/发呆）
  - [v2.9.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.2.zip) —— 业务修复版（修复胡家任务与斧头帮任务含逗号地点解析，清理念珠任务脚本无用字段）
  - [v2.9.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.1.zip) —— 业务修复版（优化念珠任务：参照斧头帮重写搜索/确认/击杀流程，修复 look 超时、触发抢占与报仇胜利触发，无任务冷却 100 秒）
  - [v2.9.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.0.zip) —— 业务修复版（新增峨嵋念珠任务脚本并加入任务列表，到报国寺山门领念珠、consider 取报点，支持聊天/保护/报仇三类流程并登记 config.lua、char.cfg、main.lua）
  - [v2.8.6](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.6.zip) —— 业务修复版（新增风行丹登记，items 表按 group 对齐（同组第一个=对齐、字段间距至少 3 空格），status.lua 按武功分组聚合并支持新条目自动落位）
  - [v2.8.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.5.zip) —— 业务修复版（神龙教毒龙打坐目标下调为 max(floor(nl_max/3), 1100)+1，毒龙任务开启新增最大内力>1000 门槛）
  - [v2.8.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.4.zip) —— 业务修复版（新增毒龙任务手动开关 config.job_dulong（默认关闭，可在 char.cfg 开启））
  - [v2.8.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.3.zip) —— 业务修复版（运功/打坐等待超时 300→120 秒，超时脱忙刷新状态后最多重试 3 次，避开 180 秒看门狗重置）
  - [v2.8.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.2.zip) —— 业务修复版（修疗伤链路取药/服药/打坐/运功多处死循环与递归失控，补疗伤失败节流，触发器参数归一）
  - [v2.8.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.1.zip) —— 业务修复版（修复同名计时器重复添加崩溃，加固计时器组操作、一次性自续与触发器组表清理）
  - [v2.8.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.8.0.zip) —— 业务修复版（软重置只保留任务 cd 与统计信息，清空全部任务状态并在重建后重新采集数据，仍走软重置路径）
  - [v2.7.6](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.6.zip) —— 业务修复版（新增 jifa dodge 轻功有效等级异常检查，为 0 或负数时自动 quit 重连）
  - [v2.7.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.5.zip) —— 业务修复版（平叛任务加载提示，清理夺宝等任务脚本的注释与空行）
  - [v2.7.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.4.zip) —— 业务修复版（任务遍历遇不可达房间时跳过该房间，不再触发全局脚本重载；飞马镖局 enable 修复与经验冷却）
  - [v2.7.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.3.zip) —— 业务更新版（新增「海」地点 3383 并标记 nojob，黯然销魂掌到该处练习）
  - [v2.7.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.2.zip) —— 业务修复版（修复臂力检查间隔单位错误，不再每轮多打 score）
  - [v2.7.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.1.zip) —— 业务修复版（修复房间物品采集模式，多段名称 NPC 不再漏采）
  - [v2.7.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.7.0.zip) —— 业务修复版（新增毒龙任务）
  - [v2.6.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.6.1.zip) —— 业务修复版（钱庄标记 nojob，任务搜索范围统一排除特殊房间）
  - [v2.6.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.6.0.zip) —— 业务修复版（新增日月神教平叛任务）
  - [v2.5.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.2.zip) —— 业务修复版（嵩山任务抓捕时机优化）
  - [v2.5.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.1.zip) —— 业务修复版（稳定性修复）
  - [v2.5.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.5.0.zip) —— 业务修复版（嵩山任务优化）
  - [v2.4.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.4.0.zip) —— 业务修复版（全量业务审查集中修复 19 处：逻辑 Bug 5 + 防御性 5 + 低级 9）
  - [v2.3.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.3.0.zip) —— 业务修复版（摸金颜色采集移植 v1.0.0 color_line 模块 + pinyin 改为藏经阁任务内按需加载）
  - [v2.0.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.0.0.zip) —— 最初版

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

本仓库默认分支为 **mudlet**，基于最初版代码（现 tag **v2.0.0**）逐条移植纯业务 bug 修复，不引入任何性能框架改动（触发引擎、路径/编译缓存、GC 调优、日志惰性化均保持最初版原样），以保持最初版的资源占用特性。当前版本 tag 为 **v2.9.8**。性能优化版在 **OptimizePerformance** 分支（tag v1.0.0），冻结维护。console 缓冲按当前配置调整为 `setConsoleBufferSize(3000, 300)`。

> 2026-12-31
- 武器表：items.lua 新增黑钢杖（staff 类，备用修罗杖，reserve），钢爪由 treasure 改为 reserve，清包保留且本体不足自动回退备用狼牙枪

> 2026-12-30
- 斧头帮任务：接取阶段移除常开 Multi 广播触发器，改为在自身 ask 回显后逐行串行采集「听说 / 据说」（兼容「我早就告诉过你了：」前缀）并加一次性门控，忽略其他玩家问到的地点，避免遍历范围过大
- 嵩山任务：抓捕后击杀跟随者沿用动身确认序号（不换房，避免 nojob 邻房禁止战斗），死亡/胜利/离开触发器收窄且在窗口结束后清理；序号错位先 look 复核，确认目标已被他人误杀则放弃重领，放弃阶段 giveup 兼容左冷禅昏迷；discuss 等待超时 60→30 秒且超时改走放弃重领（不再冒泡 -1 触发全局重置），缩短目标被他人击杀后的自愈等待

> 2026-12-27
- 灭门任务：交互改先等命令回显再按 NPC 名匹配答覆并处理忙碌回执；交付未杀全先消化「若是让仇家逃了」提示再放弃，刷新阶段刚校准过则不再重复查询进度；放弃阶段目标不在计失败并留待恢复后自动清理；恢复任务按实际进度校准人数，异常中断保留击杀与扩圈状态续跑；驱赶目标参照念珠任务改为先 follow 再 ask、随目标移动更新房间并转入复查；经验补偿按放弃前快照，残留状态服务端已交付按成功统计
- 灭门任务代码精简：抽取命令回显、放弃答覆与战斗收尾公共函数，统一 `job` 别名与战后疗伤循环，行为不变
- 战斗目标限位：锄奸、蒙面人、胡家、夺宝、夺兽、美女、昆仑、灵鹫、藏经阁、摸金、要犯、巡城、巡山、巡庄、种子、万安寺（归顺战）在 fight() 前按本目标中文名设置 var.job.enemy_name，避免匹配到其他 NPC 死亡/离开；万安寺多敌混战保持原样
- 状态复位：门派、飞马、嵩山、藏经阁、摸金、大理治安补重载相位复位与异常中断先放弃收尾，放弃失败仍复位阶段状态
- 统计口径与复查：摸金、藏经阁、夺宝、夺兽、种子在资格不符或无任务时跳过失败统计与冷却；保护、寻访任务命中房间抓空后转入优先复查队列，连续抓空 2 次移出、全局重试 3 次放弃

> 2026-12-26
- 新增古墓李莫愁灭门任务：接任务解析仇家与地点，4 步搜索仇家、家属 5→7→10 步扩搜限 69 秒；兼容随机称号与家属称谓白名单，先 follow 后 kill、禁战时 ask 驱动离开；按服务端冷却注册 miemen_cd，资格不符不计失败，拦截连续提示与仇家名校验防误触发
- 灭门任务结算与加固：击杀仇敌本人且交付/放弃成功即记成功，放弃按已杀数计部分成功；遍历前禁用门派接引、过河、大圣与丐帮密道；重载与异常中断清理或先放弃，one_step 恢复不误判击杀，命中房间抓空入复查队列
- frame/trigger.lua 统一双次匹配兼容服务端低气血说话尾缀；平叛与念珠同步加固异常收尾与状态复位

> 2026-12-25
- 锄奸任务忽略其他玩家目标触发并修复变身后中文名捕获（get_matches(1)）；锄奸、哑仆任务排序移至念珠之后、斧头帮之前
- 蒙面人任务所有 cd 统一为 3600 秒

> 2026-12-21
- 清理 client.lua、main.lua、recover.lua、flow.lua、timer.lua、trigger.lua 函数内无用注释与空行
- 嵩山任务杀尼姑后先 halt 脱忙再交任务

> 2026-12-20
- 疗伤默认达标线由 95% 调回 100%；美女、寻访任务战后补 halt 脱忙

> 2026-12-19
- 修复胡家与斧头帮任务含逗号地点解析，清理念珠任务无用字段；补全华山云台峰 northup 出口与峰顶地图；无法定位时逐个 look 出口尝试定位，失败则 home 回武庙，避免反复 reset

> 2026-12-18
- 优化念珠任务

> 2026-12-17
- 新增峨嵋念珠任务与风行丹登记；status.lua 多行格式化并按武功分组自动落位

> 2026-12-15
- 优化毒龙任务（手动开关、开启条件、打坐目标与超时重试）

> 2026-12-14
- 修复疗伤/打坐死循环与超时重试；精简重置快照并保留药效冷却；加固触发器与计时器

> 2026-12-13
- 清理任务脚本注释与空行，统一加载提示，修复嵩山任务 ask 回显

> 2026-12-12
- 修复任务遍历遇不可达房间中断；修复飞马镖局 enable 不生效

> 2026-12-11
- 新增「海」地点与黯然销魂掌练习，修复物品采集、臂力检查及多项任务问题

> 2026-12-10
- 完善毒龙任务开启条件与潜能解析，修复九阳散功回显与房间采集

> 2026-12-09
- 新增毒龙任务，过滤 nojob 房间，修复回显杂质前缀；发布 v2.7.0

> 2026-12-08
- 修复松花江冰面寻路，优化嵩山任务抓捕；发布 v2.5.2、v2.6.0

> 2026-12-07
- 发布 v2.5.1，修复 fight 任务配置缺失崩溃与多处笔误

> 2026-12-06
- 完成 v2.4.0 全量业务审查与历史版本、标签体系整理
