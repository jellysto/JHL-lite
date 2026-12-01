-- 藏经阁任务 NPC 姓名->拼音转换表
Name = {};

-- 复字映射：复姓 + 日式姓名 + 复字昵称
Name.DoubleName = {
    ["安仓"] = "ancang",    ["安纯"] = "anchun",    ["安木"] = "anmu",      ["安奈"] = "annai",
    ["安室"] = "anshi",     ["安治"] = "anzhi",     ["傲气"] = "aoqi",      ["傲情"] = "aoqing",
    ["八宝"] = "babao",     ["八步"] = "babu",      ["八卦"] = "bagua",     ["百变"] = "baibian",
    ["百劫"] = "baijie",    ["百里"] = "baili",     ["白杀"] = "baisha",    ["佰赏"] = "baishang",
    ["伴花"] = "banhua",    ["暴雨"] = "baoyu",     ["霸天"] = "batian",    ["霸王"] = "bawang",
    ["北方"] = "beifang",   ["北海"] = "beihai",    ["本刚"] = "bengang",   ["本户"] = "benhu",
    ["本田"] = "bentian",   ["伯佐"] = "bozuo",     ["单于"] = "chanyu",    ["痴情"] = "chiqing",
    ["痴心"] = "chixin",    ["川岛"] = "chuandao",  ["川野"] = "chuangye",  ["川息"] = "chuanxi",
    ["楚晋"] = "chujin",    ["春风"] = "chunfeng",  ["纯美"] = "chunmei",   ["淳于"] = "chunyu",
    ["次郎"] = "cilang",    ["催花"] = "cuihua",    ["大村"] = "dacun",     ["大岛"] = "dadao",
    ["大观"] = "daguan",    ["大门"] = "damen",     ["大漠"] = "damo",      ["岛寿"] = "daoshou",
    ["稻造"] = "daozao",    ["大竹"] = "dazhu",     ["东方"] = "dongfang",  ["东郭"] = "dongguo",
    ["东海"] = "donghai",   ["东门"] = "dongmen",   ["东乡"] = "dongxiang", ["东芝"] = "dongzhi",
    ["断肠"] = "duanchang", ["断魂"] = "duanhun",   ["断截"] = "duanjie",   ["断门"] = "duanmen",
    ["端木"] = "duanmu",    ["段千"] = "duanqian",  ["断情"] = "duanqing",  ["断意"] = "duanyi",
    ["夺魂"] = "duohun",    ["夺命"] = "duoming",   ["恶鬼"] = "egui",      ["翻天"] = "fantian",
    ["法子"] = "fazi",      ["飞花"] = "feihua",    ["飞雨"] = "feiyu",     ["丰国"] = "fengguo",
    ["富冈"] = "fugang",    ["福星"] = "fuxing",    ["岗仓"] = "gangcang",  ["公良"] = "gongliang",
    ["公孙"] = "gongsun",   ["公西"] = "gongxi",    ["公羊"] = "gongyang",  ["公冶"] = "gongye",
    ["公子"] = "gongzi",    ["光夫"] = "guangfu",   ["广末"] = "guangmo",   ["光云"] = "guangyun",
    ["孤独"] = "gudu",      ["归海"] = "guihai",    ["龟田"] = "guitian",   ["谷梁"] = "guliang",
    ["海上"] = "haishang",  ["黑杀"] = "heisha",    ["赫连"] = "helian",    ["横田"] = "hengtian",
    ["河朔"] = "heshuo",    ["红杀"] = "hongsha",   ["候本"] = "houben",    ["侯爷"] = "houye",
    ["皇甫"] = "huangfu",   ["护法"] = "hufa",      ["护花"] = "huhua",     ["惠美"] = "huimei",
    ["慧美"] = "huimei",    ["慧子"] = "huizi",     ["惠子"] = "huizi",     ["火云"] = "huoyun",
    ["呼延"] = "huyan",     ["夹谷"] = "jiagu",     ["截血"] = "jiexue",    ["截穴"] = "jiexue",
    ["极乐"] = "jile",      ["井春"] = "jingchun",  ["井光"] = "jingguang", ["井上"] = "jingshang",
    ["静香"] = "jingxiang", ["敬一"] = "jingyi",    ["金火"] = "jinhuo",    ["金童"] = "jintong",
    ["酒井"] = "jiujing",   ["九幽"] = "jiuyou",    ["绝断"] = "jueduan",   ["绝情"] = "jueqing",
    ["俊树"] = "junshu",    ["俊雄"] = "junxiong",  ["君子"] = "junzi",     ["老邪"] = "laoxie",
    ["雷电"] = "leidian",   ["雷霆"] = "leiting",   ["雷震"] = "leizhen",   ["冷傲"] = "lengao",
    ["冷血"] = "lengxue",   ["冷雨"] = "lengyu",    ["乐正"] = "lezheng",   ["梁丘"] = "liangqiu",
    ["铃宏"] = "linghong",  ["令狐"] = "linghu",    ["铃木"] = "lingmu",    ["六夺"] = "liuduo",
    ["六郎"] = "liulang",   ["六顺"] = "liushun",   ["罗汉"] = "luohan",    ["罗刹"] = "luosha",
    ["梦二"] = "menger",    ["灭情"] = "mieqing",   ["灭心"] = "miexin",    ["灭意"] = "mieyi",
    ["明美"] = "mingmei",   ["明子"] = "mingzi",    ["漠北"] = "mobei",     ["牧夫"] = "mufu",
    ["慕容"] = "murong",    ["南方"] = "nanfang",   ["南宫"] = "nangong",   ["南郭"] = "nanguo",
    ["南海"] = "nanhai",    ["南洋"] = "nanyang",   ["宁次"] = "ninggci",   ["欧阳"] = "ouyang",
    ["判官"] = "panguan",   ["朋美"] = "pengmei",   ["朋子"] = "pengzi",    ["飘香"] = "piaoxiang",
    ["飘雪"] = "piaoxue",   ["飘雨"] = "piaoyu",    ["拼命"] = "pinming",   ["菩萨"] = "pusa",
    ["濮阳"] = "puyang",    ["千变"] = "qianbian",  ["浅岛"] = "qiandao",   ["千岛"] = "qiandao",
    ["千劫"] = "qianjie",   ["乾坤"] = "qiankun",   ["千里"] = "qianli",    ["千水"] = "qianshui",
    ["浅田"] = "qiantian",  ["千万"] = "qianwan",   ["漆雕"] = "qidiao",    ["情飞"] = "qingfei",
    ["轻烟"] = "qingyan",   ["七杀"] = "qisha",     ["秋霞"] = "qiuxia",    ["七星"] = "qixing",
    ["壤驷"] = "rangsi",    ["日月"] = "riyue",     ["柔情"] = "rouqing",   ["如来"] = "rulai",
    ["汝鄢"] = "ruyan",     ["塞北"] = "saibei",    ["塞外"] = "saiwai",    ["三才"] = "sancai",
    ["三郎"] = "sanlang",   ["沙漠"] = "shamo",     ["山本"] = "shanben",   ["闪电"] = "shandian",
    ["山刚"] = "shangang",  ["上官"] = "shangguan", ["闪光"] = "shanguang", ["山口"] = "shankou",
    ["山乐"] = "shanle",    ["少爷"] = "shaoye",    ["杀手"] = "shashou",   ["神奇"] = "shenqi",
    ["深水"] = "shenshui",  ["申屠"] = "shentu",    ["审心"] = "shenxin",   ["十劫"] = "shijie",
    ["十绝"] = "shijue",    ["师空"] = "shikong",   ["失意"] = "shiyi",     ["施于"] = "shiyu",
    ["双福"] = "shuangfu",  ["霜雪"] = "shuangxue", ["水火"] = "shuihuo",   ["司空"] = "sikong",
    ["四郎"] = "silang",    ["司马"] = "sima",      ["司徒"] = "situ",      ["四喜"] = "sixi",
    ["松下"] = "songxia",   ["松园"] = "songyuan",  ["碎心"] = "suixin",    ["太极"] = "taiji",
    ["太郎"] = "tailang",   ["泰山"] = "taishan",   ["太叔"] = "taishu",    ["昙花"] = "tanhua",
    ["澹台"] = "tantai",    ["藤原"] = "tengyuan",  ["天霸"] = "tianba",    ["天王"] = "tianwang",
    ["铁血"] = "tiexue",    ["土地"] = "tudi",      ["屠夫"] = "tufu",      ["拓趾"] = "tuozhi",
    ["涂钦"] = "tuqin",     ["万变"] = "wanbian",   ["万劫"] = "wanjie",    ["微生"] = "weisheng",
    ["威武"] = "weiwu",     ["威镇"] = "weizhen",   ["闻人"] = "wenren",    ["无常"] = "wuchang",
    ["无敌"] = "wudi",      ["五毒"] = "wudu",      ["无法"] = "wufa",      ["无行"] = "wuhang",
    ["五行"] = "wuhang",    ["无痕"] = "wuhen",     ["无花"] = "wuhua",     ["五魁"] = "wukui",
    ["五郎"] = "wulang",    ["五雷"] = "wulei",     ["巫马"] = "wuma",      ["无天"] = "wutian",
    ["无邪"] = "wuxie",     ["无心"] = "wuxin",     ["无影"] = "wuying",    ["无云"] = "wuyun",
    ["夏侯"] = "xiahou",    ["鲜于"] = "xianyu",    ["仙子"] = "xianzi",    ["小岛"] = "xiaodao",
    ["孝和"] = "xiaohe",    ["小田"] = "xiaotian",  ["小邪"] = "xiaoxie",   ["逍遥"] = "xiaoyao",
    ["西方"] = "xifang",    ["西门"] = "ximen",     ["吸血"] = "xixue",     ["轩辕"] = "xuanyuan",
    ["雪霜"] = "xueshuang", ["血雨"] = "xueyu",     ["迅雷"] = "xunlei",    ["阎法"] = "yanfa",
    ["羊舌"] = "yangshe",   ["阎罗"] = "yanluo",    ["阎王"] = "yanwang",   ["叶子"] = "yezi",
    ["伊冲"] = "yichong",   ["一刀"] = "yidao",     ["一剑"] = "yijian",    ["一难"] = "yinan",
    ["迎风"] = "yingfeng",  ["英机"] = "yingji",    ["英世"] = "yingshi",   ["亿万"] = "yiwan",
    ["一叶"] = "yiye",      ["游魂"] = "youhun",    ["尉迟"] = "yuchi",     ["月光"] = "yueguang",
    ["玉女"] = "yunv",      ["宇文"] = "yuwen",     ["宰父"] = "zaifu",     ["摘星"] = "zhaixing",
    ["长孙"] = "zhangsun",  ["之神"] = "zhishen",   ["冶字"] = "zhizi",     ["之子"] = "zhizi",
    ["钟离"] = "zhongli",   ["仲孙"] = "zhongsun",  ["中原"] = "zhongyuan", ["颛孔"] = "zhuankong",
    ["诸葛"] = "zhuge",     ["追魂"] = "zhuihun",   ["追命"] = "zhuiming",  ["子规"] = "zigui",
    ["姿三"] = "zisan",     ["宗政"] = "zongzheng", ["佐户"] = "zuohu",     ["左丘"] = "zuoqiu",
    ["佐藤"] = "zuoteng",
};

-- 单字->拼音映射
Name.table = {
    ["爱"] = "ai",          ["安"] = "an",          ["傲"] = "ao",          ["霸"] = "ba",
    ["八"] = "ba",          ["柏"] = "bai",         ["白"] = "bai",         ["百"] = "bai",
    ["斑"] = "ban",         ["绊"] = "ban",         ["半"] = "ban",         ["般"] = "ban",
    ["班"] = "ban",         ["版"] = "ban",         ["伴"] = "ban",         ["棒"] = "bang",
    ["邦"] = "bang",        ["鲍"] = "bao",         ["包"] = "bao",         ["苞"] = "bao",
    ["报"] = "bao",         ["雹"] = "bao",         ["豹"] = "bao",         ["宝"] = "bao",
    ["暴"] = "bao",         ["堡"] = "bao",         ["贝"] = "bei",         ["北"] = "bei",
    ["奔"] = "ben",         ["崩"] = "beng",        ["毕"] = "bi",          ["碧"] = "bi",
    ["笔"] = "bi",          ["卞"] = "bian",        ["编"] = "bian",        ["辨"] = "bian",
    ["变"] = "bian",        ["鞭"] = "bian",        ["彪"] = "biao",        ["飙"] = "biao",
    ["宾"] = "bin",         ["彬"] = "bin",         ["冰"] = "bing",        ["兵"] = "bing",
    ["炳"] = "bing",        ["波"] = "bo",          ["玻"] = "bo",          ["泊"] = "bo",
    ["卜"] = "bu",          ["步"] = "bu",          ["菜"] = "cai",         ["才"] = "cai",
    ["材"] = "cai",         ["参"] = "can",         ["灿"] = "can",         ["璨"] = "can",
    ["仓"] = "cang",        ["苍"] = "cang",        ["沧"] = "cang",        ["曹"] = "cao",
    ["草"] = "cao",         ["操"] = "cao",         ["策"] = "ce",          ["册"] = "ce",
    ["岑"] = "cen",         ["层"] = "ceng",        ["察"] = "cha",         ["叉"] = "cha",
    ["差"] = "chai",        ["柴"] = "chai",        ["潺"] = "chan",        ["昌"] = "chang",
    ["常"] = "chang",       ["肠"] = "chang",       ["潮"] = "chao",        ["超"] = "chao",
    ["彻"] = "che",         ["扯"] = "che",         ["车"] = "che",         ["掣"] = "che",
    ["陈"] = "chen",        ["晨"] = "chen",        ["辰"] = "chen",        ["臣"] = "chen",
    ["成"] = "cheng",       ["程"] = "cheng",       ["橙"] = "cheng",       ["城"] = "cheng",
    ["呈"] = "cheng",       ["诚"] = "cheng",       ["丞"] = "cheng",       ["赤"] = "chi",
    ["驰"] = "chi",         ["尺"] = "chi",         ["痴"] = "chi",         ["憧"] = "chong",
    ["重"] = "chong",       ["崇"] = "chong",       ["冲"] = "chong",       ["绸"] = "chou",
    ["稠"] = "chou",        ["筹"] = "chou",        ["初"] = "chu",         ["楚"] = "chu",
    ["杵"] = "chu",         ["传"] = "chuan",       ["川"] = "chuan",       ["创"] = "chuang",
    ["垂"] = "chui",        ["锤"] = "chui",        ["春"] = "chun",        ["淳"] = "chun",
    ["纯"] = "chun",        ["绰"] = "chuo",        ["词"] = "ci",          ["聪"] = "cong",
    ["淙"] = "cong",        ["琮"] = "cong",        ["簇"] = "cu",          ["崔"] = "cui",
    ["粹"] = "cui",         ["翠"] = "cui",         ["催"] = "cui",         ["村"] = "cun",
    ["寸"] = "cun",         ["磋"] = "cuo",         ["挫"] = "cuo",         ["答"] = "da",
    ["大"] = "da",          ["达"] = "da",          ["靼"] = "da",          ["戴"] = "dai",
    ["怠"] = "dai",         ["丹"] = "dan",         ["旦"] = "dan",         ["耽"] = "dan",
    ["当"] = "dang",        ["党"] = "dang",        ["刀"] = "dao",         ["道"] = "dao",
    ["导"] = "dao",         ["蹈"] = "dao",         ["德"] = "de",          ["邓"] = "deng",
    ["狄"] = "di",          ["第"] = "di",          ["笛"] = "di",          ["缔"] = "di",
    ["嫡"] = "di",          ["蒂"] = "di",          ["帝"] = "di",          ["敌"] = "di",
    ["地"] = "di",          ["典"] = "dian",        ["电"] = "dian",        ["貂"] = "diao",
    ["钓"] = "diao",        ["雕"] = "diao",        ["靛"] = "diao",        ["迭"] = "die",
    ["蝶"] = "die",         ["谍"] = "die",         ["叠"] = "die",         ["丁"] = "ding",
    ["玎"] = "ding",        ["鼎"] = "ding",        ["董"] = "dong",        ["冬"] = "dong",
    ["恫"] = "dong",        ["动"] = "dong",        ["懂"] = "dong",        ["栋"] = "dong",
    ["冻"] = "dong",        ["东"] = "dong",        ["窦"] = "dou",         ["豆"] = "dou",
    ["嘟"] = "du",          ["独"] = "du",          ["督"] = "du",          ["笃"] = "du",
    ["毒"] = "du",          ["端"] = "duan",        ["锻"] = "duan",        ["断"] = "duan",
    ["兑"] = "dui",         ["顿"] = "dun",         ["盾"] = "dun",         ["敦"] = "dun",
    ["朵"] = "duo",         ["多"] = "duo",         ["舵"] = "duo",         ["踱"] = "duo",
    ["铎"] = "duo",         ["夺"] = "duo",         ["恶"] = "e",           ["耳"] = "er",
    ["法"] = "fa",          ["乏"] = "fa",          ["发"] = "fa",          ["范"] = "fan",
    ["樊"] = "fan",         ["凡"] = "fan",         ["梵"] = "fan",         ["反"] = "fan",
    ["返"] = "fan",         ["番"] = "fan",         ["翻"] = "fan",         ["方"] = "fang",
    ["芳"] = "fang",        ["妨"] = "fang",        ["访"] = "fang",        ["费"] = "fei",
    ["飞"] = "fei",         ["菲"] = "fei",         ["妃"] = "fei",         ["非"] = "fei",
    ["斐"] = "fei",         ["分"] = "fen",         ["纷"] = "fen",         ["焚"] = "fen",
    ["冯"] = "feng",        ["凤"] = "feng",        ["酆"] = "feng",        ["封"] = "feng",
    ["风"] = "feng",        ["峰"] = "feng",        ["丰"] = "feng",        ["奉"] = "feng",
    ["讽"] = "feng",        ["枫"] = "feng",        ["伏"] = "fu",          ["付"] = "fu",
    ["福"] = "fu",          ["缚"] = "fu",          ["服"] = "fu",          ["富"] = "fu",
    ["辅"] = "fu",          ["符"] = "fu",          ["夫"] = "fu",          ["斧"] = "fu",
    ["盖"] = "gai",         ["甘"] = "gan",         ["干"] = "gan",         ["钢"] = "gang",
    ["罡"] = "gang",        ["岗"] = "gang",        ["刚"] = "gang",        ["高"] = "gao",
    ["篙"] = "gao",         ["缟"] = "gao",         ["皋"] = "gao",         ["诰"] = "gao",
    ["杲"] = "gao",         ["葛"] = "ge",          ["格"] = "ge",          ["戈"] = "ge",
    ["革"] = "ge",          ["各"] = "ge",          ["阁"] = "ge",          ["艮"] = "gen",
    ["亘"] = "geng",        ["耕"] = "geng",        ["更"] = "geng",        ["宫"] = "gong",
    ["功"] = "gong",        ["工"] = "gong",        ["供"] = "gong",        ["恭"] = "gong",
    ["弓"] = "gong",        ["公"] = "gong",        ["钩"] = "gou",         ["顾"] = "gu",
    ["沽"] = "gu",          ["估"] = "gu",          ["故"] = "gu",          ["谷"] = "gu",
    ["鼓"] = "gu",          ["孤"] = "gu",          ["适"] = "gua",         ["卦"] = "gua",
    ["关"] = "guan",        ["管"] = "guan",        ["冠"] = "guan",        ["官"] = "guan",
    ["光"] = "guang",       ["桂"] = "gui",         ["瑰"] = "gui",         ["鬼"] = "gui",
    ["归"] = "gui",         ["规"] = "gui",         ["轨"] = "gui",         ["圭"] = "gui",
    ["皈"] = "gui",         ["诡"] = "gui",         ["衮"] = "gun",         ["绲"] = "gun",
    ["棍"] = "gun",         ["帼"] = "guo",         ["过"] = "guo",         ["国"] = "guo",
    ["哈"] = "ha",          ["海"] = "hai",         ["韩"] = "han",         ["寒"] = "han",
    ["涵"] = "han",         ["汉"] = "han",         ["汗"] = "han",         ["捍"] = "han",
    ["翰"] = "han",         ["行"] = "hang",        ["航"] = "hang",        ["杭"] = "hang",
    ["郝"] = "hao",         ["浩"] = "hao",         ["皓"] = "hao",         ["昊"] = "hao",
    ["豪"] = "hao",         ["何"] = "he",          ["贺"] = "he",          ["和"] = "he",
    ["禾"] = "he",          ["合"] = "he",          ["赫"] = "he",          ["河"] = "he",
    ["黑"] = "hei",         ["痕"] = "hen",         ["恒"] = "heng",        ["衡"] = "heng",
    ["红"] = "hong",        ["虹"] = "hong",        ["弘"] = "hong",        ["宏"] = "hong",
    ["候"] = "hou",         ["后"] = "hou",         ["侯"] = "hou",         ["胡"] = "hu",
    ["互"] = "hu",          ["蝴"] = "hu",          ["瑚"] = "hu",          ["冱"] = "hu",
    ["浒"] = "hu",          ["虎"] = "hu",          ["槲"] = "hu",          ["护"] = "hu",
    ["华"] = "hua",         ["花"] = "hua",         ["画"] = "hua",         ["桦"] = "hua",
    ["化"] = "hua",         ["淮"] = "huai",        ["槐"] = "huai",        ["欢"] = "huan",
    ["环"] = "huan",        ["幻"] = "huan",        ["黄"] = "huang",       ["璜"] = "huang",
    ["凰"] = "huang",       ["皇"] = "huang",       ["徨"] = "huang",       ["晃"] = "huang",
    ["隍"] = "huang",       ["慧"] = "hui",         ["惠"] = "hui",         ["绘"] = "hui",
    ["灰"] = "hui",         ["辉"] = "hui",         ["汇"] = "hui",         ["珲"] = "hun",
    ["魂"] = "hun",         ["霍"] = "huo",         ["火"] = "huo",         ["豁"] = "huo",
    ["壑"] = "huo",         ["计"] = "ji",          ["纪"] = "ji",          ["姬"] = "ji",
    ["悸"] = "ji",          ["基"] = "ji",          ["集"] = "ji",          ["吉"] = "ji",
    ["激"] = "ji",          ["及"] = "ji",          ["记"] = "ji",          ["极"] = "ji",
    ["忌"] = "ji",          ["绩"] = "ji",          ["戟"] = "ji",          ["贾"] = "jia",
    ["家"] = "jia",         ["迦"] = "jia",         ["佳"] = "jia",         ["坚"] = "jian",
    ["建"] = "jian",        ["监"] = "jian",        ["剑"] = "jian",        ["鉴"] = "jian",
    ["荐"] = "jian",        ["箭"] = "jian",        ["锏"] = "jian",        ["蒋"] = "jiang",
    ["姜"] = "jiang",       ["绛"] = "jian",        ["强"] = "jiang",       ["将"] = "jiang",
    ["疆"] = "jiang",       ["皎"] = "jiao",        ["交"] = "jiao",        ["脚"] = "jiao",
    ["洁"] = "jie",         ["杰"] = "jie",         ["介"] = "jie",         ["颉"] = "jie",
    ["捷"] = "jie",         ["界"] = "jie",         ["结"] = "jie",         ["截"] = "jie",
    ["劫"] = "jie",         ["金"] = "jin",         ["谨"] = "jin",         ["锦"] = "jin",
    ["矜"] = "jin",         ["襟"] = "jin",         ["巾"] = "jin",         ["瑾"] = "jian",
    ["劲"] = "jin",         ["晋"] = "jin",         ["经"] = "jing",        ["景"] = "jing",
    ["京"] = "jing",        ["菁"] = "jing",        ["晶"] = "jing",        ["菊"] = "jing",
    ["竞"] = "jing",        ["靖"] = "jing",        ["精"] = "jing",        ["静"] = "jing",
    ["炯"] = "jiong",       ["纠"] = "jiu",         ["玖"] = "jiu",         ["韭"] = "jiu",
    ["咎"] = "jiu",         ["赳"] = "jiu",         ["九"] = "jiu",         ["瞿"] = "ju",
    ["桔"] = "ju",          ["驹"] = "ju",          ["娟"] = "juan",        ["涓"] = "juan",
    ["绢"] = "juan",        ["诀"] = "jue",         ["珏"] = "jue",         ["绝"] = "jue",
    ["君"] = "jun",         ["均"] = "jun",         ["浚"] = "jun",         ["郡"] = "jun",
    ["钧"] = "jun",         ["军"] = "jun",         ["俊"] = "jun",         ["骏"] = "jun",
    ["咯"] = "ka",          ["卡"] = "ka",          ["凯"] = "kai",         ["楷"] = "kai",
    ["堪"] = "kan",         ["刊"] = "kan",         ["侃"] = "kan",         ["嵌"] = "kan",
    ["坎"] = "kan",         ["康"] = "kang",        ["亢"] = "kang",        ["柯"] = "ke",
    ["珂"] = "ke",          ["克"] = "ke",          ["科"] = "ke",          ["刻"] = "ke",
    ["客"] = "ke",          ["坷"] = "ke",          ["恳"] = "ken",         ["坑"] = "keng",
    ["铿"] = "keng",        ["孔"] = "kong",        ["空"] = "kong",        ["崆"] = "kong",
    ["酷"] = "ku",          ["库"] = "ku",          ["夸"] = "kua",         ["蒯"] = "kuai",
    ["桧"] = "kuai",        ["况"] = "kuang",       ["盔"] = "kui",         ["魁"] = "kui",
    ["昆"] = "kun",         ["坤"] = "kun",         ["阔"] = "kuo",         ["蜡"] = "la",
    ["莱"] = "lai",         ["籁"] = "lai",         ["徕"] = "lai",         ["来"] = "lai",
    ["蓝"] = "lan",         ["岚"] = "lan",         ["斓"] = "lan",         ["兰"] = "lan",
    ["栏"] = "lan",         ["览"] = "lan",         ["郎"] = "lang",        ["琅"] = "lang",
    ["浪"] = "lang",        ["烙"] = "lao",         ["老"] = "lao",         ["乐"] = "le",
    ["勒"] = "le",          ["雷"] = "lei",         ["耒"] = "lei",         ["蕾"] = "lei",
    ["垒"] = "lei",         ["磊"] = "lei",         ["冷"] = "leng",        ["棱"] = "leng",
    ["李"] = "li",          ["璃"] = "li",          ["黎"] = "li",          ["丽"] = "li",
    ["礼"] = "li",          ["莉"] = "li",          ["荔"] = "li",          ["梨"] = "li",
    ["隶"] = "li",          ["立"] = "li",          ["力"] = "li",          ["利"] = "li",
    ["砺"] = "li",          ["雳"] = "li",          ["里"] = "li",          ["廉"] = "lian",
    ["涟"] = "lian",        ["莲"] = "lian",        ["恋"] = "lian",        ["怜"] = "lian",
    ["炼"] = "lian",        ["敛"] = "lian",        ["梁"] = "liang",       ["凉"] = "liang",
    ["亮"] = "liang",       ["量"] = "liang",       ["良"] = "liang",       ["谅"] = "liang",
    ["僚"] = "liao",        ["撂"] = "liao",        ["尥"] = "liao",        ["烈"] = "lie",
    ["冽"] = "lie",         ["林"] = "lin",         ["邻"] = "lin",         ["淋"] = "lin",
    ["琳"] = "lin",         ["麟"] = "lin",         ["凛"] = "lin",         ["磷"] = "lin",
    ["凌"] = "ling",        ["零"] = "ling",        ["灵"] = "ling",        ["铃"] = "ling",
    ["玲"] = "ling",        ["岭"] = "ling",        ["令"] = "ling",        ["翎"] = "ling",
    ["柳"] = "liu",         ["刘"] = "liu",         ["琉"] = "liu",         ["流"] = "liu",
    ["六"] = "liu",         ["珑"] = "long",        ["龙"] = "long",        ["隆"] = "long",
    ["笼"] = "long",        ["鲁"] = "lu",          ["陆"] = "lu",          ["卢"] = "lu",
    ["露"] = "lu",          ["戮"] = "lu",          ["銮"] = "luan",        ["伦"] = "lun",
    ["仑"] = "lun",         ["论"] = "lun",         ["罗"] = "luo",         ["络"] = "luo",
    ["珞"] = "luo",         ["锣"] = "luo",         ["吕"] = "lv",          ["绿"] = "lv",
    ["律"] = "lv",          ["旅"] = "lv",          ["率"] = "lv",          ["马"] = "ma",
    ["麻"] = "ma",          ["迈"] = "mai",         ["脉"] = "mai",         ["漫"] = "man",
    ["芒"] = "mang",        ["氓"] = "mang",        ["莽"] = "mang",        ["茅"] = "mao",
    ["毛"] = "mao",         ["冒"] = "mao",         ["茂"] = "mao",         ["昴"] = "mao",
    ["梅"] = "mei",         ["眉"] = "mei",         ["美"] = "mei",         ["魅"] = "mei",
    ["媚"] = "mei",         ["门"] = "men",         ["孟"] = "meng",        ["萌"] = "meng",
    ["梦"] = "meng",        ["瞢"] = "meng",        ["蒙"] = "meng",        ["米"] = "mi",
    ["密"] = "mi",          ["汨"] = "mi",          ["蜜"] = "mi",          ["咪"] = "mi",
    ["秘"] = "mi",          ["弥"] = "mi",          ["觅"] = "mi",          ["绵"] = "mian",
    ["面"] = "mian",        ["苗"] = "miao",        ["缪"] = "miao",        ["妙"] = "miao",
    ["秒"] = "miao",        ["藐"] = "miao",        ["灭"] = "mie",         ["泯"] = "min",
    ["敏"] = "min",         ["玟"] = "min",         ["民"] = "min",         ["明"] = "ming",
    ["茗"] = "ming",        ["名"] = "ming",        ["铭"] = "ming",        ["冥"] = "ming",
    ["命"] = "ming",        ["谬"] = "miu",         ["莫"] = "mo",          ["墨"] = "mo",
    ["陌"] = "mo",          ["默"] = "mo",          ["漠"] = "mo",          ["魔"] = "mo",
    ["牟"] = "mou",         ["谋"] = "mou",         ["穆"] = "mu",          ["幕"] = "mu",
    ["慕"] = "mu",          ["木"] = "mu",          ["纳"] = "na",          ["娜"] = "na",
    ["柰"] = "nai",         ["耐"] = "nai",         ["乃"] = "nai",         ["楠"] = "nan",
    ["南"] = "nan",         ["难"] = "nan",         ["瑙"] = "nao",         ["淖"] = "nao",
    ["能"] = "neng",        ["倪"] = "ni",          ["拟"] = "ni",          ["妮"] = "ni",
    ["逆"] = "ni",          ["匿"] = "ni",          ["年"] = "nian",        ["粘"] = "nian",
    ["碾"] = "nian",        ["捻"] = "nian",        ["袅"] = "niao",        ["涅"] = "nie",
    ["镊"] = "nie",         ["宁"] = "ning",        ["柠"] = "ning",        ["凝"] = "ning",
    ["牛"] = "niu",         ["纽"] = "niu",         ["妞"] = "niu",         ["钮"] = "niu",
    ["农"] = "nong",        ["耨"] = "nou",         ["努"] = "nu",          ["孥"] = "nu",
    ["驽"] = "nu",          ["诺"] = "nuo",         ["女"] = "nv",          ["潘"] = "pan",
    ["判"] = "pan",         ["蟠"] = "pan",         ["庞"] = "pang",        ["炮"] = "pao",
    ["刨"] = "pao",         ["抛"] = "pao",         ["裴"] = "pei",         ["沛"] = "pei",
    ["佩"] = "pei",         ["彭"] = "peng",        ["朋"] = "peng",        ["鹏"] = "peng",
    ["皮"] = "pi",          ["劈"] = "pi",          ["丕"] = "pi",          ["霹"] = "pi",
    ["漂"] = "piao",        ["飘"] = "piao",        ["骠"] = "piao",        ["品"] = "pin",
    ["嫔"] = "pin",         ["频"] = "pin",         ["拼"] = "pin",         ["平"] = "ping",
    ["苹"] = "ping",        ["娉"] = "ping",        ["萍"] = "ping",        ["评"] = "ping",
    ["凭"] = "ping",        ["枰"] = "ping",        ["珀"] = "po",          ["颇"] = "po",
    ["朴"] = "po",          ["魄"] = "po",          ["剖"] = "pou",         ["谱"] = "pu",
    ["瀑"] = "pu",          ["菩"] = "pu",          ["戚"] = "qi",          ["祁"] = "qi",
    ["齐"] = "qi",          ["旗"] = "qi",          ["琪"] = "qi",          ["琦"] = "qi",
    ["绮"] = "qi",          ["企"] = "qi",          ["期"] = "qi",          ["启"] = "qi",
    ["奇"] = "qi",          ["麒"] = "qi",          ["气"] = "qi",          ["七"] = "qi",
    ["钱"] = "qian",        ["牵"] = "qian",        ["谦"] = "qian",        ["倩"] = "qian",
    ["堑"] = "qian",        ["乾"] = "qian",        ["千"] = "qian",        ["蔷"] = "qiang",
    ["锵"] = "qiang",       ["枪"] = "qiang",       ["谯"] = "qiao",        ["雀"] = "qiao",
    ["巧"] = "qiao",        ["乔"] = "qiao",        ["峭"] = "qiao",        ["秦"] = "qin",
    ["琴"] = "qin",         ["沁"] = "qin",         ["勤"] = "qin",         ["钦"] = "qin",
    ["青"] = "qing",        ["卿"] = "qing",        ["晴"] = "qing",        ["罄"] = "qing",
    ["庆"] = "qing",        ["轻"] = "qing",        ["情"] = "qing",        ["琼"] = "qiong",
    ["穹"] = "qiong",       ["仇"] = "qiu",         ["秋"] = "qiu",         ["逑"] = "qiu",
    ["屈"] = "qu",          ["泉"] = "quan",        ["诠"] = "quan",        ["荃"] = "quan",
    ["权"] = "quan",        ["拳"] = "quan",        ["缺"] = "que",         ["髯"] = "ran",
    ["然"] = "ran",         ["绕"] = "rao",         ["任"] = "ren",         ["纫"] = "ren",
    ["仁"] = "ren",         ["认"] = "ren",         ["忍"] = "ren",         ["刃"] = "ren",
    ["人"] = "ren",         ["日"] = "ri",          ["容"] = "rong",        ["绒"] = "rong",
    ["蓉"] = "rong",        ["荣"] = "rong",        ["榕"] = "rong",        ["柔"] = "rou",
    ["汝"] = "ru",          ["茹"] = "ru",          ["儒"] = "ru",          ["如"] = "ru",
    ["瑞"] = "rui",         ["睿"] = "rui",         ["芮"] = "rui",         ["蕊"] = "rui",
    ["偌"] = "ruo",         ["弱"] = "ruo",         ["萨"] = "sa",          ["塞"] = "sai",
    ["三"] = "san",         ["桑"] = "sang",        ["啬"] = "se",          ["瑟"] = "se",
    ["色"] = "se",          ["森"] = "sen",         ["杉"] = "sha",         ["纱"] = "sha",
    ["煞"] = "sha",         ["杀"] = "sha",         ["沙"] = "sha",         ["刹"] = "sha",
    ["单"] = "shan",        ["闪"] = "shan",        ["善"] = "shan",        ["珊"] = "shan",
    ["衫"] = "shan",        ["山"] = "shan",        ["商"] = "shang",       ["尚"] = "shang",
    ["裳"] = "shang",       ["上"] = "shang",       ["邵"] = "shao",        ["稍"] = "shao",
    ["绍"] = "shao",        ["芍"] = "shao",        ["少"] = "shao",        ["佘"] = "she",
    ["射"] = "she",         ["涉"] = "she",         ["赦"] = "she",         ["摄"] = "she",
    ["社"] = "she",         ["沈"] = "shen",        ["绅"] = "shen",        ["神"] = "shen",
    ["审"] = "shen",        ["笙"] = "sheng",       ["生"] = "sheng",       ["升"] = "sheng",
    ["胜"] = "sheng",       ["施"] = "shi",         ["史"] = "shi",         ["时"] = "shi",
    ["石"] = "shi",         ["示"] = "shi",         ["诗"] = "shi",         ["使"] = "shi",
    ["市"] = "shi",         ["世"] = "shi",         ["士"] = "shi",         ["识"] = "shi",
    ["式"] = "shi",         ["试"] = "shi",         ["势"] = "shi",         ["誓"] = "shi",
    ["失"] = "shi",         ["十"] = "shi",         ["受"] = "shou",        ["守"] = "shou",
    ["首"] = "shou",        ["手"] = "shou",        ["舒"] = "shu",         ["书"] = "shu",
    ["抒"] = "shu",         ["淑"] = "shu",         ["漱"] = "shu",         ["纾"] = "shu",
    ["术"] = "shu",         ["树"] = "shu",         ["束"] = "shu",         ["竖"] = "shu",
    ["庶"] = "shu",         ["枢"] = "shu",         ["帅"] = "shuai",       ["霜"] = "shuang",
    ["双"] = "shuang",      ["水"] = "shui",        ["顺"] = "shun",        ["舜"] = "shun",
    ["朔"] = "shuo",        ["丝"] = "si",          ["思"] = "si",          ["斯"] = "si",
    ["寺"] = "si",          ["肆"] = "si",          ["司"] = "si",          ["四"] = "si",
    ["宋"] = "song",        ["松"] = "song",        ["讼"] = "song",        ["耸"] = "song",
    ["苏"] = "su",          ["素"] = "su",          ["溯"] = "su",          ["酥"] = "su",
    ["肃"] = "su",          ["岁"] = "sui",         ["隧"] = "sui",         ["碎"] = "sui",
    ["孙"] = "sun",         ["笋"] = "sun",         ["缩"] = "suo",         ["梭"] = "suo",
    ["锁"] = "suo",         ["沓"] = "ta",          ["苔"] = "tai",         ["台"] = "tai",
    ["泰"] = "tai",         ["太"] = "tai",         ["谈"] = "tan",         ["谭"] = "tan",
    ["覃"] = "tan",         ["潭"] = "tan",         ["昙"] = "tan",         ["炭"] = "tan",
    ["檀"] = "tan",         ["唐"] = "tang",        ["汤"] = "tang",        ["瑭"] = "tang",
    ["糖"] = "tang",        ["堂"] = "tang",        ["陶"] = "tao",         ["桃"] = "tao",
    ["涛"] = "tao",         ["滕"] = "teng",        ["腾"] = "teng",        ["梯"] = "ti",
    ["惕"] = "ti",          ["悌"] = "ti",          ["田"] = "tian",        ["天"] = "tian",
    ["阗"] = "tian",        ["添"] = "tian",        ["恬"] = "tian",        ["甜"] = "tian",
    ["苕"] = "tiao",        ["迢"] = "tiao",        ["窕"] = "tiao",        ["眺"] = "tiao",
    ["帖"] = "tie",         ["铁"] = "tie",         ["廷"] = "ting",        ["亭"] = "ting",
    ["婷"] = "ting",        ["庭"] = "ting",        ["霆"] = "ting",        ["佟"] = "tong",
    ["通"] = "tong",        ["同"] = "tong",        ["桐"] = "tong",        ["彤"] = "tong",
    ["峒"] = "tong",        ["统"] = "tong",        ["铜"] = "tong",        ["童"] = "tong",
    ["透"] = "tou",         ["图"] = "tu",          ["涂"] = "tu",          ["屠"] = "tu",
    ["土"] = "tu",          ["湍"] = "tuan",        ["团"] = "tuan",        ["腿"] = "tui",
    ["褪"] = "tun",         ["拓"] = "tuo",         ["外"] = "wai",         ["万"] = "wan",
    ["婉"] = "wan",         ["琬"] = "wan",         ["宛"] = "wan",         ["王"] = "wang",
    ["汪"] = "wang",        ["旺"] = "wang",        ["卫"] = "wei",         ["魏"] = "wei",
    ["韦"] = "wei",         ["微"] = "wei",         ["蔚"] = "wei",         ["纬"] = "wei",
    ["玮"] = "wei",         ["薇"] = "wei",         ["为"] = "wei",         ["维"] = "wei",
    ["伟"] = "wei",         ["桅"] = "wei",         ["威"] = "wei",         ["文"] = "wen",
    ["纹"] = "wen",         ["雯"] = "wen",         ["卧"] = "wo",          ["吴"] = "wu",
    ["邬"] = "wu",          ["伍"] = "wu",          ["五"] = "wu",          ["无"] = "wu",
    ["雾"] = "wu",          ["武"] = "wu",          ["奚"] = "xi",          ["夕"] = "xi",
    ["悉"] = "xi",          ["析"] = "xi",          ["习"] = "xi",          ["曦"] = "xi",
    ["晰"] = "xi",          ["惜"] = "xi",          ["袭"] = "xi",          ["熙"] = "xi",
    ["希"] = "xi",          ["昔"] = "xi",          ["熹"] = "xi",          ["西"] = "xi",
    ["喜"] = "xi",          ["吸"] = "xi",          ["夏"] = "xia",         ["峡"] = "xia",
    ["霞"] = "xia",         ["侠"] = "xia",         ["纤"] = "xian",        ["贤"] = "xian",
    ["宪"] = "xian",        ["衔"] = "xian",        ["仙"] = "xian",        ["向"] = "xiang",
    ["项"] = "xiang",       ["襄"] = "xiang",       ["香"] = "xiang",       ["湘"] = "xiang",
    ["相"] = "xiang",       ["萧"] = "xiao",        ["肖"] = "xiao",        ["晓"] = "xiao",
    ["箫"] = "xiao",        ["筱"] = "xiao",        ["骁"] = "xiao",        ["孝"] = "xiao",
    ["逍"] = "xiao",        ["小"] = "xiao",        ["谢"] = "xie",         ["携"] = "xie",
    ["谐"] = "xie",         ["绁"] = "xie",         ["邪"] = "xie",         ["芯"] = "xin",
    ["欣"] = "xin",         ["心"] = "xin",         ["馨"] = "xin",         ["信"] = "xin",
    ["星"] = "xing",        ["杏"] = "xing",        ["兴"] = "xing",        ["熊"] = "xiong",
    ["雄"] = "xiong",       ["汹"] = "xiong",       ["秀"] = "xiu",         ["绣"] = "xiu",
    ["宿"] = "su",          ["许"] = "xu",          ["徐"] = "xu",          ["栩"] = "xu",
    ["叙"] = "xu",          ["绪"] = "xu",          ["诩"] = "xu",          ["胥"] = "xu",
    ["煦"] = "xu",          ["旭"] = "xu",          ["序"] = "xu",          ["轩"] = "xuan",
    ["宣"] = "xuan",        ["旋"] = "xuan",        ["绚"] = "xuan",        ["萱"] = "xuan",
    ["玄"] = "xuan",        ["薛"] = "xue",         ["学"] = "xue",         ["雪"] = "xue",
    ["血"] = "xue",         ["穴"] = "xue",         ["蕈"] = "xun",         ["寻"] = "xun",
    ["旬"] = "xun",         ["驯"] = "xun",         ["勋"] = "xun",         ["迅"] = "xun",
    ["严"] = "yan",         ["燕"] = "yan",         ["颜"] = "yan",         ["阎"] = "yan",
    ["言"] = "yan",         ["烟"] = "yan",         ["嫣"] = "yan",         ["艳"] = "yan",
    ["延"] = "yan",         ["炎"] = "yan",         ["彦"] = "yan",         ["岩"] = "yan",
    ["焰"] = "yan",         ["杨"] = "yang",        ["阳"] = "yang",        ["鸯"] = "yang",
    ["漾"] = "yang",        ["洋"] = "yang",        ["央"] = "yang",        ["姚"] = "yao",
    ["尧"] = "yao",         ["杳"] = "yao",         ["曜"] = "yao",         ["瑶"] = "yao",
    ["耀"] = "yao",         ["药"] = "yao",         ["爻"] = "yao",         ["遥"] = "yao",
    ["叶"] = "ye",          ["爷"] = "ye",          ["医"] = "yi",          ["亿"] = "yi",
    ["亦"] = "yi",          ["翼"] = "yi",          ["依"] = "yi",          ["衣"] = "yi",
    ["怡"] = "yi",          ["仪"] = "yi",          ["绎"] = "yi",          ["宜"] = "yi",
    ["义"] = "yi",          ["益"] = "yi",          ["易"] = "yi",          ["毅"] = "yi",
    ["逸"] = "yi",          ["译"] = "yi",          ["邑"] = "yi",          ["轶"] = "yi",
    ["意"] = "yi",          ["一"] = "yi",          ["殷"] = "yin",         ["尹"] = "yin",
    ["音"] = "yin",         ["茵"] = "yin",         ["阴"] = "yin",         ["印"] = "yin",
    ["盈"] = "ying",        ["英"] = "ying",        ["影"] = "ying",        ["瑛"] = "ying",
    ["璎"] = "ying",        ["莹"] = "ying",        ["颖"] = "ying",        ["鹰"] = "ying",
    ["迎"] = "ying",        ["雍"] = "yong",        ["庸"] = "yong",        ["永"] = "yong",
    ["咏"] = "yong",        ["勇"] = "yong",        ["墉"] = "yong",        ["尤"] = "you",
    ["游"] = "you",         ["有"] = "you",         ["攸"] = "you",         ["悠"] = "you",
    ["幽"] = "you",         ["优"] = "you",         ["佑"] = "you",         ["俞"] = "yu",
    ["余"] = "yu",          ["于"] = "yu",          ["禹"] = "yu",          ["虞"] = "yu",
    ["语"] = "yu",          ["玉"] = "yu",          ["羽"] = "yu",          ["愉"] = "yu",
    ["雨"] = "yu",          ["昱"] = "yu",          ["妤"] = "yu",          ["御"] = "yu",
    ["宇"] = "yu",          ["豫"] = "yu",          ["誉"] = "yu",          ["袁"] = "yuan",
    ["元"] = "yuan",        ["鸳"] = "yuan",        ["苑"] = "yuan",        ["媛"] = "yuan",
    ["渊"] = "yuan",        ["辕"] = "yuan",        ["院"] = "yuan",        ["愿"] = "yuan",
    ["原"] = "yuan",        ["岳"] = "yue",         ["月"] = "yue",         ["悦"] = "yue",
    ["云"] = "yun",         ["匀"] = "yun",         ["昀"] = "yun",         ["筠"] = "yun",
    ["芸"] = "yun",         ["运"] = "yun",         ["赞"] = "zan",         ["暂"] = "zan",
    ["臧"] = "zang",        ["藏"] = "zang",        ["泽"] = "ze",          ["增"] = "zeng",
    ["札"] = "zha",         ["摘"] = "zhai",        ["湛"] = "zhan",        ["战"] = "zhan",
    ["瞻"] = "zhan",        ["斩"] = "zhan",        ["崭"] = "zhan",        ["张"] = "zhang",
    ["章"] = "zhang",       ["丈"] = "zhang",       ["长"] = "zhang",       ["彰"] = "zhang",
    ["掌"] = "zhang",       ["赵"] = "zhao",        ["照"] = "zhao",        ["朝"] = "zhao",
    ["昭"] = "zhao",        ["兆"] = "zhao",        ["哲"] = "zhe",         ["慑"] = "zhe",
    ["蔗"] = "zhe",         ["赭"] = "zhe",         ["甄"] = "zhen",        ["榛"] = "zhen",
    ["珍"] = "zhen",        ["贞"] = "zhen",        ["帧"] = "zhen",        ["镇"] = "zhen",
    ["振"] = "zhen",        ["震"] = "zhen",        ["郑"] = "zheng",       ["筝"] = "zheng",
    ["正"] = "zheng",       ["政"] = "zheng",       ["征"] = "zheng",       ["支"] = "zhi",
    ["之"] = "zhi",         ["芷"] = "zhi",         ["织"] = "zhi",         ["芝"] = "zhi",
    ["志"] = "zhi",         ["至"] = "zhi",         ["置"] = "zhi",         ["执"] = "zhi",
    ["治"] = "zhi",         ["稚"] = "zhi",         ["帜"] = "zhi",         ["钟"] = "zhong",
    ["忠"] = "zhong",       ["众"] = "zhong",       ["仲"] = "zhong",       ["中"] = "zhong",
    ["终"] = "zhong",       ["周"] = "zhou",        ["宙"] = "zhou",        ["褚"] = "zhu",
    ["朱"] = "zhu",         ["祝"] = "zhu",         ["诸"] = "zhu",         ["柱"] = "zhu",
    ["筑"] = "zhu",         ["爪"] = "zhua",        ["专"] = "zhuan",       ["壮"] = "zhuang",
    ["隹"] = "zhui",        ["追"] = "zhui",        ["准"] = "zhun",        ["卓"] = "zhuo",
    ["灼"] = "zhuo",        ["拙"] = "zhuo",        ["子"] = "zi",          ["字"] = "zi",
    ["姿"] = "zi",          ["紫"] = "zi",          ["滋"] = "zi",          ["咨"] = "zi",
    ["宗"] = "zong",        ["总"] = "zong",        ["棕"] = "zong",        ["综"] = "zong",
    ["邹"] = "zou",         ["奏"] = "zou",         ["组"] = "zu",          ["族"] = "zu",
    ["足"] = "zu",          ["攥"] = "zuan",        ["尊"] = "zun",         ["佐"] = "zuo",
    ["凿"] = "zuo",
};

-- 多音字映射（用于生成备选拼音）
multi_pinyin = {
    ["宿"] = {"su", "xiu"},
    ["朴"] = {"pu", "po"},
    ["瑾"] = {"jin", "jian"},
    ["绛"] = {"jian", "jiang"},
    -- 可根据实际需要继续添加
};

-- 生成名字的所有可能拼音组合（用于 search 命令）
function get_pinyin_combinations(name)
    message("info", debug.getinfo(1).source, debug.getinfo(1).currentline, "函数［ get_pinyin_combinations ］")
    if not name or name == "" then return {""} end

    -- 将名字拆分为单个汉字（UTF-8）
    local chars = {}
    for char in string.gmatch(name, "([%z\1-\127\194-\244][\128-\191]*)") do
        table.insert(chars, char)
    end
    local len = #chars

    -- 分离姓和名（优先复姓）
    local surname = nil   -- 姓氏的汉字字符串（单字或双字）
    local given = {}      -- 名字部分的汉字列表

    if len == 2 then
        surname = chars[1]
        given = {chars[2]}
    elseif len == 3 then
        local double = chars[1] .. chars[2]
        if Name.DoubleName[double] then
            surname = double
            given = {chars[3]}
        else
            surname = chars[1]
            given = {chars[2], chars[3]}
        end
    elseif len == 4 then
        local double = chars[1] .. chars[2]
        if Name.DoubleName[double] then
            surname = double
            given = {chars[3], chars[4]}
        else
            surname = chars[1]
            given = {chars[2], chars[3], chars[4]}
        end
    else
        -- 其他长度（1个或超过4个），全部视为名，姓为空
        surname = nil
        given = chars
    end

    -- 获取姓氏的拼音列表（可能多音）
    local surname_pinyin_list = {}
    if surname then
        if #surname == 6 then  -- 复姓
            local sp = Name.DoubleName[surname]
            if sp then
                surname_pinyin_list = {sp}
            else
                -- 回退：分别拼接（极少发生）
                local p1 = Name.table[surname:sub(1,3)] or "???"
                local p2 = Name.table[surname:sub(4,6)] or "???"
                surname_pinyin_list = {p1 .. p2}
            end
        else  -- 单姓
            local sp = Name.table[surname] or "???"
            if multi_pinyin[surname] then
                surname_pinyin_list = multi_pinyin[surname]
            else
                surname_pinyin_list = {sp}
            end
        end
    end

    -- 获取名字部分所有可能拼音组合（内部无空格）
    local function get_given_combinations(given_chars)
        if #given_chars == 0 then return {""} end
        local segs = {}
        for _, ch in ipairs(given_chars) do
            local p_list = Name.table[ch] and {Name.table[ch]} or {"???"}
            if multi_pinyin[ch] then
                p_list = multi_pinyin[ch]
            end
            table.insert(segs, p_list)
        end
        -- 笛卡尔积，拼接无空格
        local combos = {""}
        for _, seg in ipairs(segs) do
            local new = {}
            for _, base in ipairs(combos) do
                for _, p in ipairs(seg) do
                    table.insert(new, base .. p)
                end
            end
            combos = new
        end
        return combos
    end

    local given_combos = get_given_combinations(given)

    -- 最终组合：姓氏和名字之间一个空格
    local result = {}
    if #surname_pinyin_list == 0 and #given_combos == 1 and given_combos[1] == "" then
        return {""}
    end
    for _, sp in ipairs(surname_pinyin_list) do
        for _, gp in ipairs(given_combos) do
            if sp == "" and gp == "" then
                table.insert(result, "")
            elseif sp == "" then
                table.insert(result, gp)
            elseif gp == "" then
                table.insert(result, sp)
            else
                table.insert(result, sp .. " " .. gp)
            end
        end
    end
    return result
end

show(string.format("%-.40s%-1s", "加载 "..string.match(debug.getinfo(1).source, "script/(.*lua)$").." ..............................", " 成功"), "chartreuse")
