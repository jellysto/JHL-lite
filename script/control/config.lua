config = {
    userid      = nil,          -- 用户 ID
    passwd      = nil,          -- 登录密码
    flood       = 40,           -- 单次传输指令数上限
    skill_prior = false,        -- 是否提升技能优先于获取经验
    save_pots   = true,         -- 是否自动储存潜能
    job_zuanyan = false,        -- 任务期间是否消耗潜能钻研
    job_dulong  = false,        -- 毒龙任务手动开关，true 开启（仍受毒龙大法等级/潜能条件约束），false 关闭
    mole_limit  = 0,            -- 控制神上限
    job_nl      = "double",     -- 任务所需内力, 可添写 具体数字(如: 10000) 或 "double"(表示最大内力值的双倍)
    beat_killer = false,        -- 遇到 NPC 杀手时是否战斗
    fight_min_qx = 60,          -- 任务战斗的最低气血百分比，低于该值不接任务/不战斗，先去练功回血
    soft_reset  = true,         -- 重置时只重建脚本状态，不重载 profile（false 为整包重载）
    jobs = {
        "门派任务",     ["门派任务"]     = { name = "family_job", active = false, enable = true },         --公共任务
        "寻访任务",     ["寻访任务"]     = { name = "visit_job", active = false, enable = false },         --公共任务
        "念珠任务",     ["念珠任务"]     = { name = "nianzhu_job", active = false, enable = false },       --峨嵋
        "锄奸任务",     ["锄奸任务"]     = { name = "chujian_job", active = false, enable = false },       --华山
        "哑仆任务",     ["哑仆任务"]     = { name = "yapu_job", active = false, enable = false },          --桃花岛
        "斧头帮任务",   ["斧头帮任务"]   = { name = "ftb_job", active = true, enable = true },             --公共任务
        "嵩山任务",     ["嵩山任务"]     = { name = "songshan_job", active = false, enable = false },      --负神公共任务
        "恒山任务",     ["恒山任务"]     = { name = "hengshan_job", active = false, enable = false },      --正神公共任务
        "夺宝任务",     ["夺宝任务"]     = { name = "duobao_job", active = false, enable = false },        --星宿
        "胡家任务",     ["胡家任务"]     = { name = "hujia_job", active = false, enable = false },         --胡家
        "灵鹫任务",     ["灵鹫任务"]     = { name = "lingjiu_job", active = false, enable = false },       --灵鹫
        "美女任务",     ["美女任务"]     = { name = "girl_job", active = false, enable = false },          --白驼（公共）
        "巡庄任务",     ["巡庄任务"]     = { name = "xunzhuang_job", active = false, enable = false },     --白驼
        "夺兽任务",     ["夺兽任务"]     = { name = "duoshou_job", active = false, enable = false },       --万兽
        "昆仑任务",     ["昆仑任务"]     = { name = "kunlun_job", active = false, enable = false },        --昆仑 
        "种子任务",     ["种子任务"]     = { name = "zhongzi_job", active = false, enable = false },       --昆仑
        "大理治安",     ["大理治安"]     = { name = "zhian_job", active = false, enable = false },         --大理
        "巡山任务",     ["巡山任务"]     = { name = "xunshan_job", active = false, enable = false },       --明教
        "保护任务",     ["保护任务"]     = { name = "baohu_job", active = false, enable = false },         --古墓黄衫弟子
        "灭门任务",     ["灭门任务"]     = { name = "miemen_job", active = false, enable = false },       --古墓李莫愁弟子
        "蒙面人任务",   ["蒙面人任务"]   = { name = "mengmian_job", active = false, enable = false },      --华山（公共）
        "巡城任务",     ["巡城任务"]     = { name = "xuncheng_job", active = false, enable = false },      --官府
        "平叛任务",     ["平叛任务"]     = { name = "pingpan_job", active = false, enable = false },     --日月神教
        "万安寺任务",   ["万安寺任务"]   = { name = "was_job", active = false, enable = false },           --公共任务
        "飞马镖局",     ["飞马镖局"]     = { name = "feima_job", active = false, enable = false },         --公共任务
    },
    zuanyan = {     -- 钻研技能
        "parry",    ["parry"]   = { enable = "", place = 1653 },
        "dodge",    ["dodge"]   = { enable = "", place = 1653 },
        "strike",   ["strike"]  = { enable = "", place = 1653 },
        "cuff",     ["cuff"]    = { enable = "", place = 1653 },
        "hand",     ["hand"]    = { enable = "", place = 1653 },
        "finger",   ["finger"]  = { enable = "", place = 1653 },
        "claw",     ["claw"]    = { enable = "", place = 1653 },
        "kick",     ["kick"]    = { enable = "", place = 1653 },
        "sword",    ["sword"]   = { enable = "", place = 1653 },
        "blade",    ["blade"]   = { enable = "", place = 1653 },
        "club",     ["club"]    = { enable = "", place = 1653 },
        "stick",    ["stick"]   = { enable = "", place = 1653 },
        "hammer",   ["hammer"]  = { enable = "", place = 1653 },
        "pike",     ["pike"]    = { enable = "", place = 1653 },
        "staff",    ["staff"]   = { enable = "", place = 1653 },
        "whip",     ["whip"]    = { enable = "", place = 1653 },
        "stroke",   ["stroke"]  = { enable = "", place = 1653 },
        "hook",     ["hook"]    = { enable = "", place = 1653 },
        "axe",      ["axe"]     = { enable = "", place = 1653 },
        "force",    ["force"]   = { enable = "", place = 1653 },
    },
    xue = {
        "parry",    ["parry"]   = { master = "", place = "" },
        "dodge",    ["dodge"]   = { master = "", place = "" },
        "strike",   ["strike"]  = { master = "", place = "" },
        "cuff",     ["cuff"]    = { master = "", place = "" },
        "hand",     ["hand"]    = { master = "", place = "" },
        "finger",   ["finger"]  = { master = "", place = "" },
        "claw",     ["claw"]    = { master = "", place = "" },
        "kick",     ["kick"]    = { master = "", place = "" },
        "sword",    ["sword"]   = { master = "", place = "" },
        "blade",    ["blade"]   = { master = "", place = "" },
        "club",     ["club"]    = { master = "", place = "" },
        "stick",    ["stick"]   = { master = "", place = "" },
        "hammer",   ["hammer"]  = { master = "", place = "" },
        "pike",     ["pike"]    = { master = "", place = "" },
        "staff",    ["staff"]   = { master = "", place = "" },
        "whip",     ["whip"]    = { master = "", place = "" },
        "stroke",   ["stroke"]  = { master = "", place = "" },
        "hook",     ["hook"]    = { master = "", place = "" },
        "axe",      ["axe"]     = { master = "", place = "" },
        "force",    ["force"]   = { master = "", place = "" },
    },
    lian = {        -- 练习技能
        "finger",   ["finger"]  = { "", "" },
        "dodge",    ["dodge"]   = { "", "" },
        "strike",   ["strike"]  = { "", "" },
        "sword",    ["sword"]   = { "", "" },
        "club",     ["club"]    = { "", "" },
        "hand",     ["hand"]    = { "", "" },
        "kick",     ["kick"]    = { "", "" },
    },
    fight = {       -- 战斗配置
        armor = "党卫军衣:nasos uniforms",                               -- 装备护甲
        others = {},                                                     -- 其他装备
        ["通用"] = {        -- 默认设置
            weapon = { "铜轮:fa lun", "" },                                                       -- 装备武器
            yuns = { "yun longxiang" },                                                           -- 内功技能
            performs = { "perform dazhuan", "perform hand.xinyin", "perform strike.fen" },        -- 外功技能
            power = "max", energy = "max",                                                        -- 加力/加精
        },
        ["门派任务"] = {    -- 独立设置
        },
        ["斧头帮任务"] = {  -- 留空配置项采用通用配置
        },
        ["寻访任务"] = {
        },    
        ["嵩山任务"] = {
        },
        ["恒山任务"] = {
        },
        ["夺宝任务"] = {
        },
        ["胡家任务"] = {
        },
        ["灵鹫任务"] = {
        },
        ["美女任务"] = {
        },
        ["巡庄任务"] = {
        },
        ["夺兽任务"] = {
        },
        ["昆仑任务"] = {
        },
        ["种子任务"] = {
        },
        ["大理治安"] = {
        },
        ["巡山任务"] = {
        },
        ["保护任务"] = {
        },
        ["灭门任务"] = {
        },
        ["锄奸任务"] = {
        },
        ["蒙面人任务"] = {
        },
        ["巡城任务"] = {
        },
        ["哑仆任务"] = {
            power = "0", energy = "1",
        },
        ["平叛任务"] = {
        },
        ["万安寺任务"] = {
            power = "0", energy = "1",
        },
        ["飞马镖局"] = {
            power = "0", energy = "1",
        },
        ["念珠任务"] = {
        },
    }
}