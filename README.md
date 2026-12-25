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
  - [v2.9.5](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.5.zip) —— 精简版，当前版本（同步 v2.9.5：锄奸任务忽略其他玩家的目标触发，避免误触发他人奸细）
  - [v2.9.4](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.4.zip) —— 精简版（同步 v2.9.4：疗伤达标线由 95% 调回 100%）
  - [v2.9.3](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.3.zip) —— 精简版（同步 v2.9.3：无法定位时逐个 look 出口优选可定位方向，最多 10 次；失败后用 home 保底回武庙，冷却期间练功/发呆）
  - [v2.9.2](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.2.zip) —— 精简版（同步 v2.9.2：修复胡家任务与斧头帮任务含逗号地点解析，清理念珠任务脚本无用字段）
  - [v2.9.1](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.1.zip) —— 精简版（同步 v2.9.1：优化念珠任务，参照斧头帮重写搜索/确认/击杀流程）
  - [v2.9.0](https://github.com/jellysto/JHL-lite/archive/refs/tags/v2.9.0.zip) —— 精简版（同步 v2.9.0：新增峨嵋念珠任务脚本并加入任务列表）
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

本仓库默认分支为 **mudlet**，基于最初版代码（现 tag **v2.0.0**）逐条移植纯业务 bug 修复，不引入任何性能框架改动（触发引擎、路径/编译缓存、GC 调优、日志惰性化均保持最初版原样），以保持最初版的资源占用特性。当前版本 tag 为 **v2.9.5**。性能优化版在 **OptimizePerformance** 分支（tag v1.0.0），冻结维护。console 缓冲按当前配置调整为 `setConsoleBufferSize(3000, 300)`。

> 2026-12-25
- 蒙面人任务所有 cd 统一为 3600 秒：交付阶段遇到岳不群「短时间内如此多敌人」（JOBD 上限）及成功经验不足 10 时均冷却 3600 秒
- 调整 char.cfg 与 config.lua 任务列表排序：锄奸任务、哑仆任务移至念珠任务之后、斧头帮任务之前
- 锄奸任务寻找目标时忽略其他玩家的盘问与变身提示，仅在服务端确认自己被目标攻击时才进入击杀，避免误触发他人目标
- 修复锄奸任务变身目标捕获：触发器改用 get_matches(1) 获取真实中文名并补齐胜利触发器捕获组，避免将 %1 字面量当作目标名导致无法定位变身后 NPC

> 2026-12-21
- 清理 flow.lua、timer.lua、trigger.lua 函数内的无用注释与空行（不改代码逻辑）
- 清理 main.lua、recover.lua 函数内的无用注释与空行（不改代码逻辑）
- 清理 client.lua 函数内的无用注释与空行（不改代码逻辑）
- 嵩山任务杀死跟随的尼姑后先执行 halt 脱忙，避免带着战斗残留 busy 去左冷禅处交任务

> 2026-12-20
- 疗伤默认达标线由 95% 调回 100%，须回满气血方视为恢复完成
- 美女任务敌人晕倒后、寻访任务战斗获胜后各执行一次 halt 命令，避免残留 busy 状态

> 2026-12-19
- 修复胡家任务与斧头帮任务含逗号地点解析；清理念珠任务脚本无用字段；补全华山云台峰 northup 出口与北峰顶房间地图数据；无法定位时逐个 look 出口优选可定位方向，最多尝试 10 次，仍失败则用 home 保底回武庙（冷却期间练功/发呆并持续喂看门狗），避免未知地点反复 reset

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
