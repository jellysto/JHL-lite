<h2 align="center">江湖路 MUD 全自动机器人（Mudlet 版）</h2>

## 目录

- [目录](#目录)
- [简介](#简介)
  - [使用语言与运行环境](#使用语言与运行环境)
  - [编码格式](#编码格式)
  - [支持客户端](#支持客户端)
- [架构与流程](#架构与流程)
  - [目录结构](#目录结构)
  - [分层设计](#分层设计)
  - [入口与加载顺序](#入口与加载顺序)
  - [数据流与核心机制](#数据流与核心机制)
  - [主循环状态机](#主循环状态机)
  - [导航与地图事件](#导航与地图事件)
  - [任务模块](#任务模块)
  - [模块调用关系](#模块调用关系)
- [稳定性设计](#稳定性设计)
- [安装及配置](#安装及配置)
  - [Mudlet](#mudlet)
    - [Windows](#windows)
    - [MacOS](#macos)
    - [Linux](#linux)
    - [机器人配置](#机器人配置)
- [游戏角色配置](#游戏角色配置)
- [配置参考](#配置参考)
  - [全局配置](#全局配置)
  - [任务开关](#任务开关)
  - [技能与战斗配置](#技能与战斗配置)
  - [数据文件与快照](#数据文件与快照)
  - [地图数据生成](#地图数据生成)
- [开始游戏](#开始游戏)
- [机器人指令](#机器人指令)
  - [常用指令](#常用指令)
  - [全部别名](#全部别名)
- [扩展开发](#扩展开发)
- [近期修复记录](#近期修复记录)
- [已知注意事项](#已知注意事项)

## 简介

本机器人专为中文武侠类 MUD 游戏《江湖路》(8.153.69.75:7777) 制作，为实现游戏过程中全自动无人值守任务。

机器人作为 MUD 游戏的一大特色，减少了大量繁琐的重复操作，是理想的游戏辅助。

希望能以此吸引到更多有相同爱好，对 MUD 感兴趣的朋友一起交流学习。

### 使用语言与运行环境

- **本套脚本仅支持 Lua 5.1。** 全部代码按 Lua 5.1 语义编写并在 Mudlet 的 Lua 5.1 兼容运行时下测试；请**不要**用 Lua 5.2 / 5.3 / 5.4 / 5.5 的解释器或 `luac` 运行、校验或移植本套脚本。
- 代码中存在两处在泛型 `for` 循环体内给循环变量重新赋值的写法（`gps/locate.lua` 的 `get_room_id_by_roomsfrom()` 与 `get_room_id_by_roomsto()`）。这是 Lua 5.1 允许的写法（重赋值只作用于循环局部副本，不影响迭代），并非待修复的语法错误。
- 机器人主体采用 Lua 语言，尽量做到最少依赖不通用的库以及客户端所独有的库。
- 少量代码段包含客户端所采用的独立语言，主要集中在机器人加载项与客户端接口模块。
- 脚本不依赖 Lua 5.1 之外的第三方 Lua 模块即可运行；只有从 `map.db` 重新生成地图时需要 `luasql.sqlite3`（见[地图数据生成](#地图数据生成)）。

### 编码格式

机器人脚本完全采用 UTF-8 编码，需要使用支持 UTF-8 的 MUD 客户端读取运行。文件行尾统一为 LF。

### 支持客户端

本仓库是 **Mudlet 专用分支**，其中的脚本、XML 包与 profile 目录结构仅供 Mudlet 使用。

- [X] Mudlet（本仓库，Lua 5.1）

## 架构与流程

### 目录结构

```text
JHL-mudlet/
├── README.md
├── .gitignore
├── profiles/                    # Mudlet 角色配置目录（JHL 模板）
└── script/
    ├── 江湖路全自动机器人.xml   # Mudlet 包入口：1 个 Script + 1 个 Trigger
    ├── main.lua                 # 核心：bootstrap / 登录初始化 / 重置 / 任务加载
    ├── client.lua               # 客户端适配：Mudlet API 封装、软重置、地图刷新
    ├── common.lua               # 公共工具：指令发送、协程等待、日志与调试
    ├── map.db                   # SQLite 地图源数据库
    ├── base/      (7 个文件)    # 纯 Lua 基础库：table/string/set/math/time/io 扩展
    ├── frame/     (3 个文件)    # 自建框架：trigger / timer / alias 运行时
    ├── control/   (4 个文件)    # 控制层：config / flow / statistics / admin
    ├── game/      (9 个文件)    # 游戏领域层：状态解析、物品、技能、战斗、恢复
    ├── gps/       (6 个文件)    # 地图导航：路径搜索、定位、特殊地图事件
    └── jobs/      (26 个文件)   # 25 个任务状态机 + 1 个门派专属任务
```

共 58 个 Lua 文件：根目录 3 + `base` 7 + `frame` 3 + `control` 4 + `game` 9 + `gps` 6 + `jobs` 26，约 3 万行业务代码；其中 `gps/map.lua` 约 3.7 万行为自动生成数据，请勿手工编辑。

> 原 `script/ui.lua`（Geyser 界面）与 `script/image/`（12 个 PNG）为未启用的遗留代码，已从本仓库删除；入口 XML 只加载 `main.lua`，全仓库无 `require "ui"`，删除不影响任何运行逻辑。

### 分层设计

| 层次 | 目录 | 职责 |
| --- | --- | --- |
| 包入口 | `江湖路全自动机器人.xml` | 只注册一个收行触发器与一个初始化脚本，其余全部运行时动态创建 |
| 核心引擎 | `main.lua` | 配置/快照载入、登录初始化、重置恢复、按开关加载任务 |
| 客户端适配 | `client.lua` | 封装 `send` / `tempTrigger` / `tempTimer` / `tempAlias`，实现软重置与地图刷新 |
| 公共工具 | `common.lua`、`base/` | 协程等待、日志、PCRE 匹配、集合与序列化等纯 Lua 工具 |
| 自建框架 | `frame/` | 触发器、定时器、别名的注册中心与调度器 |
| 控制层 | `control/` | 主状态机 `flow.lua`、配置表 `config.lua`、统计 `statistics.lua`、运维 `admin.lua` |
| 游戏领域 | `game/` | `info.lua` 解析 MUD 输出到全局状态；`action/fight/recover/skills/general` 提供原子能力 |
| 导航层 | `gps/` | 地图数据、路径规划、房间定位、特殊出口事件处理 |
| 任务层 | `jobs/` | 各任务独立状态机，复用导航/战斗/恢复能力 |

### 入口与加载顺序

Mudlet 包中仅有两个静态定义（`script/江湖路全自动机器人.xml`）：

- **Script `JHL`**：以 `threads == nil` 作幂等守卫，计算 `HOME` 与 `SCRIPT` 路径，把脚本目录加入 `package.path`，然后 `require "main"`。
- **Trigger `OnReceive`**：匹配每一行 MUD 输出（`^`），执行 `trigger_process(line)`。

定时器、别名、触发器均由 `frame/` 在运行时创建，不依赖 Mudlet 编辑器里的静态对象。

启动加载链：

```text
XML Script "JHL"
└── require "main"                         main.lua
     ├── config                           control/config.lua（默认配置）
     ├── client                           client.lua（→ base/ 与 frame/）
     ├── common                           common.lua（协程与日志）
     ├── gps                              gps/gps.lua（→ template/dir/locate/events + map.lua）
     ├── info                             game/info.lua（→ status.lua 触发器规格）
     ├── action                           game/action.lua（→ general/recover/fight）
     ├── admin                            control/admin.lua
     └── statistics                       control/statistics.lua

延迟加载：
     auto 别名 → require "flow" → load_jobs()（按 enable 开关 require 各 job）→ start()
```

`main.lua` 在加载完模块后依次：注册洪泛衰减定时器 → 用 `pcall` 载入外部 `char.cfg` → 用 `pcall` 恢复 `log/global.tmp` 与 `log/automation.tmp` 快照（读后即删）→ 恢复 buff/debuff/job CD 定时器、物品、技能、统计 → 根据当前 MUD 画面判断是"登录界面"还是"已在线"，分别进入 `init()` 或"快照续跑 → init() → load_jobs() → start()"。

每个模块加载成功都会在控制台打印 `加载 xxx.lua ..... 成功`，可用于核对加载结果。

### 数据流与核心机制

```mermaid
flowchart LR
    A[MUD 输出行] --> B[XML OnReceive]
    B --> C[trigger_process 行缓冲 + 优先级桶]
    C --> D[自建触发器 exec / wait_line 序列触发]
    D --> E[wait_line_resume 恢复协程]
    E --> F[flow 主状态机]
    F --> G[go / fight / recover / 任务模块]
    G --> H[run → send_cmd → MUD]
```

- **自建触发器引擎**（`frame/trigger.lua`）：行缓冲上限 100 行；按 1~100 优先级分桶遍历，高优先级可 `StopEval` 短路；`triggers.pended` 延迟队列保证遍历中增删触发器安全；`trigger.add` 注册时把字符串脚本编译为 `exec` 函数并缓存（`exec_cache`），同时预拼包裹 pattern、提取"必然出现的前缀"用于匹配前的纯文本预筛，命中前不再重复进正则引擎（本地改动）。
- **协程异步模型**（`common.lua`）：`wait(seconds)` 用一次性定时器恢复协程；`wait_line(action, timeout, options, order, ...)` 注册一组按序启用的临时触发器与超时定时器，发送消息后 `coroutine.yield()`，由 `wait_line_trigger`/`wait_line_timer`/`wait_line_resume` 推进并清理。所有导航、任务、恢复逻辑都以"同步写法"运行在 `automation.thread` 协程上。
- **指令洪泛控制**：`run()` 按分号计数累加 `global.flood`，`decline` 定时器每秒减 20；业务侧超阈值时等待或清零，避免被 MUD 判定为灌水。
- **全局状态**：`env`（当前/相邻房间）、`profile`（角色信息）、`state`（气血/内力/经验/buff）、`carryon`（包袱/仓库/钱）、`items`、`skills`、`map` 均由 `game/info.lua` 的海量触发器（约 125 个 `trigger.add`）实时维护；`game/status.lua` 提供 buff/debuff 触发器规格。

### 主循环状态机

阶段定义于 `control/flow.lua`：

| 阶段 | 值 | 说明 |
| --- | --- | --- |
| 挂起 | 0 | 无任务可做，定时后回到空闲 |
| 空闲 | 1 | 循环起点 |
| 准备 | 2 | 补给、取物、存潜能、恢复状态 |
| 任务 | 3 | 执行选中的任务模块 |
| 练功 | 4 | 钻研技能 / 练习技能 |

`start()` 先注册全局异常触发器（昏迷、死亡、断线、被治疗、NPC 杀手、`beat_killer=false` 时逃跑），启动每 180 秒的"发呆看门狗"，按师父加载专属任务，检测鬼门关复活流程，然后进入 `flow()`。

`flow()` 主循环：

```text
flow_prepare_job()  准备：臂力检查、技能准备、仓库取物、潜能存取、清噪房间、恢复内力
        ↓
flow_do_job()       任务：遍历启用任务，受可选 limit 约束，返回 0/1/-1
        ↓
flow_full_skill()   练功：zuanyan() → lian()，均无事项时返回 1
        ↓
flow_suspend()      挂起：90 秒后回到空闲，轮询任务限制
```

`flow_do_job()` 遍历一轮任务若无进展则累计 `var.flow.loop`，连续 3 轮转练功；单次迭代超过 50 次强制退出，避免死循环。所有等待均带超时并显式返回错误码，`start()` 收到 `-1` 时走 `automation_reset()`。

### 导航与地图事件

- `gps/gps.lua` 的 `go(dst, mode)` 支持房间号、房间名、区域前缀、NPC、Tag、物品等多级 `parse()` 匹配，调用 `get_path`/`get_multipath` 寻路，`go_move`/`go_exec` 执行移动，并在 `go_return()` 统一清理。
- `map_events` 将特殊出口指令（如 `yell boat;enter`、`kill xxx;north`、`climb up2935`）映射到 `gps/events.lua` 的专用处理器；`maze` 标记迷宫房间。
- `gps/locate.lua` 的 `locate()` 用房间名/描述/出口/NPC/物品/相邻房间多策略定位，用于初始化与走丢后的恢复。
- `game/action.lua` 提供 `wait_no_busy`、`wait_no_fight`、`one_step` 等原子动作，供导航与任务层复用。

### 任务模块

`config.jobs` 默认注册 25 个任务（门派、斧头帮、巡城、万安寺、飞马镖局、周常任务等），默认仅启用「门派任务」与「斧头帮任务」；另有师父为金轮法王时加载的专属任务 `longxiang_pozhang`。

常规任务模块遵循统一模式：

- 内部用 `phase` 表定义任务阶段，以触发器组监听任务事件；
- 导出三元组 `config.jobs["任务名"].func / .efunc / .dfunc`，分别对应任务主函数、启用监听器、停用监听器；
- 复用 `go()` / `fight()` / `recover()` / `wait_line()` 等公共能力；
- 向 `flow_do_job()` 返回 `0`（未完成/无可做）、`1`（完成一轮）、`-1`（异常）。

`load_jobs()` 按 `config.jobs[k].enable` 动态 `require` 模块并执行 `efunc()`；未启用的任务执行 `dfunc()` 清理触发器，实现热切换。

> 特例：`longxiang_pozhang.lua` 只绑定 `func`，其触发器在模块 `require` 时直接注册，不提供 `efunc/dfunc` 热切换。该任务由 `start()` 按师父动态加载，不走 `load_jobs()` 的启停路径。

### 模块调用关系

| 调用方 | 被调方 |
| --- | --- |
| XML Trigger | `trigger_process` → `regex.match` → 触发器 `exec` |
| 触发器 `exec` / `wait_line` | `run()` → `send_cmd()` → Mudlet `send()` |
| `main.lua` | `config/client/common/gps/info/action/admin/statistics`；延迟加载 `flow` 与各 job |
| `flow.lua` | `go/locate/recover/zuanyan/lian/fight/statistics/reset` + `config.jobs[x].func` |
| `gps.lua` | `template/dir/locate/events` + `map` 数据 |
| `action.lua` | `general/recover/fight` |
| `game/info.lua` 触发器 | 写入 `env/profile/state/carryon/skills` |
| 各 job | `go/fight/recover/one_step/wait_no_busy` + 自身触发器组 |

## 稳定性设计

长期无人值守运行依赖以下机制：

| 机制 | 说明 |
| --- | --- |
| 自建触发器引擎 | 不依赖 Mudlet 触发器编辑器状态；遍历中变更走 pending 队列（`frame/trigger.lua`） |
| 行缓冲与控制台缓冲 | 行缓冲上限 100 行（`frame/trigger.lua`）；控制台缓冲限制 3000/300（`client.lua`） |
| 洪泛控制 | `common.lua` 按分号计数，`decline` 定时器每秒衰减 20，业务侧超阈值等待 |
| 等待超时 | `wait()` / `wait_line()` 注册超时定时器；部分恢复/重连流程设次数与墙钟上限，任务级等待仍以超时为主 |
| 发呆看门狗 | `automation_idle` 每 180 秒检查，连续两次无进展即 `automation_reset()`（`control/flow.lua`） |
| 日志死循环保护 | 1 秒内同一调试日志超过 1000 次触发自动重置（`common.lua`，仅 `debug.level > 1` 时启用） |
| 任务循环硬上限 | 迭代超过 50 次强制退出；挂起 90 秒；恢复重试超过 15 次放弃并走重置（`control/flow.lua`） |
| 导航失败重试 | 前往仓库最多重试 20 次并随机移动脱困（`control/flow.lua`） |
| 异常分支完备 | 昏迷/死亡/断线/疗伤/杀手/错误臂力均有恢复函数；鬼门关自动复活 |
| 断线续跑 | `automation.reconnect` 保存恢复表达式，重置后由 `main.lua` 重新执行并续跑 |
| 软重置优先 | `soft_reset=true` 只重建脚本状态，失败时可回退为整包 `reset_env()` |
| 重置前快照 | `reset()` 把 `automation/global` 落盘到 `log/*.tmp`，重启后恢复 buff、CD、物品、技能与统计 |
| 容错加载 | 配置、快照、协程恢复、触发器编译均有 `pcall`/错误输出保护 |
| 统计纯内存滚动 | `statistics_archive()` 跨小时后把统计桶移入内存历史，滚动淘汰 24 小时前的记录，全程不写盘 |

## 安装及配置

### [Mudlet](https://www.mudlet.org)

<p align="left">
    <a href="https://www.mudlet.org/download/">下载地址</a> •
    <a href="https://forums.mudlet.org/index.php">论坛</a> •
    <a href="https://wiki.mudlet.org/w/Manual:Contents">使用手册</a>
</p>

Mudlet 提供 Lua 5.1 兼容运行时，无需另行安装 Lua 或第三方模块。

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

下载清单（每个版本均保留 tag 归档链接；GitHub 实际文件名由服务端生成，通常为 `JHL-<版本号>.zip`，如 `JHL-3.4.zip`，并非固定的 `v3.4.zip`，需要固定名称可在下载后重命名）：

- [v4.0](https://github.com/jellysto/JHL/archive/refs/tags/v4.0.zip) — 当前版本（代码审查修复：高危 5、中危 24、低危 10，详见近期修复记录），tag `v4.0`

- [v3.5](https://github.com/jellysto/JHL/archive/refs/tags/v3.5.zip) — 上一版本（v3.4 之上修正巡城任务交肩章遇占用直接放弃的问题），tag `v3.5`

- [v2.1](https://github.com/jellysto/JHL/archive/refs/tags/v2.1.zip) — 控制台缓冲区下调版本，tag `v2.1`

- [v2.0](https://github.com/jellysto/JHL/archive/refs/tags/v2.0.zip) — CPU 优化版，tag `v2.0`

- [v1.5](https://github.com/jellysto/JHL/archive/refs/tags/v1.5.zip) — CPU 优化前基线，tag `v1.5`

- [v1.0](https://github.com/jellysto/JHL/archive/refs/tags/v1.0.zip) — 最初版本（2026-11-24 发布的原始代码），tag `v1.0`

- 解压至用户配置目录 .config 下，与原 mudlet 目录合并。

- 修改客户端环境配置文件 `.config/mudlet/profiles/<角色 ID>/current/autosave.xml`（刚合并模板时即为 `profiles/JHL/current/autosave.xml`）

将 `<filepath>` 中 `.config/mudlet/script/江湖路全自动机器人.xml` 文件所在路径改为当前用户配置目录

```xml
<mInstalledModules>
    <key>江湖路全自动机器人</key>
        <filepath>C:/Users/Administrator/.config/mudlet/script/江湖路全自动机器人.xml</filepath>
        <globalSave>0</globalSave>
    <priority>0</priority>
</mInstalledModules>
```

> `.gitignore` 不含任何排除规则，项目目录下全部文件（含 `profiles/JHL/` 默认模板与 `char.cfg`、运行时配置）均纳入版本控制，下载仓库即可得到完整目录。

## 游戏角色配置

- 从用户配置目录中整体复制 `profiles/JHL` 并更名为 `profiles/<角色 ID>`。注意 `profiles/JHL` 目录为默认模板，不可删除。

- 修改 `profiles/<角色 ID>/char.cfg` 文件，根据游戏角色自身情况调整相关配置。

`char.cfg` 是一个 Lua 5.1 脚本，由 `main.lua` 在启动时通过 `loadfile` 载入，用于覆盖 `control/config.lua` 中的默认项（如账号、密码、启用的任务、战斗配置等），因此不同角色可以共用同一套脚本。载入失败或文件不存在均视为严重错误：脚本会置 `config.load_failed`，并**禁止自动登录、自动挂机启动，以及手动 `login()` / `auto` 启动**；修复文件后重新加载脚本即可恢复。

> **覆盖方式很重要**：`char.cfg` 中对 `config.zuanyan`、`config.xue`、`config.lian`、`config.fight` 等**整表**的赋值会完全替换默认表，而不是逐项合并。内建默认表较丰富（如 `zuanyan` 20 项、`xue` 20 项），整表覆盖会让未写出的条目静默丢失。请从默认表复制完整结构后再修改，或写成字段级覆盖（如 `config.jobs["巡城任务"].enable = true`）。

注意：修改配置文件请使用支持 UTF-8 格式的文本编辑器。Windows 自带的记事本和写字板编辑可能出现乱码及添加隐藏字符等问题，造成机器人加载失败。

Windows 上可使用 vscode，notepad++，notpad2，ultraedit 等编辑工具。

## 配置参考

### 全局配置

`script/control/config.lua` 顶层字段：

| 字段 | 默认值 | 含义 |
| --- | --- | --- |
| `userid` / `passwd` | `nil` | 游戏账号与密码，应在 `char.cfg` 中为每个角色设置；模板仍为 `unknown`，未修改无法登录 |
| `flood` | `60` | 秒窗口内指令数上限（服务器限速 120 条/秒，默认留 50% 余量；lite 版固定为 30） |
| `skill_prior` | `false` | 是否提升技能优先于获取经验 |
| `save_pots` | `true` | 是否自动储存潜能 |
| `job_zuanyan` | `false` | 任务期间是否消耗潜能钻研 |
| `mole_limit` | `0` | 控制神上限 |
| `job_nl` | `"double"` | 任务打坐的目标内力。可填具体数字；`"double"` 表示最大内力的 **1.2 倍**（九阳神功层数 ≥1000 时为 `nl_max - 1`），并非 2 倍 |
| `beat_killer` | `false` | 遇到 NPC 杀手时是否战斗（否则逃跑） |
| `soft_reset` | `true` | `true` 只重建脚本状态；`false` 失败时回退整包重载 profile |
| `keepalive` | `false` | 是否启用 30 秒探活重连；设为 `true` 时 `main.lua` 末尾调用 `keepalive()` |

### 任务开关

`config.jobs` 中每个任务是一个表，常用字段：

| 字段 | 含义 |
| --- | --- |
| 数字索引项 | 任务显示名，同时作为 `config.jobs` 的键 |
| `name` | 对应的 `jobs/` 模块文件名（不含 `.lua`） |
| `enable` | 是否启用；`load_jobs()` 据此 `require` 模块并调用 `efunc()` |
| `active` | 任务当前是否活跃；部分任务由状态机在运行时调整，也可在配置中预设 |
| `limit` | 次数上限（最近 1 小时内的完成次数，当前默认未配置） |
| `echoose` | 任务专属选项（部分任务使用） |
| `contribution` | 门派任务贡献度限制（仅门派任务使用，模板设为 150） |

默认启用「门派任务」与「斧头帮任务」，其余任务默认 `enable = false`，按门派与角色需要在 `char.cfg` 中开启。

### 技能与战斗配置

- `config.zuanyan`：各技能钻研开关 `enable` 与地点 `place`（房间号），无事项时进入练功/挂起。
- `config.xue`：各技能学艺的师父 `master` 与地点 `place`。
- `config.lian`：需要练习的技能列表；`flow.lua` 会按武器类型补充 `config.lian.weapon`。
- `config.fight`：`armor`（护甲）、`others`（其它装备）、`["通用"]` 下的 `weapon`、`yuns`（内功）、`performs`（绝招）、`power`/`energy`（加力/加精）。可按任务名添加同名子表覆盖通用配置；留空项自动回退到通用值。

> `config.lua` 与 `profiles/JHL/char.cfg` 中的技能、战斗、钻研配置是**金轮法王角色的示例**（铜轮、`yun longxiang`、`dazhuan` 等），其它门派必须在 `char.cfg` 中完整覆盖，否则会使用不匹配的武器和技能。

> 修改 `char.cfg` 时建议只写要覆盖的字段，例如：
> ```lua
> config.userid = "myid"
> config.passwd = "mypass"
> config.jobs["斧头帮任务"].enable = false
> config.jobs["巡城任务"].enable = true
> config.soft_reset = true
> ```

### 数据文件与快照

运行在 `profiles/<角色 ID>/` 下：

| 文件 | 用途 |
| --- | --- |
| `char.cfg` | 默认角色配置模板（已随仓库分发，账号密码为 `unknown` 占位符，需按角色自行填写） |
| `log/global.tmp` | 重置前保存的 MUD 输出缓冲，重启后恢复上下文 |
| `log/automation.tmp` | 重置前保存的协程续跑表达式、任务状态、buff/CD 定时器、物品、技能、统计 |
| `log/<时间戳>.dump` | `dump` 别名导出的运行时全局状态快照，用于排错 |

加载：快照在 `main.lua` 启动时用 `pcall(table.load, ...)` 读取，成功后立即删除，避免重复恢复；失败只打印红色提示并跳过，不中断启动。

保存：`table.save` 只转义反斜杠和单引号，不转义换行与控制字符。若 MUD 输出中的颜色码/换行进入快照，可能导致下次启动时 `loadfile` 语法解析失败。

### 地图数据生成

`script/map.db` 是 SQLite 数据库，`rooms` 表字段为 `name, desc, exits, zone, links, esc, npcs, items, tags`。Lua 运行时实际使用的是由它生成的 `script/gps/map.lua`。

更新流程：

1. 修改/替换 `map.db`；
2. 在 Mudlet 中输入 `flush`，`client.lua` 的 `flush_map()` 读取 `rooms` 表、反序列化字段、附加 `room_id`，写回 `gps/map.lua`；
3. 别名 `flush` 随后重新执行 `gps/template.lua`，重新应用人工修正的地图链接补丁（`map_adjust()`）。

`flush_map()` 需要 Lua 的 `luasql.sqlite3` 模块；仅使用现成的 `gps/map.lua` 时无需该依赖。

> 地图补丁（临时封路、迷宫自环陷阱等）请写在 `gps/template.lua` 的 `map_adjust()` 中；直接修改 `gps/map.lua` 会在下次 `flush` 时被覆盖。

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

随后输入 `auto` 开始全自动挂机；确认命令是否生效可输入 `stat -s` 查看统计。

## 机器人指令

### 常用指令

- `auto [-f]` 开始全自动挂机
  - `-f`        可选参数，清空先前记录的所有任务暂存状态

- `reset [-f]` 重置机器人，机器人出错或希望终止全自动时可使用
  - `-f`        可选参数，重置后将归零当前记录的重置、重连、死亡次数统计

- `stat [-l|-s] [NUMBER]` 全自动任务信息统计
  - `-l`        可选参数，详细显示统计时间段内完成的所有任务清单
  - `-s`        可选参数，分类显示统计时间段内任务完成情况的概览（默认）
  - `NUMBER`    可选参数，需填具体数字，表示希望统计从当前时刻算起，过去多少小时内的任务情况（默认 1）

### 全部别名

别名由 `frame/alias.lua` 在运行时通过 `tempAlias` 注册：

| 别名 | 作用 |
| --- | --- |
| `auto [-f]` | 启动全自动：加载 `flow` 与任务模块并进入主循环 |
| `reset [-f]` | 重置机器人；`-f` 清空统计与暂存状态 |
| `stat [-l|-s] [N]` | 任务统计查询 |
| `/<Lua 代码>` | 直接在机器人沙箱中执行 Lua（调试用，如 `/print(config.flood)`） |
| `#N <命令>` | 将命令重复 N 次，可用 `%i` 占位当前序号 |
| `flush` | 从 `map.db` 重建 `gps/map.lua` 并重新应用地图补丁 |
| `debug <级别>` | 设置调试输出级别：`none` / `info` / `trace` |
| `dump` | 导出运行时全局状态到 `log/<时间戳>.dump` |
| `gps` | 立即重新定位当前房间 |
| `flyto <目标>` | 以飞遁模式导航到房间号/房间名/NPC 等目标 |
| `flynext` | 飞遁模式前往路径的下一房间 |
| `walkto <目标>` | 以步行模式导航到目标 |
| `walknext` | 步行模式前往路径的下一房间 |
| `query <目标>` | 解析导航目标并显示匹配结果 |
| `sync` | 同步技能配置（重新执行 `sync_skills()`） |
| `addyun <内功名> <状态名> <生效描述> <失效描述>` | 追加内功状态触发器描述到 `game/status.lua`（调试/维护用） |

> `auto` 与 `reset` 之外的大多数字段为开发/运维用途，普通挂机无需使用。

## 扩展开发

新增一个任务的基本步骤：

1. 在 `script/jobs/` 新建 `<name>_job.lua`，定义任务阶段表与触发器组；
2. 实现任务主函数，复用 `go()`、`fight()`、`recover()`、`wait_line()`，返回 `0/1/-1`；
3. 导出启用/停用函数并在文件末尾绑定：
   ```lua
   config.jobs["任务名"].func  = my_job
   config.jobs["任务名"].efunc = enable_my_job
   config.jobs["任务名"].dfunc = disable_my_job
   ```
4. 在 `control/config.lua` 的 `config.jobs` 中加入 `["任务名"] = { name = "<name>_job", active = false, enable = false }`；
5. 在角色 `char.cfg` 中按需设置 `enable` 与 `limit`，`reset` 或重登即可加载。

注意：

- 所有文件必须保存为 **UTF-8 编码 + LF 行尾**；新增触发器建议放入独立 group，便于 `efunc/dfunc` 成对启停。
- 新增模块必须同步加入 `client.lua` 中 `soft_reset()` 的 `reset_modules` 清单，否则软重置后该模块的旧状态不会被清理。
- 新增代码请保持 **Lua 5.1 兼容**：不要使用 Lua 5.2+ 引入的语法（如 `goto`、`::label::`、位运算符、`table.pack`/`table.unpack` 等），也不要在 `for` 循环体内重新赋值循环变量。语法校验请使用 Lua 5.1 的 `luac -p`。

## 近期修复记录

> 2026-12-05：v1.0 最初版本入库归档、console 缓冲改回 3000 行并保留任务挂起时空闲全量回收、kill_npc_exec 新增采花子索贿提示分支、GC stepmul 提升至 400 压低常驻内存、v4.0 发布（代码审查修复：5 高危、24 中危、10 低危）、版本标签 v3.5 并删除 v3.0~v3.4、巡城任务交肩章遇占用自动放下重交、v3.4 修正软重置模块白名单误报并覆盖发布、v3.4 修复 debug 模式日志输出 nil 并覆盖发布、v3.4 限制动态缓存上限并覆盖发布、v3.4 修正 `^\s` 预过滤开销并覆盖发布、v3.4 发布（削减每行触发与寻路峰值开销）、v3.3 发布（修正 v3.2 分配开销，降低 GC 压力）、v3.2 发布（低风险 CPU/内存优化，保持 v3.1 的 GPS 行为）、v3.1 发布（等待路径加固、状态清理与统计口径修正）、v3.0 发布（触发器同优先级顺序修正与热路径优化）、v2.1 发布（控制台缓冲区上限下调以节省内存）。

- **console 缓冲改回 3000 行**：曾试验下调至 2000 行省内存，权衡回滚翻看体验后改回 `setConsoleBufferSize(3000, 300)`；任务挂起时空闲全量回收（`flow_suspend` 每 120 秒一次 `collectgarbage("collect")`）保留。

- **v1.0 最初版本入库归档**：从 2026-11-24 发布的原始代码包构建无父提交 `735dbd2` 并打 annotated tag `v1.0` 推送远端，下载清单补 v1.0 行（lite 从未发布过 v1.0 构建，lite 清单不含）。现有历史与 v1.5/v2.0/v2.1 等旧 tag 指向均不受影响。

- **空闲时全量回收**：`flow_suspend` 任务全部冷却挂起的等待循环中每 120 秒执行一次 `collectgarbage("collect")`，把增量 GC 滞留的垃圾周期性清零（仅在空闲时机回收，避开战斗；每实例约再省 2~5MB）。

- **kill_npc_exec 新增采花子索贿提示分支**：`wait_line` 模式表在既有两条采花子拦路提示后新增 `^采花子挡住了你：喂，你总该意思意思吧？$`，命中后与其他拦路 NPC 一致走击杀流程（执行 kill 命令、等 NPC 死亡后重试前进）。

- **GC stepmul 提升至 400**：启动时 `collectgarbage("setstepmul", 400)`（默认 200）。CPU 优化后每行分配大幅减少、GC 启动变少，垃圾滞留导致常驻内存较 v1.5 抬高；stepmul 翻倍让 GC 每次推进更快，以少量 CPU 换取更低的堆水位。pause 保持默认 200（实测调低反而更差）。

- **v4.0 发布（依据《代码审查报告》修复）**：本版本按外部代码审查报告的修复批次建议，完成 5 条高危、24 条中危与 10 条低危修复，全部 53 个 Lua 文件通过 Lua 5.1 语法校验，关键修复（数字解析、小数舍入、时长格式化、触发器预筛、换钱记账、统计概览）通过独立功能模拟测试。
  - **高危**：`open_door` 对"这个方向没有出路/什么?"的失败提示显式转移动调整、其余重试加上限（原为无上限重发同一命令）；`baohu_job_p1` 末尾补任务失败兜底并登记"麻雀不熟练"分支（原隐式返回 nil 致 `var.job` 被其它任务接管）；换钱 `convert_currency` 目标货币改为累加并保留 0 余额条目保护（原把到账货币当支出扣掉）；`is_fighting` 超时出口补删 `fighting_hide_ga` 触发器（原 StopEval 触发器泄漏拖慢后续所有等提示符步骤）；`girl_job` 目的地解析改用 `get_room_id_by_name` 返回的整表并判空（原把表再包一层导致 p2 必崩）。
  - **中危**：`status.lua` 七伤状态改写 `state.buff["qishang"]`（原 `profile.buff` 不存在必报错）并在 main.lua 登记重连清理；`skills.lua` 三处 `enable` 表判空、`lian/zuanyan_prepare_state` 恢复使用形参阈值；`recover.lua` 两处未赋值 `rc` 返回改为 `return 1`；`chs2num` 支持量词"两"；屠龙刀 id 与两种矿石 `name` 修正；气血/精气阈值公式去掉平方（`qx/(qx_max*100/qx_pct)` → `qx/qx_max`，触发点由 83.7%/70.7% 修正为 70%/50%）；`one_step_exec` 逃跑失败加重试上限并查血量；`automation_reset` 统一返回数值、纯练功循环每轮重算任务启用状态并在连续失败后重置；住店事件推进 `env.current.id`（原重复触发住店）；方向表补 `in/left/right` 并修正 `get_reverse_dir`；恒山任务主动放弃改记"放弃"且不再触发 3600 秒长冷却；巡城肩章分支改为 `remove jian zhang`；寻访任务禁用时补删 OneShot 定时器；巡庄搜索重试计入持久计数；美女/胡家的"什么?"匹配修正；夺兽排除列表大小写统一、忙碌不再误拉黑而计入重试；胡家/蒙面人 1~3 秒超时放宽至 3~5 秒；统计概览以"记录中的任务"为准（被禁用任务的记录不再从总计中消失）。
  - **低危**：OneShot 定时器支持 function 回调；定时器组操作不再短路；日志死循环保护触发后复位计数；`^\s` 预筛放到多分支检查之后；紧凑路径缓存缺失 cost 补默认值；夺宝/蒙面人触发器与定时器组名统一；`show` 对 `<` 做 cecho 转义；`time.tohms` 按毫秒直算（跨年显示不再错）；`math.decimal` 负数对称舍入。
  - **暂缓项**：任务层 `-1` 语义收敛（70+ 调用点，需单独回归）、`tableEx` 原子写/深拷贝环检测、`state.exp`/`state.pot` 双来源字段确认、万安寺护送应答校验（需实机确认应答文本）、待实机确认清单 10 条。

- **版本标签 v3.5 并删除 v3.0~v3.3**：当前版本（含巡城任务肩章修复）定义为 v3.5，两仓库均在最新提交上打 annotated tag 并推送；下载清单顶部追加 v3.5 行，v3.0~v3.3 四个 tag 已从两仓库本地与远端删除，清单中对应行同步移除（这些版本的归档链接随之失效），v3.4 及更早的 v2.1 / v2.0 / v1.5 链接继续保留。

- **巡城任务交肩章遇占用自动放下重交**：`xuncheng_job.lua` 的 P3 交任务 `give jian zhang to lai ta` 在肩章仍处于穿戴状态时会收到"你正在使用肩章，请先放下再说。"，原逻辑将其视为未知回复直接转 P4 放弃任务。现在把该提示加入 `wait_line` 匹配模式，命中后执行 `remove all` 放下全部穿戴物、等待 2 秒后由既有循环重试 `give`；其余分支（忙着重试、不接受/没有物品转 P4、完成结算）语义不变。

- **v3.4 发布**：当前版本定义为 v3.4，annotated tag 已推送；下载清单新增 v3.4 链接。本版在保持原有逻辑与输出顺序的前提下降低每行与每次任务的峰值开销，并进一步压缩常驻内存：`regex.match` / `regex.match_w` 未命中时不再创建捕获表（超过 4 个捕获组回退原打包路径）；`trigger.add` 对 `^\s` 模式增加空白首字符必要条件预筛（含全角空格候选），普通模式仍走原字面量预筛；`run()` 对不含分号的命令走快路径；`parse()` 的区域前缀由正则改为 `string.sub`；`table.save()` 序列化去掉中间小表；`reset()` 清理 `var.carryon_backup` 残留。`get_path()` 改为节点浅拷贝，`go_move()` 仅在目标、地图版本、当前房间均在原路径上且未失效时复用已有 path，目的地/暂停/版本变化均会重置复用标记；`obj_analysis()` 将量词表提到模块局部并用 plain 查找预筛，`chs2num()` 增加按输入字符串的记忆化；`get_room_id_by_range()` 按 `map_version` 缓存 link 步数与船名判定，去重逻辑保持原样。常驻内存方面，`path_cache` 从 512 条节点表改为 256 条 `{ids, steps, costs, last}` 紧凑数组，命中时重建 node map，实测 512 条旧表示约 6.8MB、256 条紧凑表示约 1.2MB；删除未使用的 `map_index.room_list`；`statistics_archive()` 增加 `end_time` nil 守卫并清理超过 24 小时的 `processing` 残留；删除无读取方的 `automation.statistics.date`。实测后剔除了 `triggers.fire` 空 order 跳过与匹配缓存池两项（在密集触发器基准中反而慢 1%–4%）。覆盖发布前用 Mudlet 自带 `rex_pcre` 复测发现 `^\s` 预过滤在真实 PCRE 下会显著拖慢普通行，遂将空白判断改为 ASCII 首字节快路径 + UTF-8 空白回退，并在 `trigger_process()` 内按行缓存一次；同负载下 5% 空白行触发器由 6.29 秒降至 1.35 秒，50% 空白行由 6.55 秒降至 3.72 秒，24 小时典型负载从劣于 v2.1 转为约省 2.5 分钟 CPU。随后为长期挂机增加缓存上限：`chs2num()` 记忆化改为 512 条 FIFO，`triggers.exec_cache` 改为 256 条 FIFO，并将 `exec_cache_keys` 加入保留名与 dump 排除项；600 次写入验证表明缓存分别稳定在 512/256 条，最旧项可淘汰且最新项保持可用，PCRE 基准差异在 ±2% 内。继续排除路径缓存只读化、地图邻边索引与统计 `index.all` 等改动。

- **debug 模式日志修复**：修复 `message(level, dbg_src(2), output)` 在 Lua 中只取 `dbg_src()` 第一个返回值，导致 `info` / `trace` 模式下 `output` 为 nil、`common.lua` 的 `string.format` 抛出 `bad argument #4` 并使软重置回退整包重载的问题；在 `message()` 中统一还原正文并用调用栈补回行号，静态核对 532 处同类调用全部覆盖。

- **软重置模块白名单修正**：`debug trace` 下 `reset` 不再把 Mudlet 内置模块 `utf8`、`brimworks.zip` 误报为“软重置清单可能缺少模块”；`std_modules` 同时补充 `brimworks` 与 `lua-utf8` 别名，未知模块告警功能保持不变。

- **v3.3 发布**：上一版本，annotated tag 已推送；下载清单保留 v3.3 链接。本版修正 v3.2 的分配开销：298 处常量日志从 `message_l()` 改回 `message()`，236 处动态日志改为 debug 级别守卫包裹 `message()`，debug 关闭时不再创建闭包；`map_index` 增加按 `map_version` 缓存的 `room_list` / `room_key`，`roomsfrom()` 在全图查询时不再每次构建 3382 项哈希；`get_path()` 在 `map_version` 变化时清空路径缓存，避免旧版本路径常驻；修复初版 `get_room_ids_by_area()` 误调用局部 `map_index_get()` 导致寻访任务崩溃的问题。继续排除路径缓存只读化、地图邻边索引与统计 `index.all` 等改动。

- **v3.2 发布**：上一版本，定义为 v3.2，annotated tag 已推送；下载清单新增 v3.2 链接。本版仅包含低风险 CPU/内存优化：将全部剩余 `message()` 调用改为 `message_l()` 惰性输出；`unique_id()` 改为固定槽位数值计数器；`reset()` 仅在行缓冲签名变化时重写 `global.tmp`；缓存 `map_attr.zone` 区域键的降序排序结果；`set.eq` / `set.lt` 空表判断改用 `next(s)`；`stat_row()` 改用 `table.concat`；`trigger_process()` 复用按 order 的 `names` 缓冲池；`roomsfrom` / `roomsto` 用 `set.tokey` 哈希判断替代 `set.has` 线性扫描；寻访任务区域查询直接使用 `map_index_get().zone` 索引。明确保持 v3.1 的路径与地图定位语义，不包含路径缓存只读化、地图邻边索引或统计 `index.all` 等改动。

- **v3.1 发布**：上一版本，定义为 v3.1，annotated tag 已推送；下载清单新增 v3.1 链接。修复灵鹫任务 `wait_line` 布尔索引、飞马三处无超时等待、`wait_line_resume` 定时器堆积、龙象破障 `var.job` 占用与清理、`string.split` / `set.combine` 边界死循环、藏经阁/摸金触发器回调缺陷，并统一统计清空与淘汰口径。
- **v3.0 发布**：上一版本，包含触发器同优先级顺序修正、日志参数惰性化、路径缓存 FIFO 淘汰、地图倒排索引、统计次数索引与 `char.cfg` 保护收尾。
- **v2.1 发布**：控制台缓冲区下调版本定义为 v2.1，annotated tag 已推送；下载清单新增 v2.1 链接。

- **控制台缓冲区上限下调**：`client.lua` 的 `minimal_resources()` 中 `setConsoleBufferSize(5000, 500)` 改为 `(3000, 300)`，降低每个账号控制台的滚动缓冲上限（batch 仍为 10% 比例）。按 Mudlet 4.15.1 `TBuffer` 结构（每字符一个约 48 字节的 `TChar`）估算，单 console 由约 14 MB 降至约 9 MB；3 开 × 每开 3 账号共 9 个 console 合计省约 35~50 MB。脚本仅用 `get_lines(-1)` / `get_lines(-3)`，3000 行仍远够用，无功能影响。

> 2026-12-03：下载清单按版本逐条列出、版本标签与下载文件名带版本号、触发引擎遍历与匹配二次优化、README 不准确描述修订、触发引擎热路径性能优化、stat 汇总表折行空行修复、统计表列对齐重构、汇总表宽度收窄。

- **下载清单按版本逐条列出**：下载段落由"当前版本／优化前版本"的相对表述改为版本清单，v2.0、v1.5 各占一行并保留各自下载链接（文件名即版本号）。今后新增版本只往清单追加、不替换旧链接，避免版本迭代后旧版本下载入口丢失；当时仅列出远端已发布的 v1.5 / v2.0（后续追加的 v2.1 / v3.0 见上方下载清单），本地早期 tag `v-stable-2026-12-01` 未推远端、不列入。

- **版本标签与下载文件名带版本号**：CPU 优化前基线定义为 v1.5、当时当前版本定义为 v2.0，两仓库均打 annotated tag。README 下载链接由分支归档（`mudlet.zip`，无版本标识）改为指向对应 tag 的归档（`v2.0.zip` / `v1.5.zip`），下载文件名自带版本号，便于区分与留存各版本。

- **触发引擎遍历与匹配二次优化**：四项零语义变化的补充优化。① `trigger_process` 不再用 `pairs` 遍历 100 个 fire 桶并逐桶 `table.keys`+按 serial 排序，改为维护 `triggers.seq[order]` 有序数组（add 按新 serial 追加、disable 保留原位靠 `Enable` 标记跳过、enable 补回缺失项、delete 打 false 墓碑并在墓碑过半时压缩重建，旧版状态经迁移块从 fire 重建），300 触发器基准下新版完整管线 123μs/行、旧版仅遍历就要 311μs/行；② `trigger_process_pending` 空队列时直接返回；③ `regex.match_w` 无内层捕获组时直接返回 `{[0]=整串}`，免去 `set.remove` 移位；④ 锚定前缀预筛由 `string.sub` 切子串比较改为 `string.find(text, prefix, 1, true) ~= 1`（plain find，不分配子串）。`trigger.add` 保留名单补入 `seq`/`dead`。29 项语义等价性测试（注册顺序、StopEval/OneShot、disable/enable 往返保位、执行中增删触发器的当行快照语义、墓碑压缩、wait_line 的"先禁用后启用"路径、旧 fire 状态迁移等）全部通过。
- **README 不准确描述修订**：逐项核对代码后修正多处与现状不符的描述——`flood` 默认值 30 改回 60（30 为 lite 专属）；恢复重试上限 5 改为 15 次；统计归档的三处描述（稳定性设计表、数据文件表、已知注意事项）改为与代码一致的纯内存滚动，并删除已不存在的 `log/statistics.*` 条目；循环变量重赋值位置去掉不存在的 `game/general.lua`（实际仅 `gps/locate.lua` 的 `get_room_id_by_roomsfrom()` 与 `get_room_id_by_roomsto()` 两处），并把无法证实的"高版本收紧后报错"断言改为中性描述；安装配置路径补上缺失的 profile 层（`profiles/<角色 ID>/current/autosave.xml`）；触发器引擎描述补上 `exec_cache` 与 wrapped/prefix 预筛机制；2026-12-02 历史记录中亚秒显示 `<1秒` 加注指向后续的"1秒内"修改。文档中的数字（58 个 Lua 文件、约 3 万行业务代码、`gps/map.lua` 约 3.7 万行、`game/info.lua` 125 个 trigger.add、`stat` 默认统计 1 小时、init 重试 20 次、看门狗 180 秒、挂起 90 秒等）逐项核对均与代码一致，未改动。
- **触发引擎热路径性能优化**：`frame/trigger.lua` 的 `trigger_process_exec` 原本每行对每个触发器各调用一次 `get_lines(-1)[1]` 取当前行、每次拼接 `"("..pattern..")"` 再进 `rex.match`（内部构造 QRegularExpression），262 个触发器使这三件事每行重复 262 次。改为直接使用 `trigger_process` 已传入的行文本；`trigger.add` 时一次性预拼 `wrapped`，并用 `trigger_prefix` 从 pattern 提取"必然出现的前缀"（截取 `^` 之后到首个正则元字符之间的字面量，遇顶层 `|` 或 `*`/`?`/`{` 量词则放弃，无 `^` 锚定时改用包含判断）；执行时先用 `string.sub` 或 `string.find` 做纯文本预筛，不通过即返回。另外每行维护 pattern→不匹配 的缓存（只缓存 false，不共享捕获表），同 pattern 的多个触发器每行只进一次正则。`client.lua` 新增 `regex.match_w(text, wrapped)` 直接接收已包裹的 pattern。以三份真实挂机日志 6000 行、170 条可编译 pattern 交叉验证，正则命中而前缀未命中的 0 例；每行正则调用由 170 次降至 86 次（-49%），同时消除每行 262 次临时表分配与字符串拼接。
- **stat 汇总表仍折行修复**：列对齐重构后总宽 119 列，经验/潜能升至 5~6 位数（如 `192214`、`77609`）时行宽顶到终端边界，门派、哑仆等行的"完成数（成功率）"被折到下一行。将效率列由 `" / "..速率.." 每小时"`（19 列）改为仅速率 + 表头标注 `效率/时`（12 列），并收窄经验/潜能列（16→10）与用时列（18→19），汇总表总宽由 119 列降至 93 列（数据行 90 列），彻底脱离折行边界且更紧凑。

- **stat 统计表列对齐重构**：原汇总/列表视图用 `string.format` 混用 `%16s`（数字右对齐）与 `%-Ns`（文本左对齐），且 Lua 按**字符数**填充而中文显示宽度为 2 列，导致各列起点错位、观感凌乱。新增 `dispw()`（按 UTF-8 字节计算显示宽度，中文/全角算 2 列）、`ljw()`（按显示宽度左对齐填充）、`stat_row()`（多列拼行并去行尾空格），汇总视图与 `stat -l` 列表视图全部改为逐列左对齐布局；经验/潜能数字由右对齐改为左对齐，总宽由 129 列收窄到 119 列，顺带消除宽行折行风险。
- **stat 汇总表折行空行修复**：`statistics.lua` 汇总行格式以 `%-23s%-18s` 结尾，行尾带大量填充空格；任务名为 5 字（如斧头帮任务）且经验/潜能为 5 位数时，行显示宽度成为全表最宽并顶到终端折行边界，折到第二行的部分恰好全是尾部填充空格，形成一条看似空白的纯黑行（不占用深灰/黑交替换色位，故只出现在最宽行之后）。新增 `trim_tail()` 在 `show` 前去掉行尾填充空格，汇总视图与 `stat -l` 列表视图的表头、数据行、总计行统一处理。

- **触发器同优先级顺序修正**：12-04 的 seq 重构中，`trigger.add` 只对 `Enable=true` 的触发器入 seq，`enable()` 又把延迟启用的触发器追加到末尾，导致同一 order 内的执行顺序由“注册 serial 升序”退化为“启用顺序”。现改为所有触发器注册即按 serial 有序插入 seq，启用/禁用只改 `fire` 与 `options.Enable`；`trigger_process` 按行快照当前启用的 serial 顺序执行，避免执行期增删造成索引错位；旧状态迁移按全量 `triggers` 重建 seq。`mojin_pattern` 这类“注册顺序即语义”的重叠触发器不再受 `pairs` 启用顺序影响。
- **热路径与配置保护收尾**：`message()` 调用统一用 `dbg_src(2)` 替代两次 `debug.getinfo(1)`，重型 `table.tostring` 参数改由 `message_l()` 惰性构造；`gps/gps.lua` 路径缓存改 FIFO 单项淘汰（上限仍 512），不再每次 `table.keys` 计数并整表清空；`gps/locate.lua` 建立随 `map_version` 失效的 name/desc/npc/item/tag/zone 倒排索引；`statistics_count()` 改用按任务名维护的时间戳索引，`reset()` 快照不再写入可重建的统计索引。`char.cfg` 缺失或解析失败时，`auto`、`login()` 与自动登录入口统一禁止启动；文档同步修正控制台缓冲 3000/300、递归上限表述与 `char.cfg` 覆盖范围。

> 2026-12-02：统计口径与项目结构调整、debug 模式稳定性修复、档案负数属性解析修复、软重置白名单补全、统计亚秒显示修复。

- **stat 空行修复**：`statistics.lua` 的 `format_elapsed` 对 0 用时返回 `"<1秒"`，是统计输出中唯一含 `<` 的文本；`show` 底层走 Mudlet `cecho` 颜色标记解析，未转义的 `<` 被当作颜色标记吞掉，导致 0 数据任务行（如未执行但启用的任务）整行内容不可见、在 `stat` 汇总表中显示为空行。改为 `"1秒内"` 后该行任务名与 0 数据正常显示。
- **debug 软重置误报噪音消除**：`client.lua` 的 `std_modules` 补入 Mudlet 内置库与入口模块 `yajl`、`lua-utf8`、`zip`、`rex_pcre`、`lfs`、`gmod`、`main`，使 debug 级别下 `check_reset_modules()` 不再把这些无状态模块报成"软重置清单可能缺少模块"；不影响业务模块的重置清理。
- **档案负数属性导致门派任务战斗不触发**：`game/info.lua` 的 `get_profile_l1` 正则把臂力/先天臂力写成 `(\d+)`，遇到负数值（如 `臂力：-132/ 10`）时整行不匹配，`profile.name` 无法解析；而门派任务的 `family_job_info`、`family_job_enemy` 等 trigger 在注册时就拼入 `profile.name`，名字缺失导致敌人喊话匹配不上、不进入战斗。将 L1/L2/L3 的天赋数值字段（臂力、根骨、身法、悟性、容貌、运气及其先天值）统一改为 `[-\d]+`，与已有的状态行和悟性写法一致。
- **trace 调试级别下 reset 崩溃修复**：`gps/locate.lua` 的 `locate()`、`get_room_id_by_name()` 与 `gps/gps.lua` 的 `parse()` 三处 `message()` 调用误把返回两个值的 `dbg_src(2)` 放在参数列表中间，只取到首个返回值导致后续参数错位、`output` 变为 `nil`，`string.format` 抛出 `bad argument #4`；改为 `debug.getinfo(1).source, debug.getinfo(1).currentline`，与项目其余日志调用一致。此前 `debug.level` 为 0/1 时 trace 分支不执行故不暴露，开启 `debug trace`（level=2）后 reset→`init()`→`locate()` 必崩并触发"协程连续异常，已暂停自动恢复"。
- **flow 恢复重试改为只重试恢复动作**：`control/flow.lua` 的准备阶段在 `recover()` 返回 1 时，由递归重跑整个 `flow_prepare_job`（重复整理物品、存取潜能、移动等准备流程）改为 `while` 循环只重试 `recover()`，每次间隔 0.5 秒；15 次仍超限则返回 `-1` 走重置。避免单次恢复失败被放大成一整轮准备流程的耗时与副作用。
- **flow 恢复重试收敛为 15 次并改走重置**：`control/flow.lua` 的 `recover_retry` 上限由 50 收敛到 15 次，超阈值出口由 `return`（返回 nil）改为 `return -1`，连续恢复失败后走 `automation_reset()` 而非状态未恢复就带病做任务；`game/recover.lua` 的三个恢复动作仍保持 50 次（实际游戏中基本到不了该上限）。
- **恢复动作次数放宽为 50**：`game/recover.lua` 的 `yun_recover`、`wait_recover`、`dulong_yun_cure` 三处恢复重试上限由 5/20/5 次放宽到 50 次（`yun_regenerate` 原本已是 50），避免偶发波动时过早放弃。
- **ask 回复漏匹配修复**：`jobs/baohu_job.lua`、`jobs/chujian_job.lua`、`jobs/yapu_job.lua` 的 ask 辅助函数改为一次等待所有回复，不再先被 echo 命中后再二次等待；"无法答覆"按目标不在场处理，避免超时后返回 `-1` 触发 `automation_reset()`。保护任务的援助/刺客/金牌询问同步补上该回复分支。
- **统计效率口径**：`control/statistics.lua` 的单项与总计效率分母统一为统计窗口时长（`span`）、单位统一为"每小时"，修正原按净执行时间外推导致的虚高；亚秒级任务用时当时显示为 `<1秒`（后因 `<` 被 `cecho` 当作颜色标记吞掉，已于 2026-12-03 改为"1秒内"，见上文）。
- **统计改为纯内存滚动**：`control/statistics.lua` 取消按小时写盘（`log/statistics.*`），改为在内存中持续累积并滚动淘汰 24 小时前的记录，避免频繁写硬盘的同时保证 24 小时内 `stat` 准确；查询不再读取历史文件。
- **美女任务**：`jobs/girl_job.lua` 每个地点只执行一次 `id here`，0.5 秒无新输出即前往下一地点。
- **`char.cfg` 保护**：加载失败时置 `config.load_failed` 并禁止自动登录与挂机，避免按默认配置误跑。
- **项目拆分**：lite 版（删除摸金、藏经阁、要犯三任务）推送到独立的 `JHL-lite` 仓库；完整版推送到 `JHL` 仓库。
- **全量入库**：`char.cfg` 作为默认模板入库（账号密码为 `unknown` 占位符），并清空 `.gitignore` 排除规则，目录内所有文件纳入版本控制。
- **单向同步脚本**：项目目录外的 `sync_lite.sh` 用 git rebase 把 lite 的删除补丁重放到完整版最新提交，实现"完整版 → lite"单向同步。
- **lite 防 flood 阈值**：lite 版 `config.flood` 设为 30，完整版保持 60；该差异为 lite 本地专属配置，后续同步不会覆盖。

> 2026-12-01（全面代码审查）：完成 64 项修复，涉及 27 个 Lua 文件 + 2 个配套文件；按文件归类、每处给出原因/前后对比/影响/隐患的详细记录见仓库外的 `JHL-mudlet-代码审查与优化建议.md`。要点如下。

- **范围**：分 P0/P1/P2/A/R/历史遗留/X 等多批，覆盖基础库、运行时层、控制层、加载链、导航、领域、任务各层；全部 `luac5.1 -p` 通过，关键修改有 Lua 5.1 功能实测。
- **稳定性修复**：重连快照去掉 `pcall` 包裹可 yield 函数（Lua 5.1 下跨 C 边界会崩）；`family_job` 空门派配置加兜底；模块顶层不调用未定义全局，修复启动期 `trigger_process is nil`。
- **导航与战斗**：路径缓存 + keep 模式替代部分重算；乘船/冰面卸甲判断、取药成功/失败分支、臂力检查间隔（60 秒）、斧头帮恢复时序等修复。
- **设计取舍**：flush 不热更新地图、Gag 不删行、统计归档不落盘等 6 项经确认保持原样。
- **遗留待办**：测试/CI 未建立；完整 Dijkstra 重构、模块返回表替代全局、任务迁移公共骨架等结构性大改留待后续灰度；部分运行时时序项建议实机长期观察。

> 2026-11-27：集中修复以下问题。

- **行尾统一**：将 `script/jobs/ftb_job.lua` 以及另外 15 个 CRLF 文本文件统一转换为 LF；二进制文件 `script/map.db`、`profiles/JHL/port`、`profiles/JHL/url`、`profiles/JHL/encoding` 保持不变。转换仅改变行尾，代码内容未变，涉及的 Lua 文件均通过 **Lua 5.1** `luac -p` 校验。
- **`is_own()` 返回值修复**：恢复与上游一致的语义——背包内返回 `true`，容器中返回容器键，未持有或 `carryon` 数据缺失返回 `false`。同步将 `flow.lua`、`fight.lua`、`family_job.lua`、`songshan_job.lua`、`action.lua` 中的布尔等值比较改为真值判断；`action.lua`、`recover.lua`、`gps/events.lua` 中依赖容器名的取物逻辑恢复正常。
- **`check_arm()` 早期误判修复**：在 `run_score()` 成功后用 `profile.name` 判断 `score` 是否已解析；未解析时跳过本次臂力检查，避免初始化阶段 `str = 0` 被误判为臂力异常并触发 `quit`。解析完成后的真实异常仍按原流程保存快照并重连恢复。
- **`one_step_get_dir()` 特殊出口修复**：用 `get_desc_dir()` + `get_long_dir()` 标准化中文/短方向；同时匹配 `regular_dir(k)`（如 `knock gate;north → north`）与 `regular_dir(want..房间号)`（兼容 `out2048`），并用 `alternative_next[dir]` 保留实际目标房间号，避免移动后 `env.current.id` 丢失。
- **验证**：`is_own()` 的背包/容器/未持有/空数据四种情况、`check_arm()` 的未解析/正常/异常三种情况、普通方向/房间号后缀/特殊出口三种映射均通过针对性测试。

> 2026-11-27（文档）：按"Mudlet 专用、仅 Lua 5.1"的定位重写运行环境与客户端支持说明，并依据静态分析结果校正 `job_nl="double"` 语义、`limit` 语义、统计归档、`char.cfg` 覆盖方式、`longxiang_pozhang` 特例等描述。

- **乘船 / 冰面卸甲判断修复**：`gps/events.lua` 的 `jump_boat()` / `walk_ice()` 把 `carryon.wield ~= ""` 改为 `carryon.wield[1] ~= ""`（并保留 nil 检查）。原写法把武器表与字符串比较，条件恒为真，导致未装备武器时也会执行 `unwield()`；修复后仅在实际持有武器时才卸下。
- **臂力检查间隔修复**：`control/flow.lua:442` 把 `time.epoch() - automation.last_arm_check >= 60` 改为 `>= 60000`。`time.epoch()` 返回毫秒值（`os.time()*1000`，秒粒度），`60` 实为 60 毫秒，等价于"跨秒即检查"，导致每轮准备期都执行 `check_arm() → run_score()`，额外刷 `score` 并推高洪泛计数。修复后为每 60 秒检查一次。
- **取药缓存分支修复**：`game/recover.lua:832` 的 `wait_line` 成功/失败分支反转。原实现在失败消息（"那里面没有任何东西。"等）时把容器缓存中的药凭空写入背包，递归 `is_own()` 误判为已持有，`take()` 后游戏背包实际无药，本次吃药被静默跳过。修复后：仅当消息含"中拿出"（取药成功）才更新背包与容器缓存；失败时清除过期容器缓存，交由 `aquire()` 重新获取，避免递归误判。该问题在上游版本中同样存在。
- **斧头帮恢复时序彻底修复**：`jobs/ftb_job.lua` 的 `ftb_job_active()` 原本无条件把 `config.jobs["斧头帮任务"].active` 置为 true。若 CD timer 到期时 `var.job` 正被其它任务（如要犯任务）占用，激活后会立刻被 `ftb_job()` 的冲突分支（`:59-62`）再次禁用，而 OneShot timer 已删除，导致任务卡住直到 reset。修复要点：
  - `ftb_job()` 冲突分支（`:59-66`）在禁用自身时挂一个独立的 180 秒重试 timer `ftb_job_wait`；
  - `ftb_job_active()`（`:710-724`）发现 `var.job` 被占用时同样挂 `ftb_job_wait`、不激活，`var.job` 释放后删除该 timer 并激活。
  - **不能重挂同名 `ftb_job_cd`**：它是 OneShot，其回调字符串末尾由 timer 引擎自动追加 `timer.delete('ftb_job_cd')`，回调内重挂的同名 timer 会被这句立刻删掉。故使用独立名字的普通（重复）timer，避免被误删。该机制为各任务通用，改 timer 引擎会影响全部 116 处 OneShot 用法，因此只在 ftb 侧规避。
  - 覆盖两条路径：CD 到期时正被占用、以及被冲突分支禁用时根本没有 CD timer。不改要犯任务"一直做到不让做"的设计，也不影响任务正常 CD 语义。

> 2026-11-27（验证）：臂力间隔、取药分支与斧头帮恢复时序三处修复均通过 Lua 5.1 语法校验及隔离测试（阈值时序 4 项、取药成功/失败/超时分支 13 项、斧头帮恢复时序 18 项，合计 35 项；其中含对 OneShot 自动删除导致旧方案失效的复现验证）。

> 要犯任务默认 `enable=false`，上述互斥时序在当前配置下不触发。

## 已知注意事项

- **运行环境**：本套脚本仅支持 Lua 5.1 / Mudlet。`gps/locate.lua` 中两处循环变量重新赋值是 Lua 5.1 允许的写法，请勿以高版本 Lua 的解释器运行，也不要以高版本 `luac` 的校验结果为准。
- **日志死循环保护**：`common.lua` 按秒粒度比较同一条调试日志的出现时间（对 `time.epoch()` 取 `math.floor(epoch / 1000)`），1 秒内累计超过 1000 次触发自动重置；默认仅在 `debug.level > 1` 时启用。
- **初始化重试**：`main.lua` 的 `init()` 最多尝试 20 次，每次等待超时后重连并等待 10 秒，20 次均失败后返回 `-1`。
- **统计不落盘**：任务统计为纯内存滚动，`statistics_archive()` 跨小时后把旧统计桶移入内存历史并淘汰 24 小时前的记录，不做任何写盘；需要长期历史统计请自行扩展该函数。
- **快照序列化**：`table.save` 不转义换行与控制字符，含颜色码的全局状态写入 `log/*.tmp` 后可能导致下次启动解析失败（已有 `pcall` 兜底，但全量状态会丢失）。
- **默认配置为角色专属**：`config.lua` / `char.cfg` 的武器、内功、钻研技能为金轮法王示例；其它门派务必完整覆盖。
- `main.lua` 末尾的 `keepalive()`（30 秒探活重连）由顶层 `config.keepalive` 控制，默认 `false`（关闭）；设为 `true` 即启用，无需改动 `main.lua`。
- `login()` 并非由 XML 直接注册，而是由 `game/info.lua` 中匹配登录成功的触发器调用。
- `profiles/JHL` 是默认模板，`char.cfg` 与运行时配置均随仓库分发（账号密码为 `unknown` 占位符）；升级脚本时角色应按自身情况修改 `char.cfg`，不要直接用模板覆盖已有配置。`.gitignore` 不含排除规则，目录内全部文件都纳入版本控制，打包无需手动包含。
