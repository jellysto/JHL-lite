return {
{
    ['room_id'] = 1,
    ['desc'] = "这是泉州的中心地带，树荫浓郁，整齐划一。人山人海，摩肩接踵，来来往往的人群中时常可见不同肤色的胡人。泉州因其广植刺桐树，又名「刺桐城」，是「海上丝绸之路」的起点。数以万计的外国商贾、使节和宗教信徒远涉重洋来到此地，其中不少人就定居于此。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 87,
      ['north'] = 18,
      ['south'] = 28,
      ['west'] = 2
    },
    ['name'] = "中心广场",
    ['npcs'] = { "胡人", "huren", "捕头", "butou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 2,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。西边便是著名的开元寺及西门吊桥。北边有一家杂货铺，专卖女人家用的东西。",
    ['esc'] = 1,
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1,
      ['north'] = 27,
      ['west'] = 3
    },
    ['name'] = "刺桐西路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 3,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。北边是开元寺，南边是济世堂老店，西边则是西门吊桥。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2,
      ['north'] = 7,
      ['south'] = 4,
      ['west'] = 120
    },
    ['name'] = "刺桐西路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 4,
    ['links'] = {
      ['east'] = 6,
      ['enter'] = 5,
      ['north'] = 3
    },
    ['name'] = "济世堂老店",
    ['npcs'] = { "王通治", "wangtongzhi" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 5,
    ['desc'] = "这里是药铺的内堂，东首摆了一个书架，上面放了不少医书。此外还有几张桌椅(chair)。看来大概是药铺接待客人的地方。",
    ['esc'] = 4,
    ['exits'] = { { "out" }, { "out", "down" } },
    ['links'] = {
      ['out'] = 4,
      ['zhuan ball;down'] = 3027
    },
    ['name'] = "内堂",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 6,
    ['desc'] = "这里是济世堂配药炼药的地方，屋子正中放了一只炼药炉，一个小厮正不停的加药、鼓火、添水，炉中不停的冒出腾腾水雾，并散发着浓浓的药气。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 4
    },
    ['name'] = "药房",
    ['npcs'] = { "药铺小厮", "yaopuxiaosi" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 7,
    ['links'] = {
      ['north'] = 8,
      ['south'] = 3
    },
    ['name'] = "开元寺",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 8,
    ['desc'] = "走入山门即是天王殿。左右塑天王坐像各一尊，怒目挺腰，状极威猛。殿后则是一片宽敞的大石庭，通往后面的大雄宝殿。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 9,
      ['south'] = 7
    },
    ['name'] = "天王殿",
    ['npcs'] = { "僧人", "sengren" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 9,
    ['desc'] = "石庭尽头，便是大雄宝殿。相传建殿之日，有紫云飘绕盖地，故又称「紫云大殿」。殿上斗拱间雕着二十四尊美丽的「飞天」(fairies)， 雁行整齐，展翅欲飞。殿内安祥跌坐五尊大佛，中间是唐玄宗的「御赐佛像」释加牟尼佛，余者依次为南方宝生佛，西方阿弥陀佛，东方阿众佛，北方成就佛。后面是形态各异的十八罗汉。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 10,
      ['south'] = 8
    },
    ['name'] = "大雄宝殿",
    ['npcs'] = { "僧人", "sengren" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 10,
    ['links'] = {
      ['east'] = 26,
      ['north'] = 12,
      ['south'] = 9,
      ['west'] = 11
    },
    ['name'] = "月台广场",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 11,
    ['links'] = {
      ['east'] = 10
    },
    ['name'] = "西塔",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 12,
    ['links'] = {
      ['northup'] = 13,
      ['south'] = 10
    },
    ['name'] = "甘露戒坛",
    ['npcs'] = { "慧金尊者", "huijin" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 13,
    ['desc'] = "藏经阁是开元寺的最高处，建在一个小山坡上。阁分两层，阁下有一小门紧闭。登阁凭栏，看双塔凌空，点坛俯地，饶富诗意。阁上藏经近万卷。",
    ['exits'] = { { "northdown", "southdown" } },
    ['links'] = {
      ['northdown'] = 14,
      ['southdown'] = 12
    },
    ['name'] = "藏经阁",
    ['npcs'] = { "僧人", "sengren" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 14,
    ['links'] = {
      ['open door;northeast'] = 15,
      ['southup'] = 13
    },
    ['name'] = "后山门",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 15,
    ['links'] = {
      ['open door;southwest'] = 14,
      ['southeast'] = 16
    },
    ['name'] = "城隍庙",
    ['npcs'] = { "庙祝", "miaozhu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 16,
    ['links'] = {
      ['northwest'] = 15,
      ['southeast'] = 17
    },
    ['name'] = "城隍巷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 17,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。西北方连着一条巷子，可通往城隍庙。",
    ['exits'] = { { "north", "northwest", "south" } },
    ['links'] = {
      ['north'] = 22,
      ['northwest'] = 16,
      ['south'] = 18
    },
    ['name'] = "刺桐北路",
    ['npcs'] = { "流氓", "liumang" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 18,
    ['desc'] = "这是泉州的主要干道，笔直宽阔，车水马龙，热闹非凡。南面是热闹喧哗的中心广场，嘈杂的声音远远便能听到。东边有家鸿福楼。",
    ['esc'] = 1,
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 19,
      ['north'] = 17,
      ['south'] = 1
    },
    ['name'] = "刺桐北路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 19,
    ['esc'] = 21,
    ['links'] = {
      ['east'] = 21,
      ['kill xiao er;up'] = 20,
      ['west'] = 18
    },
    ['name'] = "鸿福楼",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 20,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 19,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 19
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 21,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 19
    },
    ['name'] = "马厩",
    ['npcs'] = { "马夫", "mafu", "红马", "hongma" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 22,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。东边是都督巷，可通往都督府。一队队的士兵穿来插去，把守森严。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 23,
      ['north'] = 1296,
      ['south'] = 17
    },
    ['name'] = "刺桐北路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 23,
    ['links'] = {
      ['east'] = 24,
      ['west'] = 22
    },
    ['name'] = "都督巷",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 24,
    ['esc'] = 23,
    ['links'] = {
      ['hit wu jiang;hit guan bing;south'] = 25,
      ['west'] = 23
    },
    ['name'] = "都督府",
    ['npcs'] = { "武将", "wjiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 25,
    ['links'] = {
      ['southwest'] = 88
    },
    ['name'] = "米仓巷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 26,
    ['links'] = {
      ['west'] = 10
    },
    ['name'] = "东塔",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 27,
    ['desc'] = "这里是一家专卖女人用的东西的小铺子。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2
    },
    ['name'] = "杂货铺",
    ['npcs'] = { "陈阿婆", "chenapo" },
    ['tags'] = { "nojob" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 28,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。刺桐南路的东边是打锡巷，西边有一大片民宅，四通八达，连着武馆和戏院。北边便是热闹的中心广场。",
    ['exits'] = { { "east", "north", "south", "southwest", "west" } },
    ['links'] = {
      ['east'] = 85,
      ['north'] = 1,
      ['south'] = 46,
      ['southwest'] = 31,
      ['west'] = 29
    },
    ['name'] = "刺桐南路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 29,
    ['desc'] = "这是泉州居民区。区内小巷纵横，四通八达。一式的石砌矮屋，红顶青墙，方正对称，极具闽南特色，可谓错致落有，小巧玲珑。西边是间戏院，南边也是一大片宅区。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 28,
      ['south'] = 31,
      ['west'] = 30
    },
    ['name'] = "宅区",
    ['npcs'] = { "男孩", "boy" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 30,
    ['links'] = {
      ['east'] = 29,
      ['southeast'] = 31
    },
    ['name'] = "戏院",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 31,
    ['desc'] = "这是泉州居民区。区内小巷纵横，四通八达。一式的石砌矮屋，红顶青墙，方正对称，极具闽南特色，可谓错致落有，小巧玲珑。北边和南边都是宅区。西边则是泉州最大的「扬威武馆」。西南可通至源和堂。",
    ['exits'] = { { "north", "south", "southwest", "west" } },
    ['links'] = {
      ['north'] = 29,
      ['south'] = 44,
      ['southwest'] = 43,
      ['west'] = 32
    },
    ['name'] = "宅区",
    ['npcs'] = { "小孩", "xiaohai", "老大娘", "oldwoman" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 32,
    ['links'] = {
      ['east'] = 31,
      ['west'] = 33
    },
    ['name'] = "武馆大门",
    ['npcs'] = { "武馆门丁", "mending" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 33,
    ['links'] = {
      ['east'] = 32,
      ['west'] = 34
    },
    ['name'] = "考教场",
    ['npcs'] = { "武馆学徒", "xuetu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 34,
    ['desc'] = "前厅是供前来投师的子弟们登记所用。摆设仍然不俗。东西两排各摆着两张红檀木的椅子和茶几，正中主人座位后更放有一面玉理石雕的屏风，刻着一龙一虎，威猛已极。墙上又挂有几幅风水丹青，似乎是在显式主人并非纯是一介武夫。拜师学艺的子弟们在此付过学费后便可进入后堂学习自己所感兴趣的功夫。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 33,
      ['west'] = 35
    },
    ['name'] = "前厅",
    ['npcs'] = { "马五德", "mawude" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 35,
    ['desc'] = "走廊两旁都有矮墙，将后院间隔起来。北边是「刀刃部」，可在那里学刀法。南院是「棒杖部」，可学棒法和杖法。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 34,
      ['north'] = 42,
      ['south'] = 41,
      ['west'] = 36
    },
    ['name'] = "走廊",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 36,
    ['desc'] = "走廊两旁都有矮墙，将后院间隔起来。北边是「暗器部」，可在那里学暗器手法。南院是「剑部」，可学剑法。西边则是一间休息室。西北边传来阵阵香气，必定是厨房所在。西北矮墙旁有口井。",
    ['esc'] = 38,
    ['exits'] = { { "east", "north", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 35,
      ['north'] = 40,
      ['northwest'] = 39,
      ['south'] = 38,
      ['west'] = 37
    },
    ['name'] = "走廊",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 37,
    ['links'] = {
      ['east'] = 36
    },
    ['name'] = "武馆休息室",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 38,
    ['links'] = {
      ['north'] = 36
    },
    ['name'] = "剑部",
    ['npcs'] = { "刘虹瑛", "liuhongying" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 39,
    ['desc'] = "厨房四周摆有几张桌子和椅子，几个老妈子和丫环正忙着烧饭煮菜。饭菜的香气随风飘送，老远便能闻到，另人垂涎欲滴。你要想吃东西尽管向老妈子要(serve)，想喝水便自个儿到外面的井去打(fill)。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 36
    },
    ['name'] = "厨房",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 40,
    ['links'] = {
      ['south'] = 36
    },
    ['name'] = "暗器部",
    ['npcs'] = { "萧飞", "xiaofei" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 41,
    ['links'] = {
      ['north'] = 35
    },
    ['name'] = "棒杖部",
    ['npcs'] = { "陈浒", "chenhu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 42,
    ['links'] = {
      ['south'] = 35
    },
    ['name'] = "刀刃部",
    ['npcs'] = { "龙铨", "longquan" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 43,
    ['links'] = {
      ['east'] = 44,
      ['northeast'] = 31
    },
    ['name'] = "源和堂",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 44,
    ['desc'] = "这是泉州居民区。区内小巷纵横，四通八达。一式的石砌矮屋，红顶青墙，方正对称，极具闽南特色，可谓错致落有，小巧玲珑。东边的刺桐南路传来繁闹的喧哗声。西边有家出名的蜜饯制作铺「源和堂」，南面有一所破败的宅子。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 46,
      ['north'] = 31,
      ['south'] = 45,
      ['west'] = 43
    },
    ['name'] = "宅区",
    ['npcs'] = { "女孩", "girl" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 45,
    ['links'] = {
      ['north'] = 44
    },
    ['name'] = "向阳老宅",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 46,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。由此东行便到承天寺，西边是民宅，西南则是一处阿拉伯宅区。泉州出名的源和堂便在西边。",
    ['exits'] = { { "east", "north", "southeast", "west" } },
    ['links'] = {
      ['east'] = 81,
      ['north'] = 28,
      ['southeast'] = 47,
      ['west'] = 44
    },
    ['name'] = "刺桐南路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 47,
    ['links'] = {
      ['northwest'] = 46,
      ['south'] = 48
    },
    ['name'] = "阿拉伯宅区",
    ['npcs'] = { "阿拉伯商人", "alaboshangren" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 48,
    ['links'] = {
      ['north'] = 47,
      ['south'] = 49
    },
    ['name'] = "清净寺",
    ['npcs'] = { "回回", "huihui" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 49,
    ['links'] = {
      ['east'] = 74,
      ['north'] = 48,
      ['south'] = 70,
      ['west'] = 50
    },
    ['name'] = "涂门集",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 50,
    ['desc'] = "这里是居民购买日常生活用品和商贩的场所，各种商品应有尽有，琳琅满目。同时这里也进行着与外国商人的买卖交易。香料、石等是本地商家最抢手的需求品，因为他们都知道一旦将其运到中原，将会获得极丰厚的利润。不难想象为何这里长年累月人来人往，川流不息，吵吵嚷嚷尽是讨价还价的声音。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 49,
      ['south'] = 60,
      ['west'] = 51
    },
    ['name'] = "集市",
    ['npcs'] = { "小贩", "xiaofan", "捕头", "butou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 51,
    ['links'] = {
      ['east'] = 50,
      ['south'] = 59,
      ['west'] = 52
    },
    ['name'] = "新门集",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 52,
    ['esc'] = 51,
    ['links'] = {
      ['east'] = 51,
      ['north'] = 58,
      ['south'] = 57
    },
    ['name'] = "新门吊桥",
    ['npcs'] = { "巡捕", "xunbu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 53,
    ['esc'] = 54,
    ['links'] = {
      ['south'] = 54
    },
    ['name'] = "乱石岗",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 54,
    ['links'] = {
      ['north'] = 53,
      ['south'] = 55
    },
    ['name'] = "石笋",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 55,
    ['desc'] = "在壑幽林美，山清气爽的山谷中，座落着一座寺院。门前的对联写着：　　　　　　　　神灵体正胜佛国，地寂境幽似西天这是一座石砌庙宇，建筑小巧玲珑。周围苍松翠柏，又增几分静穆。此乃是摩尼教的所在。摩尼教是波斯人摩尼创立的宗教，又称为「明教」。摩尼教徒主要食素，被世人传为「食菜事魔」，称之为「魔教」。",
    ['exits'] = { { "enter", "north" } },
    ['links'] = {
      ['enter'] = 56,
      ['north'] = 54
    },
    ['name'] = "山谷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 56,
    ['links'] = {
      ['out'] = 55
    },
    ['name'] = "草庵",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 57,
    ['links'] = {
      ['north'] = 52
    },
    ['name'] = "陶瓷铺",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 58,
    ['desc'] = "这是一家简陋的打铁铺，中心摆着一个火炉，炉火把四周照得一片通红，你一走进去就感到浑身火热。墙角堆满了已完工和未完工的菜刀、铁锤、铁棍、匕首、盔甲等物。一位铁匠满头大汗挥舞着铁锤，专心致志地在打铁。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 52
    },
    ['name'] = "打铁铺",
    ['npcs'] = { "渡皮", "cunzhang", "嵇康", "jikang", "练功师", "liangongshi" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 59,
    ['esc'] = 51,
    ['links'] = {
      ['north'] = 51
    },
    ['name'] = "淘然茶居",
    ['npcs'] = { "陶老人", "taolao" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 60,
    ['links'] = {
      ['north'] = 50,
      ['south'] = 61
    },
    ['name'] = "花桥亭",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 61,
    ['links'] = {
      ['north'] = 60,
      ['south'] = 63,
      ['southeast'] = 62
    },
    ['name'] = "顺济桥",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 62,
    ['links'] = {
      ['north'] = 69,
      ['northwest'] = 61,
      ['southwest'] = 63
    },
    ['name'] = "市舶司",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 63,
    ['desc'] = "这是用大块花岗石铺成的宽敞大道，平坦结实。路上马车都拉着沉重的货物南来北往。不少马队都有镖师保护，看来都是价值不菲的货物。东北边是海外交通使节府，北边接着顺济桥。",
    ['exits'] = { { "north", "northeast", "southeast" } },
    ['links'] = {
      ['north'] = 61,
      ['northeast'] = 62,
      ['southeast'] = 64
    },
    ['name'] = "港口路",
    ['npcs'] = { "趟子手", "tangzishou", "镖头", "biaotou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 64,
    ['desc'] = "这是用大块花岗石铺成的宽敞大道，平坦结实。路上马车都拉着沉重的货物南来北往。不少马队都有镖师保护，看来都是价值不菲的货物。南边是安海港，东边是船坞，东南边则是永宁港。",
    ['exits'] = { { "east", "northwest", "south", "southeast" } },
    ['links'] = {
      ['east'] = 68,
      ['northwest'] = 63,
      ['south'] = 67,
      ['southeast'] = 65
    },
    ['name'] = "港口路",
    ['npcs'] = { "镖头", "biaotou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 65,
    ['links'] = {
      ['northwest'] = 64,
      ['south'] = 66,
      ['yell chuan;enter'] = 3035
    },
    ['name'] = "永宁港",
    ['npcs'] = { "苦力", "kuli", "挑夫", "tiaofu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 66,
    ['links'] = {
      ['north'] = 65,
      ['southeast'] = 2344,
      ['west'] = 67
    },
    ['name'] = "姑嫂塔",
    ['npcs'] = { "日本浪人", "langren", "巡捕", "xunbu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 67,
    ['links'] = {
      ['east'] = 66,
      ['north'] = 64,
      ['yell chuan;enter'] = 3034
    },
    ['name'] = "安海港",
    ['npcs'] = { "日本浪人", "langren", "苦力", "kuli", "挑夫", "tiaofu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 68,
    ['links'] = {
      ['west'] = 64
    },
    ['name'] = "船坞",
    ['npcs'] = { "苦力", "kuli" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 69,
    ['desc'] = "这是泉州的一条干道，南去可达海外交通使节府，东面是万国烟雨楼。",
    ['esc'] = 70,
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 72,
      ['north'] = 70,
      ['south'] = 62
    },
    ['name'] = "街道",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 70,
    ['desc'] = "这是泉州南面东西向的一条干道，规模不大。南去可达海外交通使节府，东面是一所绸缎庄。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 71,
      ['north'] = 49,
      ['south'] = 69
    },
    ['name'] = "街道",
    ['npcs'] = { "流氓头", "liumangtou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 71,
    ['links'] = {
      ['west'] = 70
    },
    ['name'] = "鸿翔绸缎庄",
    ['npcs'] = { "鸿翔绸缎庄伙计", "huoji", "许老板", "xulaoban" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 72,
    ['desc'] = "「人道不思归，烟雨伴君眠」，傍湖而建，情趣盎然的万国烟雨楼名虽酒楼，实是远近闻名的一景。楼分两层，一进大门，即可见园林中亭台楼榭，假山流水，一池碧水，荷藕映红。环池漫步，客房绵延。",
    ['exits'] = { { "up", "west" } },
    ['links'] = {
      ['up'] = 73,
      ['west'] = 69
    },
    ['name'] = "万国烟雨楼",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 73,
    ['desc'] = "楼上酒桌满布，宾客不绝。推窗远眺，湖光荡漾，水雾空朦，美不胜收，也因此吸引了来自全国各地的客商，游客来此休憩及品尝妙手厨师的手艺。号称天下第一菜的「佛跳墙」便是烟雨楼的绝活。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 72
    },
    ['name'] = "万国烟雨楼",
    ['npcs'] = { "吴老板", "wulaoban" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 74,
    ['links'] = {
      ['east'] = 75,
      ['west'] = 49
    },
    ['name'] = "涂门水关",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 75,
    ['links'] = {
      ['east'] = 79,
      ['south'] = 76,
      ['west'] = 74
    },
    ['name'] = "灵山圣墓",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 76,
    ['desc'] = "这是用大块花岗石铺成的宽敞大道，平坦结实。路上马车都拉着沉重的货物南来北往。不少马队都有镖师保护，看来都是价值不菲的货物。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 75,
      ['south'] = 77
    },
    ['name'] = "港口路",
    ['npcs'] = { "镖头", "biaotou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 77,
    ['desc'] = "这是用大块花岗石铺成的宽敞大道，平坦结实。路上马车都拉着沉重的货物南来北往。不少马队都有镖师保护，看来都是价值不菲的货物。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 76,
      ['south'] = 78
    },
    ['name'] = "港口路",
    ['npcs'] = { "苦力", "kuli", "日本浪人", "langren", "巡捕", "xunbu", "趟子手", "tangzishou" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 78,
    ['links'] = {
      ['north'] = 77
    },
    ['name'] = "后渚港",
    ['npcs'] = { "挑夫", "tiaofu", "水师士兵", "shuishibing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 79,
    ['links'] = {
      ['east'] = 80,
      ['west'] = 75
    },
    ['name'] = "洛阳桥",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 80,
    ['desc'] = "这是一间十分破旧的土地庙，也不知荒废了多久，梁上地下布满了灰尘。土地神像後面的墙上有个洞口，老鼠爬进爬出，恶心极了。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 79
    },
    ['name'] = "土地庙",
    ['npcs'] = { "地痞", "dipi", "小流氓", "punk", "老鼠", "laoshu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 81,
    ['links'] = {
      ['northeast'] = 82,
      ['west'] = 46
    },
    ['name'] = "承天寺",
    ['npcs'] = { "僧人", "sengren" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 82,
    ['links'] = {
      ['north'] = 84,
      ['southwest'] = 81,
      ['west'] = 83
    },
    ['name'] = "桂坛巷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 83,
    ['desc'] = "这是城里的一所学堂，城中的子弟便在此上课。学堂里的柜子里摆满了书籍。教书先生便是响誉泉州的欧阳詹先生。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 82
    },
    ['name'] = "学堂",
    ['npcs'] = { "欧阳詹", "ouyangzhan" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 84,
    ['esc'] = 85,
    ['links'] = {
      ['hit wu jiang;hit guan bing;north'] = 86,
      ['south'] = 82,
      ['west'] = 85
    },
    ['name'] = "施琅将军府",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 85,
    ['links'] = {
      ['east'] = 84,
      ['west'] = 28
    },
    ['name'] = "打锡巷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 86,
    ['links'] = {
      ['south'] = 84
    },
    ['name'] = "将军府",
    ['npcs'] = { "施琅", "shilang" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 87,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。北边的粮仓里有士兵把守，以防贼盗洗劫。往东可至恩怨巷，再到擂台。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 89,
      ['north'] = 88,
      ['west'] = 1
    },
    ['name'] = "刺桐东路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 88,
    ['esc'] = 87,
    ['links'] = {
      ['hit wu jiang;hit guan bing;northeast'] = 25,
      ['south'] = 87
    },
    ['name'] = "粮仓",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 89,
    ['desc'] = "这是泉州的主要干道，笔直宽广，车水马龙，热闹非凡。恩怨巷坐落在北边，可通至擂台。擂台比武可是城里的一大盛事。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 90,
      ['west'] = 87
    },
    ['name'] = "刺桐东路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 90,
    ['esc'] = 89,
    ['links'] = {
      ['north'] = 91,
      ['south'] = 89
    },
    ['name'] = "恩怨巷",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 91,
    ['desc'] = "┏━┓                              ┏━┓┃拳┃ 这里是擂台(leitai)下面，只见 ┃脚┃┃  ┃ 人头沥动，大家都在密切注视著 ┃  ┃┃打┃ 擂台上的动静。擂台是由长白山 ┃踢┃┃  ┃ 运来的上等松木搭制而成，高约 ┃  ┃┃南┃ 一丈，方圆三十多丈，十分的宽 ┃北┃┃  ┃ 阔结实。                     ┃  ┃┃山┃                              ┃海┃┃  ┃                              ┃  ┃┃猛┃ 擂台两侧各有一根高大的圆木， ┃蛟┃┃  ┃ 竖著一些牌匾(info)，上边则挂 ┃  ┃┃虎┃ 著一幅对联儿。               ┃龙┃┗━┛                              ┗━┛",
    ['esc'] = 90,
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2936,
      ['south'] = 90
    },
    ['name'] = "擂台下",
    ['tags'] = { "safe" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 92,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里向东是广西。向西北走就是大理国的地界了。",
    ['exits'] = { { "east", "northwest" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['east'] = 93,
      ['northwest'] = 408
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 93,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里是广西了。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 94,
      ['west'] = 92
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 94,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里是广西了。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 95,
      ['west'] = 93
    },
    ['name'] = "林间道",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 95,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里是广西了。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "southeast", "southwest" } },
    ['links'] = {
      ['southeast'] = 96,
      ['southwest'] = 94
    },
    ['name'] = "林间道",
    ['npcs'] = { "竹叶青", "zhuyeqing" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 96,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里是广西了。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 97,
      ['northwest'] = 95
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 97,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。这里是广西了。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "east", "west" } },
    ['items'] = { "大石头", "shikuai" },
    ['links'] = {
      ['east'] = 98,
      ['west'] = 96
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 98,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。东面是岭南重镇佛山，西边通向广西。",
    ['exits'] = { { "east", "west" } },
    ['items'] = { "小树枝", "shuzhi" },
    ['links'] = {
      ['east'] = 99,
      ['west'] = 97
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 99,
    ['links'] = {
      ['east'] = 100,
      ['west'] = 98
    },
    ['name'] = "佛山西门",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 100,
    ['desc'] = "佛山镇街道平整。西面是镇西门，北面有一座北帝庙，建构宏伟，好大一座神祠。",
    ['exits'] = { { "west", "east", "north" }, { "west", "east", "north", "enter" } },
    ['links'] = {
      ['east'] = 102,
      ['north'] = 101,
      ['west'] = 99
    },
    ['name'] = "佛山镇街",
    ['npcs'] = { "家丁", "jiading" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 101,
    ['links'] = {
      ['south'] = 100
    },
    ['name'] = "北帝庙",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 102,
    ['desc'] = "佛山镇街道横亘东西。南边有一座破败的庙宇，里面是一家赌场，大门上写着“英雄会馆”四个大字。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 104,
      ['south'] = 103,
      ['west'] = 100
    },
    ['name'] = "佛山镇街",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 103,
    ['links'] = {
      ['north'] = 102
    },
    ['name'] = "英雄会馆",
    ['npcs'] = { "凤一鸣", "fengyiming" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 104,
    ['desc'] = "佛山自古与朱仙、景德、汉口并称天下四大镇，端是民丰物阜，市面繁华。一条大街横亘东西。路南一家三开间门面的大酒楼，招牌上写着“英雄楼”三个金漆大字，两边敞着窗户，酒肉香气阵阵喷出。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 108,
      ['north'] = 107,
      ['south'] = 105,
      ['west'] = 102
    },
    ['name'] = "佛山镇街",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 105,
    ['desc'] = "酒楼里桌椅洁净。座中客人衣饰豪奢，十九是富商大贾。佛山地处交通要地，来这吃饭的人还真不少。",
    ['exits'] = { { "north", "up" } },
    ['links'] = {
      ['north'] = 104,
      ['up'] = 106
    },
    ['name'] = "英雄楼",
    ['npcs'] = { "凤七", "fengqi" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 106,
    ['desc'] = "酒楼里桌椅洁净。座中客人衣饰豪奢，十九是富商大贾。这里可以俯瞰佛山镇全景。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 105
    },
    ['name'] = "英雄楼",
    ['npcs'] = { "瘦商人", "shoushangren", "胖商人", "pangshangren" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 107,
    ['links'] = {
      ['northup'] = 648,
      ['south'] = 104
    },
    ['name'] = "佛山北门",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 108,
    ['desc'] = "凤家在佛山是首屈一指的大户，凤家的家丁常牵着狼狗鱼肉乡里。一般的百姓只好忍辱偷生。路北有家烧饼油条铺，里面传出阵阵香气。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 110,
      ['north'] = 109,
      ['west'] = 104
    },
    ['name'] = "佛山镇街",
    ['npcs'] = { "锺小二", "zhongxiaoer", "大狼狗", "wolfdog", "锺四嫂", "zhongsisao" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 109,
    ['links'] = {
      ['south'] = 108
    },
    ['name'] = "烧饼油条铺",
    ['npcs'] = { "王老汉", "wanglaohan" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 110,
    ['desc'] = "佛山镇街东西相连。东边是镇东门，南面一堵高墙，墙后便是凤天南开的“英雄典当”。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 112,
      ['south'] = 111,
      ['west'] = 108
    },
    ['name'] = "佛山镇街",
    ['npcs'] = { "家丁", "jiading", "大狼狗", "wolfdog" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 111,
    ['links'] = {
      ['north'] = 110
    },
    ['name'] = "英雄典当",
    ['npcs'] = { "老朝奉", "laochaofeng" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 112,
    ['links'] = {
      ['east'] = 113,
      ['west'] = 110
    },
    ['name'] = "佛山东门",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 113,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。西面是岭南重镇佛山，东边通向福建泉州。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 114,
      ['west'] = 112
    },
    ['name'] = "林间道",
    ['npcs'] = { "张朝唐", "zhangchaotang", "张康", "zhangkang" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 114,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "east", "west" }, { "east", "west", "gate" } },
    ['links'] = {
      ['east'] = 115,
      ['west'] = 113
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 115,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "northeast", "southeast", "west" } },
    ['links'] = {
      ['northeast'] = 117,
      ['southeast'] = 116,
      ['west'] = 114
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 116,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "northwest" } },
    ['items'] = { "醍醐香", "tihuxiang" },
    ['links'] = {
      ['northwest'] = 115
    },
    ['name'] = "林间道",
    ['npcs'] = { "竹叶青", "zhuyeqing" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 117,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。岭南山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "northeast", "southwest" } },
    ['items'] = { "鹅卵石", "大石头", "shikuai" },
    ['links'] = {
      ['northeast'] = 118,
      ['southwest'] = 115
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 118,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。闽西山林茂密，多产毒虫，各位行路要十分小心。",
    ['exits'] = { { "northeast", "southwest" } },
    ['items'] = { "小树枝", "shuzhi" },
    ['links'] = {
      ['northeast'] = 119,
      ['southwest'] = 117
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 119,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。东面就是泉州城的西门吊桥，向西南可达岭南广东。",
    ['exits'] = { { "east", "southwest" } },
    ['items'] = { "草料", "cao" },
    ['links'] = {
      ['east'] = 120,
      ['southwest'] = 118
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 120,
    ['links'] = {
      ['east'] = 3,
      ['west'] = 119
    },
    ['name'] = "西门吊桥",
    ['npcs'] = { "巡捕", "xunbu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 121,
    ['links'] = {
      ['northeast'] = 127,
      ['southwest'] = 122
    },
    ['name'] = "竹林小路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 122,
    ['links'] = {
      ['north'] = 126,
      ['northeast'] = 121,
      ['south'] = 125,
      ['west'] = 123
    },
    ['name'] = "武定镇",
    ['npcs'] = { "台夷姑娘", "guniang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 123,
    ['links'] = {
      ['east'] = 122,
      ['up'] = 124
    },
    ['name'] = "竹楼下",
    ['npcs'] = { "水牛", "shuiniu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 124,
    ['links'] = {
      ['down'] = 123
    },
    ['name'] = "竹楼",
    ['npcs'] = { "小孩", "taiyikid" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 125,
    ['desc'] = "一大片茂密的青竹林向西面山里蔓延出去。此间竹子青嫩，竹笋遍地，附近卢鹿族的台夷妇女常前来采摘竹笋为食，另外也砍伐些青竹用来制做竹筒和编织的竹篾筐篓。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 122
    },
    ['name'] = "青竹林",
    ['npcs'] = { "采笋人", "caisunren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 126,
    ['desc'] = "一小片在山坡下的竹林里开垦出来的农田，临有溪流，种植着水稻。台夷生活很大程度上依靠农业，从事农业的却基本上是妇女。男子大都专司狩猎和捕鱼。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 122
    },
    ['name'] = "农田",
    ['npcs'] = { "台夷农妇", "nongfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 127,
    ['links'] = {
      ['east'] = 324,
      ['north'] = 141,
      ['south'] = 128,
      ['southwest'] = 121
    },
    ['name'] = "喜州城",
    ['npcs'] = { "盛皮罗客商", "keshang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 128,
    ['links'] = {
      ['eastup'] = 135,
      ['north'] = 127,
      ['southeast'] = 129
    },
    ['name'] = "妃丽湖畔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 129,
    ['links'] = {
      ['northwest'] = 128,
      ['south'] = 131,
      ['southeast'] = 130
    },
    ['name'] = "妃丽湖东",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 130,
    ['links'] = {
      ['northwest'] = 129
    },
    ['name'] = "龙口城",
    ['npcs'] = { "士兵", "shibing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 131,
    ['links'] = {
      ['north'] = 129,
      ['northwest'] = 133,
      ['west'] = 132
    },
    ['name'] = "河西镇",
    ['npcs'] = { "台夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 132,
    ['links'] = {
      ['east'] = 131
    },
    ['name'] = "渔家",
    ['npcs'] = { "台夷妇女", "funu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 133,
    ['links'] = {
      ['southeast'] = 131,
      ['southwest'] = 134
    },
    ['name'] = "妃丽湖南岸",
    ['npcs'] = { "渔夫", "yufu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 134,
    ['desc'] = "这是一大片茂密的竹林，向南上山则是更茂密的阔叶林，鸟兽众多。有经验的台夷猎人擅在竹林中下套、陷肼，捕捉兔、鹿等小兽，或结伙持利刃上深山捕捉大些的猛兽。",
    ['exits'] = { { "northeast" } },
    ['links'] = {
      ['northeast'] = 133
    },
    ['name'] = "竹林深处",
    ['npcs'] = { "台夷猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 135,
    ['links'] = {
      ['east'] = 140,
      ['north'] = 137,
      ['south'] = 136,
      ['westdown'] = 128
    },
    ['name'] = "鲁望镇",
    ['npcs'] = { "台夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 136,
    ['links'] = {
      ['north'] = 135
    },
    ['name'] = "水田",
    ['npcs'] = { "台夷农妇", "nongfu", "水牛", "shuiniu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 137,
    ['links'] = {
      ['south'] = 135,
      ['up'] = 138
    },
    ['name'] = "大竹楼",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 138,
    ['links'] = {
      ['down'] = 137,
      ['up'] = 139
    },
    ['name'] = "议事堂",
    ['npcs'] = { "族长", "zuzhang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 139,
    ['links'] = {
      ['down'] = 138
    },
    ['name'] = "祭祀屋",
    ['npcs'] = { "祭司", "jisi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 140,
    ['links'] = {
      ['west'] = 135
    },
    ['name'] = "榕树雨林",
    ['npcs'] = { "台夷猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 141,
    ['links'] = {
      ['north'] = 142,
      ['south'] = 127
    },
    ['name'] = "天威径",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 142,
    ['desc'] = "一条贯通南北的大路，是由大理城往南边疆土的主要官道。沿路向南丛林愈发茂密，大片雨林覆盖山岭，此间地势较平坦，大路笔直地连接着北边的大理城和南边的喜州等城镇。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 143,
      ['south'] = 141
    },
    ['name'] = "大路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 143,
    ['links'] = {
      ['north'] = 218,
      ['south'] = 142,
      ['southeast'] = 408,
      ['west'] = 144
    },
    ['name'] = "双鹤桥",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 144,
    ['links'] = {
      ['east'] = 143,
      ['west'] = 145
    },
    ['name'] = "绿玉溪沿岸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 145,
    ['links'] = {
      ['east'] = 144,
      ['north'] = 313,
      ['westup'] = 146
    },
    ['name'] = "古道",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 146,
    ['desc'] = "一条山路，两边是茂密的树林，西面是延绵不绝的大山，南面是一望无际的西双版纳大森林，传说有邪教教众在其中活动。道路两旁间或可见一些夷族的村镇。山路转向东蜿蜒着。",
    ['exits'] = { { "eastdown", "northwest" } },
    ['links'] = {
      ['eastdown'] = 145,
      ['northwest'] = 147
    },
    ['name'] = "山路",
    ['npcs'] = { "神农帮弟子", "shennongdizi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 147,
    ['desc'] = "一条山路，两边是茂密的树林，西面是延绵不绝的大山，道路两旁间或可见一些夷族的村镇。山路向南蜿蜒著，西南方则似乎通往无量山峰的后山。",
    ['exits'] = { { "southwest", "northwest", "northeast", "southeast" } },
    ['links'] = {
      ['northeast'] = 175,
      ['northwest'] = 148,
      ['southeast'] = 146,
      ['southwest'] = 2348
    },
    ['name'] = "山路",
    ['npcs'] = { "无量剑弟子", "wuliangdizi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 148,
    ['links'] = {
      ['southeast'] = 147,
      ['southwest'] = 156,
      ['westup'] = 149
    },
    ['name'] = "碧罗山下",
    ['npcs'] = { "农夫", "nongfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 149,
    ['links'] = {
      ['eastdown'] = 148,
      ['north'] = 150
    },
    ['name'] = "梯田",
    ['npcs'] = { "农夫", "nongfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 150,
    ['links'] = {
      ['eastup'] = 174,
      ['northdown'] = 162,
      ['south'] = 149,
      ['westdown'] = 151
    },
    ['name'] = "东泸水河谷",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 151,
    ['links'] = {
      ['eastup'] = 150,
      ['north'] = 158,
      ['south'] = 152
    },
    ['name'] = "巴的甸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 152,
    ['links'] = {
      ['north'] = 151,
      ['south'] = 153
    },
    ['name'] = "泸水沿岸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 153,
    ['links'] = {
      ['north'] = 152,
      ['southeast'] = 156,
      ['westup'] = 154
    },
    ['name'] = "阿头部",
    ['npcs'] = { "猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 154,
    ['links'] = {
      ['eastdown'] = 153,
      ['west'] = 155
    },
    ['name'] = "高黎山东坡",
    ['npcs'] = { "山羊", "shanyang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 155,
    ['links'] = {
      ['east'] = 154
    },
    ['name'] = "高黎山密林",
    ['npcs'] = { "老虎", "laohu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 156,
    ['links'] = {
      ['northeast'] = 148,
      ['northwest'] = 153,
      ['south'] = 157
    },
    ['name'] = "易溪部",
    ['npcs'] = { "少女", "shaonu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 157,
    ['desc'] = "这是一座用木柴及兽皮搭成的乌夷民居。此地的村民主要从事耕作，由于实行换季轮耕，不得不经常迁徙，因而房舍都颇简陋，说是房舍，倒不如说更象帐篷，拆、建都甚方便。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 156
    },
    ['name'] = "民居",
    ['npcs'] = { "小孩", "wuyikid" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 158,
    ['links'] = {
      ['east'] = 162,
      ['north'] = 161,
      ['south'] = 151,
      ['west'] = 159
    },
    ['name'] = "镇雄",
    ['npcs'] = { "乌夷商贩", "shangfan", "牧羊女", "muyangnu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 159,
    ['desc'] = "这是一所乌夷族的房屋。此间正处市镇，四周无山势可依，门口正对巷陌。青石大房，装修颇为不俗，大门是精心雕制的，刻有日、月、虎豹等精美的图案，看来这里是乌撒部的祭祀大屋。",
    ['exits'] = { { "east", "enter" } },
    ['links'] = {
      ['east'] = 158,
      ['enter'] = 160
    },
    ['name'] = "乌夷民居",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 160,
    ['links'] = {
      ['out'] = 159
    },
    ['name'] = "祭祀大屋",
    ['npcs'] = { "乌夷老祭司", "laojisi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 161,
    ['links'] = {
      ['northup'] = 163,
      ['south'] = 158,
      ['southeast'] = 162
    },
    ['name'] = "葛鲁城",
    ['npcs'] = { "牧羊人", "muyangren", "山羊", "shanyang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 162,
    ['links'] = {
      ['northwest'] = 161,
      ['southup'] = 150,
      ['west'] = 158
    },
    ['name'] = "蜜纳甸",
    ['npcs'] = { "少女", "shaonu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 163,
    ['links'] = {
      ['north'] = 164,
      ['southdown'] = 161
    },
    ['name'] = "山林",
    ['npcs'] = { "猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 164,
    ['links'] = {
      ['east'] = 165,
      ['south'] = 163
    },
    ['name'] = "河边",
    ['npcs'] = { "乌夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 165,
    ['links'] = {
      ['east'] = 166,
      ['west'] = 164
    },
    ['name'] = "河上",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 166,
    ['links'] = {
      ['northeast'] = 167,
      ['west'] = 165
    },
    ['name'] = "苍山山路",
    ['npcs'] = { "猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 167,
    ['links'] = {
      ['northdown'] = 304,
      ['southeast'] = 168,
      ['southwest'] = 166
    },
    ['name'] = "苍山中部",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 168,
    ['links'] = {
      ['northeast'] = 294,
      ['northwest'] = 167,
      ['south'] = 169
    },
    ['name'] = "下关城",
    ['npcs'] = { "乌夷商贩", "shangfan", "台夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 169,
    ['links'] = {
      ['north'] = 168,
      ['southeast'] = 170
    },
    ['name'] = "洱水桥",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 170,
    ['links'] = {
      ['north'] = 293,
      ['northwest'] = 169,
      ['south'] = 171
    },
    ['name'] = "大理城北",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 171,
    ['desc'] = "阳苜咩城，或简称苜咩城，是大理国的都城。自南诏于初创，历经陈氏“长大和国”、赵氏“大天兴国”、杨氏“大义宁国”诸代而至当今的段氏的“大理国”，均以此城为都。此处乃是北城门，以梅溪为护河，城墙建在溪南，由石块和土垒成，高二丈五，厚达二丈，门上有重楼，驻有了哨。青石官道从城里直向北延伸，另有一条黄土大路向西通去。",
    ['exits'] = { { "north", "northeast", "south", "westup" } },
    ['links'] = {
      ['north'] = 170,
      ['northeast'] = 233,
      ['south'] = 176,
      ['westup'] = 172
    },
    ['name'] = "北门",
    ['npcs'] = { "武将", "wujiang", "士兵", "shibing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 172,
    ['desc'] = "一条的山路蜿蜒穿行在茂密的森林中，向东不远可达大理国的中心--大理城，西去则进入深山。由于接近大理中心，这条路修整的相当平整，尽管山势崎岖，行路并不困难。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 171,
      ['westup'] = 173
    },
    ['name'] = "山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 173,
    ['desc'] = "一条山路，四面皆是茂密的树林和延绵不绝的大山，道路两旁间或可见一些夷族的村镇，西面一片高山高耸入云，山颠白雪皑皑终年不化。正路向西上山，一条岔路向南蜿蜒着。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 172,
      ['westup'] = 174
    },
    ['name'] = "山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 174,
    ['links'] = {
      ['eastdown'] = 173,
      ['southdown'] = 175,
      ['westdown'] = 150
    },
    ['name'] = "碧罗雪山",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 175,
    ['desc'] = "一条山路，两边是茂密的树林，西面是延绵不绝的大山，道路两旁间或可见一些夷族的村镇。山路向南蜿蜒着。",
    ['exits'] = { { "northup", "southwest" } },
    ['links'] = {
      ['northup'] = 174,
      ['southwest'] = 147
    },
    ['name'] = "山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 176,
    ['desc'] = "太和街连贯阳苜咩城南北门，延伸三里，是城内主要街道。街面是由碗口大的彩色石块铺成，青兰紫绿，煞是好看。城内居民族裔繁杂，习俗各异，饮食穿着无不异于中原。太学生们的朗朗之声透室可闻。西面是平南王府，东面是定安府。北面出城门有官道通中原。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 285,
      ['north'] = 171,
      ['south'] = 205,
      ['west'] = 177
    },
    ['name'] = "太和街口",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 177,
    ['links'] = {
      ['east'] = 176,
      ['enter'] = 178
    },
    ['name'] = "王府大门：",
    ['npcs'] = { "褚万里", "chuwanli", "黄衣卫士", "weishi", "锦衣卫士" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 178,
    ['desc'] = "这是王府的前院，一道影壁将院子分成两半。北面是王府正区，南面通向通向侯府，是大理国侯爷们的府第。",
    ['exits'] = { { "north", "out", "southwest" } },
    ['links'] = {
      ['north'] = 183,
      ['out'] = 177,
      ['southwest'] = 179
    },
    ['name'] = "前院",
    ['npcs'] = { "崔百泉", "cuibaiquan", "小厮子", "xiaosi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 179,
    ['links'] = {
      ['north'] = 182,
      ['northeast'] = 178,
      ['south'] = 181,
      ['west'] = 180
    },
    ['name'] = "府衙前厅",
    ['npcs'] = { "副将", "fujiang", "黄衣卫士", "weishi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 180,
    ['links'] = {
      ['east'] = 179
    },
    ['name'] = "司空堂",
    ['npcs'] = { "巴天石", "batianshi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 181,
    ['links'] = {
      ['north'] = 179
    },
    ['name'] = "司徒堂",
    ['npcs'] = { "华赫艮", "huahegen" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 182,
    ['links'] = {
      ['south'] = 179
    },
    ['name'] = "司马堂",
    ['npcs'] = { "范骅", "fanye" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 183,
    ['links'] = {
      ['east'] = 195,
      ['north'] = 186,
      ['south'] = 178,
      ['west'] = 184
    },
    ['name'] = "石板路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 184,
    ['links'] = {
      ['east'] = 183,
      ['north'] = 185
    },
    ['name'] = "观妙亭",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 185,
    ['links'] = {
      ['south'] = 184
    },
    ['name'] = "承光壁",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 186,
    ['desc'] = "这是一座三重檐的圆形大殿，兰色琉璃瓦顶，全砖木结构，没有大梁长檩，全靠二十八根木柱和三十六根枋桷支撑。大殿中央四根“龙井柱”代表一年四季，中层十二根柱子象征十二个月，外圈十二根柱象征十二个时辰，内外檐柱十二根代表二十四个节气。设计精巧，寓意奇特。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 187,
      ['south'] = 183
    },
    ['name'] = "大殿",
    ['npcs'] = { "护院武士领队", "eishilingdui", "护院武士", "weishi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 187,
    ['desc'] = "只见两边翠竹夹路，土地下苍苔布满，中间羊肠一条石子砌的甬路。",
    ['exits'] = { { "east", "southeast" } },
    ['links'] = {
      ['east'] = 188,
      ['southeast'] = 186
    },
    ['name'] = "甬路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 188,
    ['desc'] = "只见两边翠竹夹路，土地下苍苔布满，中间羊肠一条石子砌的甬路。",
    ['exits'] = { { "north", "northwest", "west" } },
    ['links'] = {
      ['north'] = 190,
      ['northwest'] = 189,
      ['west'] = 187
    },
    ['name'] = "甬路",
    ['npcs'] = { "小丫鬟", "yahuan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 189,
    ['links'] = {
      ['southeast'] = 188
    },
    ['name'] = "大山石",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 190,
    ['links'] = {
      ['east'] = 194,
      ['north'] = 193,
      ['northeast'] = 192,
      ['south'] = 188,
      ['southeast'] = 191
    },
    ['name'] = "厅房",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 191,
    ['desc'] = "进入内堂，抬头迎面先看见一个赤金九龙青地大匾，上面写著斗大三个字，是：「荣禧堂」；又有「万机宸翰」之宝。大紫檀雕螭案(desk)上设著三尺来高青绿古鼎，悬著待漏随朝墨龙大画，一边是金锥彝，一边是玻璃盒，底下两溜十六张紫檀交椅，又有一副对联，乃乌木联牌，镶著凿银的字迹，道：　　　　　　　　　座上珠玑昭日月，堂前黼黻焕烟霞。",
    ['exits'] = { { "northwest" } },
    ['links'] = {
      ['northwest'] = 190
    },
    ['name'] = "书房",
    ['npcs'] = { "段正淳", "duanzhengchun" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 192,
    ['desc'] = "房中当地放著一张花梨大理石大案，案上堆著各种名人法帖，并十数方宝砚，各色笔筒，笔海内插的笔如树林一般；那一边设著斗大的一个汝窑花囊，插著满满的水晶球的白菊花。西壁当中挂著一米襄阳「烟雨图」。左右挂著一幅对联，乃是颜鲁公墨迹。其联云：烟霞□骨格，泉石野生涯。案上设著大鼎，左边紫檀著一个白玉比目鱼磬，傍边挂著小槌。",
    ['exits'] = { { "southwest" } },
    ['links'] = {
      ['southwest'] = 190
    },
    ['name'] = "书房",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 193,
    ['desc'] = "进了房屋，雪洞一般，一色的玩器全无。案上只有一个土定瓶，瓶中供著数枝菊，并两部书，茶奁、茶器而已；床上只吊著青纱帐幔，衾褥也十分青素。上面左右两张榻，榻上都铺著锦茵蓉簟，每一榻前两张雕漆几，也有海棠式的，也有梅花式的，也有荷叶式的，也有葵花式的，也有方的，也有圆的；其式不一。一个上头放著一分炉瓶，一个攒盒。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 190
    },
    ['name'] = "睡房",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 194,
    ['desc'] = "只见这间房四面皆是雕空玲珑木板，或「流云百蝠」，或「岁寒三友」，或山水人物，或翎毛花卉，或集锦，或博古，或万万福寿，各种花样，皆名手雕镂，五彩销金嵌宝的。一隔一隔，或有贮书处，或设鼎处，或安置笔砚处，供花设瓶安放盆景处，其格各式各样，或天圆地方，或葵花蕉叶，或连环半壁，真是花团锦簇，剔透玲珑。倏尔五色纱糊就，竟系小窗；倏尔彩绫轻覆，竟系幽户。且满墙皆系古玩之形抠成的槽子，诸如琴、剑、悬瓶桌屏之类，虽悬于壁，却都是与壁相平的。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 190
    },
    ['name'] = "厢房",
    ['npcs'] = { "卫士长", "weishizhang", "朱丹辰", "zhudancheng" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 195,
    ['links'] = {
      ['east'] = 196,
      ['west'] = 183
    },
    ['name'] = "喷水池",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 196,
    ['links'] = {
      ['enter'] = 197,
      ['west'] = 195
    },
    ['name'] = "茶花园入口",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 197,
    ['links'] = {
      ['northeast'] = 200,
      ['northwest'] = 198,
      ['out'] = 196
    },
    ['name'] = "茶花园",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 198,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "northeast", "southeast" } },
    ['links'] = {
      ['northeast'] = 199,
      ['southeast'] = 197
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 199,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "north", "southeast", "southwest" } },
    ['links'] = {
      ['north'] = 201,
      ['southeast'] = 200,
      ['southwest'] = 198
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 200,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。一个老花匠穿梭其间整理花茶花，花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 199,
      ['southwest'] = 197
    },
    ['name'] = "茶花院",
    ['npcs'] = { "花匠", "huajiang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 201,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 204,
      ['north'] = 203,
      ['south'] = 199,
      ['west'] = 202
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 202,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "east", "northeast" } },
    ['links'] = {
      ['east'] = 201,
      ['northeast'] = 203
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 203,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "south", "southeast", "southwest" } },
    ['links'] = {
      ['south'] = 201,
      ['southeast'] = 204,
      ['southwest'] = 202
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 204,
    ['desc'] = "这里满地遍是茶花，五颜六色，绚丽夺人。花丛中时时有蜜蜂采蜜其间。碎石路边却长了一，两品异种茶花(flower)。",
    ['exits'] = { { "northwest", "west" } },
    ['links'] = {
      ['northwest'] = 203,
      ['west'] = 201
    },
    ['name'] = "茶花院",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 205,
    ['desc'] = "由这条街再向北走就便可达皇宫大门了，是大理城内的主要街道。通街全用天然的大块青石铺成。街上行人络绎不绝。大道两边遍植松柏，满目苍翠。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 281,
      ['north'] = 176,
      ['south'] = 208,
      ['west'] = 206
    },
    ['name'] = "太和街口",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 206,
    ['links'] = {
      ['east'] = 205,
      ['west'] = 207
    },
    ['name'] = "蛇骨塔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 207,
    ['links'] = {
      ['east'] = 206
    },
    ['name'] = "清池",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 208,
    ['desc'] = "这里就是阳苜咩城的中心，彩色石块铺成的大道向四方伸延。广场呈菱形，一圈围的都是小贩，艺人，和看热闹的。熙熙攘攘的人群中也少不了几个跑江湖之人，一些在中原闻所未闻的事物令一些刚入江湖之人兴奋不已。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 279,
      ['north'] = 205,
      ['south'] = 209
    },
    ['name'] = "中心广场",
    ['npcs'] = { "江湖艺人", "ianghuyiren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 209,
    ['desc'] = "这是大理城内的主要商贸场所。形形色色的叫卖声在耳边此起彼伏，连绵不绝。路上车水马龙，各色行人摩肩接踵，热闹非凡。大道两旁高立了两座楼牌，西首是御林军的驻地，东面则是民居。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 276,
      ['north'] = 208,
      ['south'] = 218,
      ['west'] = 210
    },
    ['name'] = "十字路口",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 210,
    ['desc'] = "这是一条青石板路，两边种了不少柏树，显得庄严肃穆。南面是大理城的守军驻地，隐隐可以听到兵士们操练的号子声，向北是土司府，是当今皇太妃刀氏一族的世袭衙门。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 209,
      ['north'] = 214,
      ['south'] = 211
    },
    ['name'] = "大和街",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 211,
    ['desc'] = "大理国虽小，却重视精兵良将。然屈人必先屈志，兵戈乃下下之策，段氏大理先与北邻宋朝修和，再以姻亲拉拢当地人，多年无战事。这是城里的铁骑营，为皇族的嫡系，装备给养无不优于中原地方。军士们严缜以待，盔甲鲜明，刀剑锋利。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 213,
      ['north'] = 210,
      ['west'] = 212
    },
    ['name'] = "兵营",
    ['npcs'] = { "黄衣卫士", "weishi", "士兵", "shibing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 212,
    ['desc'] = "这是军营边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要带马来，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离城上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east" } },
    ['items'] = { "草料", "cao" },
    ['links'] = {
      ['east'] = 211
    },
    ['name'] = "马厩",
    ['npcs'] = { "黄骠马", "huangbiaoma", "大青马", "daqingma", "马夫", "mafu", "小马驹", "xiaoma" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 213,
    ['desc'] = "这里是大理城内占地最大的广场，也是大理官兵操习演练的地方。中间是一条宽阔的青石板路，路的两边是铠甲鲜明的武士，十步一岗，五步一哨，个个手持长枪大戟，端的气势非凡。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 211
    },
    ['name'] = "广场",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 214,
    ['links'] = {
      ['enter'] = 215,
      ['south'] = 210
    },
    ['name'] = "土司府",
    ['npcs'] = { "大土司", "datusi", "侍从", "shicong" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 215,
    ['links'] = {
      ['out'] = 214,
      ['west'] = 216
    },
    ['name'] = "门堂",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 216,
    ['desc'] = "议事厅中央有神龛，龛下陈列着刀、叉、矛、戟等兵器。宽阔的大楼上下，柱梁粗实。厅堂宽敞，前后各有一长排坐栏，供人纳凉憩息。",
    ['exits'] = { { "north", "east" } },
    ['links'] = {
      ['east'] = 215,
      ['north'] = 217
    },
    ['name'] = "议事厅",
    ['npcs'] = { "大土司", "datusi", "族头人", "zutouren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 217,
    ['desc'] = "议事厅后是后厅，是一楼一底的中式建筑。屋角雕刻细密，纹饰精美，各种图案和禽兽花木的雕刻，栩栩如生，纹路新颖。这是云南十八座土司府中保留最好的一座。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 216
    },
    ['name'] = "后厅",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 218,
    ['desc'] = "此间是大理国都大理城的南门，大理城实名阳苜咩城，南诏于初建来，经历代而至当今的段氏的“大理国”，皆以此城为都。城墙由石块和土垒成，高二丈五，厚达二丈。城下三两个盔甲鲜明的军士瞪大了眼睛观察着来来往往的行人，偶尔盘问几个形迹可疑份子。",
    ['exits'] = { { "eastup", "north", "south" } },
    ['links'] = {
      ['eastup'] = 219,
      ['north'] = 209,
      ['south'] = 143
    },
    ['name'] = "南门",
    ['npcs'] = { "武将", "wujiang", "士兵", "shibing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 219,
    ['links'] = {
      ['southeast'] = 220,
      ['westdown'] = 218
    },
    ['name'] = "林间小道",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 220,
    ['links'] = {
      ['north'] = 223,
      ['northwest'] = 219,
      ['southeast'] = 221
    },
    ['name'] = "黑龙岭",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 221,
    ['links'] = {
      ['northwest'] = 220,
      ['south'] = 222
    },
    ['name'] = "黑龙潭",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 222,
    ['links'] = {
      ['north'] = 221,
      ['south'] = 331
    },
    ['name'] = "树林外",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 223,
    ['links'] = {
      ['northup'] = 227,
      ['northwest'] = 224,
      ['south'] = 220
    },
    ['name'] = "林荫小道",
    ['npcs'] = { "麻雀", "maque" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 224,
    ['links'] = {
      ['north'] = 225,
      ['southeast'] = 223
    },
    ['name'] = "蝴蝶泉",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 225,
    ['links'] = {
      ['enter'] = 226,
      ['south'] = 224
    },
    ['name'] = "玉虚观前",
    ['npcs'] = { "小道姑", "xiaodaogu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 226,
    ['links'] = {
      ['out'] = 225
    },
    ['name'] = "玉虚观",
    ['npcs'] = { "刀白凤", "daobaifeng" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 227,
    ['links'] = {
      ['eastup'] = 254,
      ['northup'] = 228,
      ['southdown'] = 223
    },
    ['name'] = "清溪三潭",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 228,
    ['links'] = {
      ['eastup'] = 235,
      ['northwest'] = 229,
      ['southdown'] = 227
    },
    ['name'] = "大叠水瀑布",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 229,
    ['links'] = {
      ['northup'] = 230,
      ['southeast'] = 228
    },
    ['name'] = "茶花山南",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 230,
    ['desc'] = "你走在茶花山的坡道上，坡道上遍地生长茂盛的茶花。大部分是凡品，但偶尔也会有一两株佳品藏匿其中。西望不远是大理城的城墙。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 231,
      ['southdown'] = 229
    },
    ['name'] = "茶花山坡",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 231,
    ['links'] = {
      ['north'] = 234,
      ['southdown'] = 230,
      ['westdown'] = 232
    },
    ['name'] = "茶花山顶",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 232,
    ['desc'] = "你往山上走去，沿途上遍地生长茂盛的茶花。虽然大部分是凡品，但偶尔也会有一两株佳品藏匿其中，由此西望不远还可见到大理城的北门。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 231,
      ['westdown'] = 233
    },
    ['name'] = "茶花山坡",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 233,
    ['desc'] = "你站在一座小山西面脚下，大理盛产茶花，好品种的茶花遍地生长，东面的这片小山林也长满了好茶。西边不远就是大理城的北门了。",
    ['exits'] = { { "eastup", "southwest" } },
    ['links'] = {
      ['eastup'] = 232,
      ['southwest'] = 171
    },
    ['name'] = "茶花山",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 234,
    ['desc'] = "你走在茶花山上，这里遍地生长着茂盛的茶花。当然，大部分是凡品，但偶尔也会有一两株佳品藏匿其中。有一些毒蜂在飞来飞去，似乎毒蜂巢(fengchao)就在附近茶花丛里。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 231
    },
    ['name'] = "茶花山",
    ['npcs'] = { "毒蜂", "dufeng" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 235,
    ['links'] = {
      ['east'] = 236,
      ['westdown'] = 228
    },
    ['name'] = "山区小径",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 236,
    ['links'] = {
      ['eastup'] = 245,
      ['north'] = 237,
      ['west'] = 235
    },
    ['name'] = "金汁河畔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 237,
    ['links'] = {
      ['enter'] = 238,
      ['south'] = 236
    },
    ['name'] = "石刻经幢",
    ['npcs'] = { "僧人", "sengren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 238,
    ['links'] = {
      ['out'] = 237,
      ['up'] = 239
    },
    ['name'] = "第一层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 239,
    ['desc'] = "为四神坐像，各有表情，衣褶隆起，筋节毕现，肌肉暴起，极富立体感。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 238,
      ['up'] = 240
    },
    ['name'] = "第二层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 240,
    ['desc'] = "雕绕绫坐像四座，坐像间之四面各雕佛及菩萨一组。识者谓北面多臂观音，南面为地藏菩萨。合神佛面目和蔼，雕刻精细，造形优美。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 239,
      ['up'] = 241
    },
    ['name'] = "第三层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 241,
    ['desc'] = "雕有八坐佛，四隅略大，其中东、南两佛面目驳落，容不可辨。坐佛莲花座皆有梵文佛经。经文尾处刻有“慈济和尚--大理人”字样。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 240,
      ['up'] = 242
    },
    ['name'] = "第四层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 242,
    ['desc'] = "球状，无人像，四角挂有黄铜铸灵鹫。四只灵鹫，口角噙有一枚两头有孔的铜管，管内有金属簧片，鹫口、鹫颈、鹫腹皆是空心。每当劲风吹来，经鹫嘴内铜管，在鹫腹内空气回旋荡扬，便发出悦耳的鸣叫。不但平增灵鹫的神密气氛，亦可想见能工巧匠们的精湛技艺。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 241,
      ['up'] = 243
    },
    ['name'] = "第五层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 243,
    ['desc'] = "有神龛五座，内中雕有佛像浮雕二百余座。布局严密，层次分明；表情各异，比例协条；刀痕尤劲，备极精巧；线条流畅，栩栩如生；不愧是滇南石雕艺术的珍品。世代金文家皆赞“滇中艺术，此及品也”。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 242,
      ['up'] = 244
    },
    ['name'] = "第六层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 244,
    ['links'] = {
      ['down'] = 243
    },
    ['name'] = "第七层",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 245,
    ['desc'] = "这里沿湖堤岸遍植白色的素馨花，故又称“银棱河”；而它的一条分支，堤岸栽种黄色的迎春花，故称“金棱河”，或金汁河。两河同为滇池的出水口，又称海口。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 246,
      ['westdown'] = 236
    },
    ['name'] = "沿池堤岸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 246,
    ['desc'] = "滇池风景怡人，沿堤岸漫步，遵堤行湖中，堤南北皆碧水。盖其碧波即草海之余，南连于滇池，北抵黄土坡，西濒与赤鼻山之簏。东行湖中，遥顾四周山色，掩映重波间，青蒲偃水，高柳潆堤，天然绝胜。",
    ['exits'] = { { "east", "north", "westdown" } },
    ['links'] = {
      ['east'] = 250,
      ['north'] = 247,
      ['westdown'] = 245
    },
    ['name'] = "沿池堤岸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 247,
    ['links'] = {
      ['northup'] = 248,
      ['south'] = 246
    },
    ['name'] = "滇池",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 248,
    ['links'] = {
      ['north'] = 249,
      ['southdown'] = 247
    },
    ['name'] = "大森林",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 249,
    ['links'] = {
      ['enter 第四株'] = 330,
      ['south'] = 248
    },
    ['name'] = "黑森林",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 250,
    ['desc'] = "这里是滇池游客聚集之处，演鄯候高生世就时时承舟优胜于烟水缈蔼的滇池，欣赏“梵刹于滇波向仰抑”的美景，并常停舟官渡，饮酒赋诗，被称之为“停舟烟会”。这里的东浦彩虹、西山白雨、空中鹭鸶、晚霞潮红、归帆远影、无不给人以美的享受。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 251,
      ['west'] = 246
    },
    ['name'] = "沿池堤岸",
    ['npcs'] = { "恶奴", "enu", "贵公子", "gongzi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 251,
    ['links'] = {
      ['east'] = 255,
      ['northwest'] = 250,
      ['southwest'] = 252
    },
    ['name'] = "罗伽甸",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 252,
    ['links'] = {
      ['northeast'] = 251,
      ['west'] = 253
    },
    ['name'] = "滇池南岸",
    ['npcs'] = { "村妇", "cunfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 253,
    ['links'] = {
      ['east'] = 252,
      ['westup'] = 254
    },
    ['name'] = "沿池小路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 254,
    ['links'] = {
      ['eastdown'] = 253,
      ['westdown'] = 227
    },
    ['name'] = "碧鸡山顶",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 255,
    ['desc'] = "这是一小块普通的水田地，南诏温暖潮湿，自古以来就以种植水稻为主。这附近是大理地区少见的平原地形，主要以耕作为生的摆夷人开垦了一些的农田。田地划分成小块，一些摆夷男子正在田里引着水牛耕作。有道路穿过农田向东而去。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 258,
      ['south'] = 256,
      ['west'] = 251
    },
    ['name'] = "农田",
    ['npcs'] = { "农夫", "nongfu", "水牛", "shuiniu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 256,
    ['desc'] = "摆夷族大多依树积木以居其上，就是杆栏，在夷语里叫做榔盘。其构造大致略似楼，侧面开门，有梯可上下，上阁如车盖状，中层住人，这里是下层，一般为牛羊圈。",
    ['exits'] = { { "north", "up" } },
    ['links'] = {
      ['north'] = 255,
      ['up'] = 257
    },
    ['name'] = "杆栏",
    ['npcs'] = { "山羊", "shanyang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 257,
    ['desc'] = "这里是杆栏的中层，从楼梯一上来就是祭所。南诏蛮夷大多信奉自己部族特有的神明，家家户户都居中室设案供奉。中层的其余房间则为寝所。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 256
    },
    ['name'] = "杆栏中层",
    ['npcs'] = { "小孩", "baiyikid" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 258,
    ['desc'] = "这里已经是平原的尽头，对面就是险峻的山岭了，一些的农田和罗伽部村民的房屋零星地分布在山脚下，一些村民正在田里耕作。有条道路向东北的山上蜿蜒而去。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 259,
      ['west'] = 255
    },
    ['name'] = "农田",
    ['npcs'] = { "农夫", "nongfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 259,
    ['desc'] = "行进在南诏崎岖的山林中。高山耸立，雨林茂密繁盛，树木大都枝杈横生，给行路带来额外困难。附近山民经常行走才开出这样的道路来，尽管如此，行旅仍然需要挟带砍刀，随时准备砍除路边树木横出的障碍。",
    ['exits'] = { { "eastup", "southwest" } },
    ['links'] = {
      ['eastup'] = 260,
      ['southwest'] = 258
    },
    ['name'] = "山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 260,
    ['desc'] = "道路在山林中蜿蜒继续，从西面的山岭通向东面的低洼地带。这里山势较为平缓，山丛中偶有人烟，透过丛林的缝隙中向东望去，隐约可见一汪碧水和些许人烟。",
    ['exits'] = { { "eastdown", "westdown" } },
    ['links'] = {
      ['eastdown'] = 261,
      ['westdown'] = 259
    },
    ['name'] = "山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 261,
    ['links'] = {
      ['northeast'] = 273,
      ['southup'] = 272,
      ['southwest'] = 262,
      ['westup'] = 260
    },
    ['name'] = "阳宗镇",
    ['npcs'] = { "摆夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 262,
    ['desc'] = "此处山道狭窄，林木特别茂密，山民踏出来的小道被纵横交错的林木遮挡阻碍着，行路者不停地用刀劈砍开路，才能顺利前进。四面青山峭立，丛林中时常有鸟兽惊走，偶尔还能看见美丽的孔雀飞过。",
    ['exits'] = { { "northeast", "southup" } },
    ['links'] = {
      ['northeast'] = 261,
      ['southup'] = 263
    },
    ['name'] = "密林",
    ['npcs'] = { "竹叶青", "zhuyeqing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 263,
    ['links'] = {
      ['northdown'] = 262,
      ['southdown'] = 264
    },
    ['name'] = "林中山涧",
    ['npcs'] = { "采笋人", "caisunren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 264,
    ['links'] = {
      ['eastdown'] = 265,
      ['northup'] = 263
    },
    ['name'] = "半山竹林",
    ['npcs'] = { "砍竹人", "kanzhuren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 265,
    ['links'] = {
      ['east'] = 271,
      ['north'] = 268,
      ['south'] = 266,
      ['westup'] = 264
    },
    ['name'] = "步雄部",
    ['npcs'] = { "摆夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 266,
    ['links'] = {
      ['eastup'] = 267,
      ['north'] = 265
    },
    ['name'] = "星云湖畔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 267,
    ['links'] = {
      ['westdown'] = 266
    },
    ['name'] = "玉霞山",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 268,
    ['desc'] = "这是一小块普通的水田，附近有溪流流过，灌溉十分方便。围绕农田的是一片片桑林，摆夷人采桑、养蚕，纺织相当精致的丝织品。西边有所民居。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 265,
      ['west'] = 269
    },
    ['name'] = "农田",
    ['npcs'] = { "农夫", "nongfu", "水牛", "shuiniu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 269,
    ['desc'] = "一间摆夷族的杆栏民居，此间下层没有牛羊，却用竹席围成一个养桑蚕的小棚屋，有竹架竹盘。楼上传来阵阵纺纱机的梭飞声。",
    ['exits'] = { { "east", "up" } },
    ['links'] = {
      ['east'] = 268,
      ['up'] = 270
    },
    ['name'] = "杆栏",
    ['npcs'] = { "养蚕女", "yangcannu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 270,
    ['desc'] = "这里是杆栏的中层，从楼梯一上来就是祭所。南诏蛮夷大多信奉自己部族特有的神明，家家户户都居中室设案供奉。中层的其余房间则为寝所。此屋靠窗摆了一部纺纱机。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 269
    },
    ['name'] = "杆栏中层",
    ['npcs'] = { "纺纱女", "fangshanu", "纺纱机", "fangshaji" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 271,
    ['links'] = {
      ['west'] = 265
    },
    ['name'] = "养蚕房",
    ['npcs'] = { "养蚕女", "yangcannu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 272,
    ['links'] = {
      ['northdown'] = 261
    },
    ['name'] = "桑林",
    ['npcs'] = { "采桑女", "caisangnu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 273,
    ['desc'] = "一片临湖的稻田，田里积满了水，田埂很高，且干燥，可以供走动，田间挖掘了相当多的引水沟渠。南诏雨水充足，河湖众多，虽然是山地地区，灌溉也不成问题。此去东边有些杆栏民居。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 274,
      ['southwest'] = 261
    },
    ['name'] = "农田",
    ['npcs'] = { "农夫", "nongfu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 274,
    ['links'] = {
      ['up'] = 275,
      ['west'] = 273
    },
    ['name'] = "大杆栏",
    ['npcs'] = { "山羊", "shanyang", "水牛", "shuiniu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 275,
    ['desc'] = "这个杆栏的中层面积颇大，宽敞开阔。正中的香案古色古香，贡着的神像雕制精细，显得与众不同，大盘的贡品正飘出香味，尤其当中的一个羊头特别抢眼。看来这里是本村的祭祀所。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 274
    },
    ['name'] = "杆栏中层",
    ['npcs'] = { "老祭司", "laojisi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 276,
    ['desc'] = "大道旁店铺林立，长街故朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。路口种了俩颗大菩提树，一踏入巷中，阵阵茶花香气扑鼻而来。",
    ['exits'] = { { "west", "south", "north" }, { "west", "south", "north", "enter" } },
    ['links'] = {
      ['north'] = 278,
      ['south'] = 277,
      ['west'] = 209
    },
    ['name'] = "大和街",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 277,
    ['links'] = {
      ['north'] = 276
    },
    ['name'] = "摆夷民居",
    ['npcs'] = { "南国姑娘", "girl", "摆夷老叟", "oldman" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 278,
    ['links'] = {
      ['south'] = 276
    },
    ['name'] = "摆夷字馆",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 279,
    ['links'] = {
      ['up'] = 280,
      ['west'] = 208
    },
    ['name'] = "太和居",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 280,
    ['links'] = {
      ['down'] = 279
    },
    ['name'] = "太和居二楼",
    ['npcs'] = { "宋老板", "songlaoban", "歌女", "genu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 281,
    ['links'] = {
      ['east'] = 284,
      ['north'] = 283,
      ['south'] = 282,
      ['west'] = 205
    },
    ['name'] = "太和东街",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 282,
    ['desc'] = "这是一家神秘的药铺，座落在大和街和市中心的交界之处，普通的门面和招牌，街坊们都说这家药铺的药灵验的很。从药柜上的几百个小抽屉里散发出来的一股浓浓的药味，让你几欲窒息。据说这家店铺有一种很神密的药物。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 281
    },
    ['name'] = "药铺",
    ['npcs'] = { "何红药", "hehongyao" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 283,
    ['links'] = {
      ['south'] = 281
    },
    ['name'] = "薛记成衣铺",
    ['npcs'] = { "薛老板", "xuelaoban" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 284,
    ['links'] = {
      ['west'] = 281
    },
    ['name'] = "石铺",
    ['npcs'] = { "石匠", "shijiang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 285,
    ['esc'] = 176,
    ['links'] = {
      ['hit fu sigui;south'] = 286,
      ['north'] = 292,
      ['west'] = 176
    },
    ['name'] = "定安府",
    ['npcs'] = { "副将", "fujiang", "傅思归", "fusigui" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 286,
    ['desc'] = "这里是大理国低级官员的住所。大理段氏为中原武林世家，雇佣不少武林江湖人士为臣，凡阶级在武将以下者都住在这里。东西方各有一些厢房，那是卧房。南边是一间伙房，提供膳食。院角的一扇小门通往库房。",
    ['esc'] = 288,
    ['exits'] = { { "east", "north", "south", "west" }, { "east", "north", "south", "west", "enter" } },
    ['links'] = {
      ['east'] = 291,
      ['north'] = 285,
      ['open door;enter'] = 289,
      ['south'] = 288,
      ['west'] = 287
    },
    ['name'] = "小院",
    ['npcs'] = { "小厮子", "xiaosi", "护院武士", "weishi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 287,
    ['desc'] = "这是大理国男子官员的卧室，武将及以下级别的官员可在此休息睡觉，几张床收拾得干干净净的床铺沿墙摆了一圈。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 286
    },
    ['name'] = "厢房",
    ['tags'] = {},
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 288,
    ['desc'] = "这里是官宅的伙房，专为住在这里的官员们提供伙食(serve)。一群身着军服的官员正围着桌子就餐，品尝大理特产的菜肴。官员们在这里可以不受限制地吃喝要菜，但不许把食物带出厨房。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 286
    },
    ['name'] = "伙房",
    ['tags'] = {},
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 289,
    ['desc'] = "大理官府的库房，存放武器和防具等物品，大理的官员、差人等可以到这里来取常用的武器工具等物品。靠近门口的地方有一张小桌子，管库的人坐在那里记录和管理。一扇小门(door)通往室外。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 286
    },
    ['name'] = "库房",
    ['npcs'] = { "古笃诚", "guducheng" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 290,
    ['esc'] = 1017,
    ['links'] = {
      ['down'] = 1017,
      ['east'] = 2399,
      ['west'] = 2400
    },
    ['name'] = "存物室",
    ['npcs'] = { "补偿砖家", "buchangzhuanjia" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 291,
    ['desc'] = "这是大理国女子官员的卧室，武将及以下级别的官员可在此休息睡觉，几张张收拾得干干净净的床铺沿墙摆了一圈。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 286
    },
    ['name'] = "厢房",
    ['tags'] = {},
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 292,
    ['links'] = {
      ['south'] = 285
    },
    ['name'] = "法堂",
    ['npcs'] = { "段陉", "duanjin", "摆夷判官", "panguan", "总管", "zongguan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 293,
    ['links'] = {
      ['north'] = 645,
      ['south'] = 170
    },
    ['name'] = "太和城",
    ['npcs'] = { "武将", "wujiang", "士兵", "shibing" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 294,
    ['links'] = {
      ['east'] = 300,
      ['north'] = 295,
      ['southwest'] = 168
    },
    ['name'] = "苍山",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 295,
    ['links'] = {
      ['northup'] = 296,
      ['south'] = 294
    },
    ['name'] = "路南石林",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 296,
    ['links'] = {
      ['enter'] = 299,
      ['northeast'] = 298,
      ['southdown'] = 295,
      ['west'] = 297
    },
    ['name'] = "长湖",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 297,
    ['links'] = {
      ['east'] = 296
    },
    ['name'] = "李子箐石林",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 298,
    ['links'] = {
      ['southwest'] = 296
    },
    ['name'] = "和摩赛石林",
    ['npcs'] = { "土匪", "tufei" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 299,
    ['links'] = {
      ['out'] = 296
    },
    ['name'] = "大，小芝云洞",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 300,
    ['desc'] = "宏圣寺塔又名“一塔”，屹立于苍山之麓，面向洱海，为云南著名唐塔之一。宏圣寺塔为四方形空心砖石塔，塔身各层之间用砖砌出跌涩椽，使其四角飞翘。整个塔身轮廓呈抛物线，优美流畅。",
    ['exits'] = { { "enter", "west", "northup" } },
    ['links'] = {
      ['enter'] = 301,
      ['northup'] = 2349,
      ['west'] = 294
    },
    ['name'] = "宏圣寺塔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 301,
    ['links'] = {
      ['out'] = 300,
      ['up'] = 302
    },
    ['name'] = "塔基",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 302,
    ['desc'] = "这里是宏圣寺塔内部，四面墙壁上都辟有佛龛，龛内置佛像。抬头上望，可以看到中心柱、葫芦顶、伞盖、相轮及莲花座托等。伞盖成八角形，角上挂有风铎。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 301,
      ['up'] = 303
    },
    ['name'] = "宏圣寺塔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 303,
    ['desc'] = "这里是宏圣寺塔内部，四面墙壁上都辟有佛龛，龛内置佛像。西面塔壁由模印砖所砌，上面用梵，汉文刻了阴形文的“阿众佛灭正保咒”。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 302
    },
    ['name'] = "宏圣寺塔",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 304,
    ['links'] = {
      ['north'] = 305,
      ['southup'] = 167
    },
    ['name'] = "剑川镇",
    ['npcs'] = { "皮货商", "pihuoshang", "猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 305,
    ['links'] = {
      ['northup'] = 306,
      ['south'] = 304
    },
    ['name'] = "剑川山口",
    ['npcs'] = { "士兵", "shibing", "武将", "wujiang" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 306,
    ['links'] = {
      ['northup'] = 307,
      ['southdown'] = 305
    },
    ['name'] = "川西山路",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 307,
    ['links'] = {
      ['eastup'] = 309,
      ['northdown'] = 308,
      ['southdown'] = 306
    },
    ['name'] = "乌弄城",
    ['npcs'] = { "乌夷商贩", "shangfan" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 308,
    ['links'] = {
      ['southup'] = 307
    },
    ['name'] = "大渡河边",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 309,
    ['links'] = {
      ['eastup'] = 312,
      ['north'] = 311,
      ['south'] = 310,
      ['westdown'] = 307
    },
    ['name'] = "乌蒙村落",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 310,
    ['desc'] = "这是一所乌夷族的房屋。乌夷民居的建地和走向讲究依傍四面山势，一般以石为墙和基，以木为梁，结构大致和汉人房屋相仿，皆是平房，石砌围墙。这家院内有一排木架，挂了些山鸡、野鸭、羚羊等猎物，一个猎人正在给猎物剥皮。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 309
    },
    ['name'] = "乌夷民居",
    ['npcs'] = { "猎人", "lieren" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 311,
    ['desc'] = "这是一所乌夷族的房屋。乌夷民居的建地和走向讲究依傍四面山势，一般以石为墙和基，以木为梁，结构大致和汉人房屋相仿，皆是平房，石砌围墙。这家院内有一圈牲畜，猪牛羊皆有。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 309
    },
    ['name'] = "乌夷民居",
    ['npcs'] = { "牧羊女", "muyangnu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 312,
    ['links'] = {
      ['westdown'] = 309
    },
    ['name'] = "村外草坡",
    ['npcs'] = { "牧羊人", "muyangren", "牧羊女", "muyangnu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 313,
    ['links'] = {
      ['enter'] = 314,
      ['south'] = 145
    },
    ['name'] = "五华楼大门",
    ['npcs'] = { "素衣卫士", "weishi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 314,
    ['desc'] = "这里是五华楼的前大厅，异常宽敞明亮，足有一里见方，全是云石铺地，黑白相间，足足可以容纳二、三千人。时时可见锦衣侍者手托美食来回行走。",
    ['exits'] = { { "north", "out", "west" } },
    ['links'] = {
      ['north'] = 323,
      ['out'] = 313,
      ['west'] = 315
    },
    ['name'] = "大厅",
    ['npcs'] = { "侍者", "shizhe" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 315,
    ['links'] = {
      ['east'] = 314,
      ['up'] = 316
    },
    ['name'] = "楼梯",
    ['npcs'] = { "高升泰", "gaoshengtai", "素衣卫士", "weishi" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 316,
    ['desc'] = "这是一条长长的走廊，通向各个客人的寝室。到了二楼，毛毡已经换成纯白，两侧木壁上或刻有花鸟鱼虫，或挂了些许时人的字画，每隔七八步，就有一处香台，缕缕青烟从铜鹤嘴里游出，闻之精神一振。",
    ['exits'] = { { "down", "east", "west" } },
    ['links'] = {
      ['down'] = 315,
      ['east'] = 319,
      ['west'] = 317
    },
    ['name'] = "走廊",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 317,
    ['desc'] = "这是一条长长的走廊，通向各个客人的寝室。毛毡已经换成纯白，两侧木壁上或刻有花鸟鱼虫，或挂了些许时人的字画，每隔七八步，就有一处香台，缕缕青烟从铜鹤嘴里游出，闻之精神一振。",
    ['exits'] = { { "east", "enter" } },
    ['links'] = {
      ['east'] = 316,
      ['enter'] = 318
    },
    ['name'] = "走廊",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 318,
    ['desc'] = "这是一间客房，靠墙放了一张梨木大床，上面的被褥尽是苏绣，工美绝伦。正中放了一张八仙桌，几个奇服南人正在高谈阔论。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 317
    },
    ['name'] = "客房",
    ['npcs'] = { "陪从", "peicong" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 319,
    ['desc'] = "这是一条长长的走廊，通向各个客人的寝室。毛毡已经换成纯白，两侧木壁上或刻有花鸟鱼虫，或挂了些许时人的字画，每隔七八步，就有一处香台，缕缕青烟从铜鹤嘴里游出，闻之精神一振。",
    ['exits'] = { { "east", "enter", "west" } },
    ['links'] = {
      ['east'] = 321,
      ['enter'] = 320,
      ['west'] = 316
    },
    ['name'] = "走廊",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 320,
    ['links'] = {
      ['out'] = 319
    },
    ['name'] = "贵宾室",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 321,
    ['desc'] = "这是一条长长的走廊，通向各个客人的寝室。毛毡已经换成纯白，两侧木壁上或刻有花鸟鱼虫，或挂了些许时人的字画，每隔七八步，就有一处香台，缕缕青烟从铜鹤嘴里游出，闻之精神一振。",
    ['exits'] = { { "enter", "west" } },
    ['links'] = {
      ['enter'] = 322,
      ['west'] = 319
    },
    ['name'] = "走廊",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 322,
    ['links'] = {
      ['out'] = 321
    },
    ['name'] = "贵宾房",
    ['npcs'] = { "傣族首领", "daizushouling" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 323,
    ['desc'] = "这是一个七角小亭，亭子前面就是临方池。临方池方圆十二里，白石砌成，水深五丈四尺，鱼鳖悉有，是给五华楼里的贵宾们垂钓享乐所修。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 314
    },
    ['name'] = "小亭",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 324,
    ['desc'] = "这是喜州城里唯一的一家客栈，专门接待过往客商，生意非常兴隆。店小二里里外外忙得团团转。此间虽偏远，却不因势坑宰客人，住店一宿只要五两银子。",
    ['esc'] = 127,
    ['exits'] = { { "up", "west" } },
    ['links'] = {
      ['kill xiao er;up'] = 325,
      ['west'] = 127
    },
    ['name'] = "客店",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 325,
    ['desc'] = "这家客店是座竹楼，你二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 324,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 324
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 326,
    ['links'] = {
      ['north'] = 328,
      ['south'] = 330,
      ['west'] = 327
    },
    ['name'] = "万劫谷谷中",
    ['npcs'] = { "进喜儿", "jinxier", "来福儿", "laifuer" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 327,
    ['desc'] = "一间雅致的小厅，桌上点着一对巨烛，东壁上四幅屏条，绘的是梅兰竹菊，可是顺序却挂成了兰竹梅菊，西壁上的春夏秋冬，则挂成了冬夏春秋。看来此间主人必是个武人。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 326
    },
    ['name'] = "小厅",
    ['npcs'] = { "小丫鬟", "yahuan", "甘宝宝", "ganbaobao" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 328,
    ['desc'] = "万劫谷的正房，这是一间大客厅，宽敞明亮，青石铺的地，两边靠墙摆着的刀枪架，十八般兵器样样俱全。正中一张八仙桌，上有清茶一盏。旁边是谷主坐的太师椅。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 329,
      ['south'] = 326
    },
    ['name'] = "客厅",
    ['npcs'] = { "钟万仇", "zhongwanchou" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 329,
    ['desc'] = "这是内室厢房，四周布置一望便知是小姐的闺房。石桌石凳，颇有山野气息，房里乱挂了些书画，一望可知主人是没有什么修养的。窗外盛开着一些野山茶花，不远处的山石提醒你这是在一个山谷里。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 328
    },
    ['name'] = "厢房",
    ['npcs'] = { "小丫鬟", "yahuan", "钟灵", "zhongling" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 330,
    ['links'] = {
      ['north'] = 326,
      ['out'] = 249
    },
    ['name'] = "万劫谷谷口",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 331,
    ['links'] = {
      ['out'] = 222
    },
    ['name'] = "迷宫树林",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 332,
    ['links'] = {
      ['east'] = 646,
      ['enter'] = 404,
      ['southwest'] = 334,
      ['west'] = 333
    },
    ['name'] = "报国寺",
    ['npcs'] = { "香客", "xiangke" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 333,
    ['links'] = {
      ['east'] = 332
    },
    ['name'] = "报国寺西墙",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 334,
    ['desc'] = "这是黑森森的一片密林，楠木参天，浓阴蔽日。这里东下二里是报国寺，西边林间隐藏着一座庙宇。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 332,
      ['west'] = 335
    },
    ['name'] = "密林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 335,
    ['links'] = {
      ['east'] = 334,
      ['westup'] = 336
    },
    ['name'] = "伏虎寺",
    ['npcs'] = { "男弟子", "nandizi" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 336,
    ['desc'] = "这是黑森森的一片密林，楠木参天，浓阴蔽日。这里西上是报国寺，东边林间隐藏着一座庙宇。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 335,
      ['westup'] = 337
    },
    ['name'] = "密林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 337,
    ['links'] = {
      ['eastdown'] = 336,
      ['west'] = 338
    },
    ['name'] = "解脱坡",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 338,
    ['links'] = {
      ['east'] = 337,
      ['westup'] = 339
    },
    ['name'] = "观音堂",
    ['npcs'] = { "小猴子", "monkey" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 339,
    ['links'] = {
      ['eastdown'] = 338,
      ['southup'] = 403,
      ['westup'] = 340
    },
    ['name'] = "归云阁",
    ['npcs'] = { "男弟子", "nandizi", "小猴子", "monkey" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 340,
    ['links'] = {
      ['eastdown'] = 339,
      ['westup'] = 341
    },
    ['name'] = "纯阳殿",
    ['npcs'] = { "小猴子", "monkey" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 341,
    ['links'] = {
      ['eastdown'] = 340,
      ['south'] = 399,
      ['westup'] = 342
    },
    ['name'] = "神水庵",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 342,
    ['links'] = {
      ['eastdown'] = 341,
      ['northwest'] = 343
    },
    ['name'] = "中峰寺",
    ['npcs'] = { "香客", "xiangke" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 343,
    ['links'] = {
      ['jump 牛心石'] = 1986,
      ['northwest'] = 344,
      ['southeast'] = 342,
      ['southwest'] = 407
    },
    ['name'] = "清音阁",
    ['npcs'] = { "男弟子", "nandizi", "静闲", "jingxian" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 344,
    ['links'] = {
      ['northup'] = 345,
      ['southeast'] = 343
    },
    ['name'] = "白龙洞",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 345,
    ['links'] = {
      ['enter'] = 397,
      ['southdown'] = 344,
      ['westup'] = 346
    },
    ['name'] = "万年庵",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 346,
    ['desc'] = "这里石阶陡折多弯，号称「十二盘」。由此西上可达华严顶，东下则到万年庵。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 345,
      ['westup'] = 347
    },
    ['name'] = "十二盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 347,
    ['desc'] = "这里石阶陡折多弯，号称「十二盘」。由此西上可达华严顶，东下则到万年庵。",
    ['exits'] = { { "eastdown", "southwest" } },
    ['links'] = {
      ['eastdown'] = 346,
      ['southwest'] = 348
    },
    ['name'] = "十二盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 348,
    ['desc'] = "这里石阶陡折多弯，号称「十二盘」。你见路边有个八音池，有人正在向池中击掌。由此西上可达华严顶，东下则到万年庵。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 347,
      ['southwest'] = 349
    },
    ['name'] = "十二盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 349,
    ['desc'] = "这里石阶陡折多弯，号称「十二盘」。由此西上可达华严顶，东下则到万年庵。",
    ['exits'] = { { "northeast", "westup" } },
    ['links'] = {
      ['northeast'] = 348,
      ['westup'] = 350
    },
    ['name'] = "十二盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 350,
    ['links'] = {
      ['eastdown'] = 349,
      ['north'] = 396,
      ['southup'] = 351
    },
    ['name'] = "华严顶",
    ['npcs'] = { "男弟子", "nandizi", "李明霞", "limingxia" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 351,
    ['esc'] = 350,
    ['links'] = {
      ['northdown'] = 350,
      ['southeast'] = 386,
      ['westup'] = 352
    },
    ['name'] = "莲花石",
    ['npcs'] = { "苏梦清", "sumengqing", "赵灵珠", "zhaolingzhu" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 352,
    ['desc'] = "莲花石与洗象池之间，道路陡绝，石栈若齿，直上蓝天，石蹬达一千三百多级，是在陡峭山壁上开凿出来的坡道。人行其上，前后顶踵相接，一如登天。这段路叫「鹁鸽钻天」，这段陡坡也因此而叫「钻天坡」。这里西上坡顶便到洗象池，东下可达莲花石。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 351,
      ['westup'] = 353
    },
    ['name'] = "钻天坡",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 353,
    ['desc'] = "莲花石与洗象池之间，道路陡绝，石栈若齿，直上蓝天，石蹬达一千三百多级，是在陡峭山壁上开凿出来的坡道。人行其上，前后顶踵相接，一如登天。这段路叫「鹁鸽钻天」，这段陡坡也因此而叫「钻天坡」。这里西上坡顶便到洗象池，东下可达莲花石。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 352,
      ['westup'] = 354
    },
    ['name'] = "钻天坡",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 354,
    ['links'] = {
      ['eastdown'] = 353,
      ['southup'] = 355
    },
    ['name'] = "洗象池",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 355,
    ['links'] = {
      ['northdown'] = 354,
      ['southup'] = 356
    },
    ['name'] = "凌云梯",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 356,
    ['links'] = {
      ['east'] = 385,
      ['northdown'] = 355,
      ['southup'] = 357
    },
    ['name'] = "雷洞坪",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 357,
    ['desc'] = "八十四盘，道路艰险陡峭，迂回盘折，令人不能喘息。路左是蔽日遮天的冷杉林，路右是深不见底的绝壁峡谷。由此往上至接引殿，北下到洗象池。",
    ['exits'] = { { "northdown", "southeast", "southwest" } },
    ['links'] = {
      ['northdown'] = 356,
      ['southeast'] = 384,
      ['southwest'] = 358
    },
    ['name'] = "八十四盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 358,
    ['desc'] = "八十四盘，道路艰险陡峭，迂回盘折，令人不能喘息。路左是蔽日遮天的冷杉林，路右是深不见底的绝壁峡谷。由此往上至接引殿，北下到洗象池。",
    ['exits'] = { { "east", "northeast", "southup" } },
    ['links'] = {
      ['east'] = 383,
      ['northeast'] = 357,
      ['southup'] = 359
    },
    ['name'] = "八十四盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 359,
    ['desc'] = "八十四盘，道路艰险陡峭，迂回盘折，令人不能喘息。路左是蔽日遮天的冷杉林，路右是深不见底的绝壁峡谷。由此往上至接引殿，北下到洗象池。",
    ['exits'] = { { "northdown", "northeast", "southeast" } },
    ['links'] = {
      ['northdown'] = 358,
      ['northeast'] = 382,
      ['southeast'] = 360
    },
    ['name'] = "八十四盘",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 360,
    ['desc'] = "接引殿右边濒崖，是金钢嘴。崖下有一块巨石，形状似钟，故名「钟石」。对面有一石，高耸十余丈，叫「仙人石」。由此向上仰攀即到万行庵，北下经「八十四盘」至洗象池。",
    ['exits'] = { { "northwest", "westup" } },
    ['links'] = {
      ['northwest'] = 359,
      ['westup'] = 361
    },
    ['name'] = "接引殿",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 361,
    ['links'] = {
      ['eastdown'] = 360,
      ['southup'] = 362
    },
    ['name'] = "万行庵",
    ['npcs'] = { "静迦", "jingjia" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 362,
    ['desc'] = "这就是峨嵋山的主峰金顶了。此峰耸立大地，高入云表，秀丽而又壮美，李白赞颂它：「青冥倚天开，彩错疑画出。」登上金顶，视野豁然开朗，鸟看脚下，但见群峰涌绿叠翠，三江如丝如带；回首远眺，则见大雪山横亘天际，贡嘎山直插苍穹。",
    ['exits'] = { { "northdown", "south", "southwest" } },
    ['links'] = {
      ['northdown'] = 361,
      ['south'] = 364,
      ['southwest'] = 363
    },
    ['name'] = "金顶",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 363,
    ['links'] = {
      ['northeast'] = 362,
      ['out'] = 380,
      ['southeast'] = 364
    },
    ['name'] = "卧云庵",
    ['npcs'] = { "静玄", "jingxuan" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 364,
    ['links'] = {
      ['enter'] = 365,
      ['north'] = 362,
      ['northwest'] = 363
    },
    ['name'] = "华藏庵",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 365,
    ['links'] = {
      ['east'] = 379,
      ['kill jing xin;south'] = 367,
      ['out'] = 364,
      ['west'] = 366
    },
    ['name'] = "华藏庵正殿",
    ['npcs'] = { "香客", "xiangke" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 366,
    ['desc'] = "这里是金顶华藏庵西侧殿，是接待香客及来宾的地方。殿内摆着几张桌子，桌旁围放数把椅子。墙上悬着几幅字画，墙边一排书架，架上摆满经书。有几位进香客正在品茶养神，欣赏墙上的字画或翻阅架上的经书。还有两个二十来岁的姑娘在向一位师太打听有关出家的事。一个十来岁的小师太正在忙前忙后招待客人。南边有扇窗子。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 365,
      ['jump window'] = 3095
    },
    ['name'] = "华藏庵侧殿",
    ['npcs'] = { "文清", "wenqing", "静心", "jingxin" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 367,
    ['links'] = {
      ['east'] = 373,
      ['north'] = 365,
      ['southup'] = 371,
      ['west'] = 368
    },
    ['name'] = "华藏庵广场",
    ['npcs'] = { "静虚", "jingxu" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 368,
    ['desc'] = "这里是峨嵋华藏庵西廊。走廊往南通往禅房，东边通往广场。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 367,
      ['south'] = 369
    },
    ['name'] = "华藏庵西廊",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 369,
    ['desc'] = "这里是峨嵋华藏庵西廊。走廊往南禅房，北边通往广场。",
    ['esc'] = 368,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 368,
      ['south'] = 370
    },
    ['name'] = "华藏庵西廊",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 370,
    ['links'] = {
      ['north'] = 369,
      ['open door;south'] = 3099
    },
    ['name'] = "华藏庵禅房",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 371,
    ['links'] = {
      ['northdown'] = 367,
      ['open door;south'] = 372
    },
    ['name'] = "华藏庵大雄宝殿",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 372,
    ['links'] = {
      ['open door;north'] = 371
    },
    ['name'] = "华藏庵后殿",
    ['npcs'] = { "灭绝师太", "miejueshitai" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 373,
    ['desc'] = "这里是峨嵋华藏庵东廊。走廊往南通往斋堂，北边通往广场。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 374,
      ['west'] = 367
    },
    ['name'] = "华藏庵东廊",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 374,
    ['desc'] = "这里是峨嵋华藏庵东廊。走廊往南通往斋堂，北边通往广场。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 373,
      ['south'] = 375
    },
    ['name'] = "华藏庵东廊",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 375,
    ['items'] = { "珊瑚白菜", "shanhubaicai", "夹心荸荠", "jiaxinbiji", "菠菜粉条", "bocaifentiao", "蜜汁湘莲", "mizhixianglian" },
    ['links'] = {
      ['north'] = 374,
      ['open door;south'] = 376
    },
    ['name'] = "华藏庵斋堂",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 376,
    ['items'] = { "竹剑", "zhujian", "柳叶刀", "liuyedao" },
    ['links'] = {
      ['open door;north'] = 375,
      ['up'] = 377
    },
    ['name'] = "峨嵋储物间",
    ['npcs'] = { "静风", "jingfeng" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 377,
    ['desc'] = "这里是峨嵋派的藏经阁一楼，窗口边可见几个约三尺高的书架，里面存放著无数本书经。窗口下则放了张方形小桌，上面放了几本佛经。整间经阁看来一尘不染，似乎经常有人清理和打扫。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 376,
      ['up'] = 378
    },
    ['name'] = "藏经阁一楼",
    ['npcs'] = { "静道", "jingdao" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 378,
    ['desc'] = "这里是峨嵋派的藏经阁二楼，到处可见密密麻麻、高及顶棚的书架。经阁中央有一张大桌子，桌子的四角各放了一个蒲团 (hassock)。而书架旁则有位小师太负责掌管书经。你可以试著向她要书籍阅读。此处为峨嵋重地，一般人是不许进来的。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 377
    },
    ['name'] = "藏经阁二楼",
    ['npcs'] = { "文颖", "wenying" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 379,
    ['desc'] = "这里是金顶华藏庵东侧殿，是接待香客及来宾的地方。殿内摆着几张桌子，桌旁围放数把椅子。墙上悬着几幅字画，墙边一排书架，架上摆满经书。有几位进香客正在品茶养神，欣赏墙上的字画或翻阅架上的经书。还有两个二十来岁的姑娘在向一位师太打听有关出家的事。一个十来岁的小师太正在忙前忙后招待客人。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 365
    },
    ['name'] = "华藏庵侧殿",
    ['npcs'] = { "静和", "jinghe", "文晖", "wenhui" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 380,
    ['exits'] = { { "west", "enter" } },
    ['links'] = {
      ['enter'] = 363,
      ['west'] = 381
    },
    ['name'] = "睹光台",
    ['npcs'] = { "贝锦仪", "beijinyi" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 381,
    ['desc'] = "从卧云庵出来，这里是看日出、云海、佛光、神灯之地。台下深崖万丈，陡彻无底，云遮雾掩。极目四望，数百里外的大小雪山皆历历在目。因为这里至高至洁，至险至奇，又至美至幻，常有人在这里投身云海，舍此肉身尘世。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 380
    },
    ['name'] = "舍身崖",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 382,
    ['desc'] = "这是一片遮天蔽日的冷杉林。数人也合抱不过来的冷杉树簇在一块，棵棵枝繁叶茂，象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。看地上厚厚的枯枝烂叶，显然游客很少踏足此处。",
    ['exits'] = { { "northdown", "southeast", "southwest" } },
    ['links'] = {
      ['northdown'] = 383,
      ['southeast'] = 360,
      ['southwest'] = 359
    },
    ['name'] = "冷杉林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 383,
    ['desc'] = "这是一片遮天蔽日的冷杉林。数人也合抱不过来的冷杉树簇在一块，棵棵枝繁叶茂，象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。看地上厚厚的枯枝烂叶，显然游客很少踏足此处。",
    ['exits'] = { { "northeast", "southup", "west" } },
    ['links'] = {
      ['northeast'] = 384,
      ['southup'] = 382,
      ['west'] = 358
    },
    ['name'] = "冷杉林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 384,
    ['desc'] = "这是一片遮天蔽日的冷杉林。数人也合抱不过来的冷杉树簇在一块，棵棵枝繁叶茂，象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。看地上厚厚的枯枝烂叶，显然游客很少踏足此处。",
    ['exits'] = { { "northdown", "northwest", "southwest" } },
    ['links'] = {
      ['northdown'] = 385,
      ['northwest'] = 357,
      ['southwest'] = 383
    },
    ['name'] = "冷杉林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 385,
    ['desc'] = "这是一片遮天蔽日的冷杉林。数人也合抱不过来的冷杉树簇在一块，棵棵枝繁叶茂，象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。看地上厚厚的枯枝烂叶，显然游客很少踏足此处。",
    ['exits'] = { { "northdown", "southup", "west" } },
    ['links'] = {
      ['northdown'] = 355,
      ['southup'] = 384,
      ['west'] = 356
    },
    ['name'] = "冷杉林",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 386,
    ['esc'] = 351,
    ['links'] = {
      ['enter'] = 2045,
      ['northeast'] = 387,
      ['northwest'] = 351
    },
    ['name'] = "九老洞口",
    ['npcs'] = { "小猴子", "monkey" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 387,
    ['desc'] = "这是著名的「九十九道拐」，道路纡曲陡竖，千折百回。据说过去曾有个百余岁的疯僧至此，见一巨蟒挡路，便念咒驱蟒。但人们得知此处有巨蟒出没后，便再也无人敢碰这里的草木，并以「龙居」名之。由此东可至千佛庵，西达九老洞。",
    ['esc'] = 386,
    ['exits'] = { { "eastdown", "southwest" } },
    ['links'] = {
      ['eastdown'] = 388,
      ['southwest'] = 386
    },
    ['name'] = "九十九道拐",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 388,
    ['desc'] = "这是著名的「九十九道拐」，道路纡曲陡竖，千折百回。据说过去曾有个百余岁的疯僧至此，见一巨蟒挡路，便念咒驱蟒。但人们得知此处有巨蟒出没后，便再也无人敢碰这里的草木，并以「龙居」名之。由此东可至千佛庵，西达九老洞。",
    ['esc'] = 387,
    ['exits'] = { { "northeast", "westup" } },
    ['links'] = {
      ['northeast'] = 389,
      ['westup'] = 387
    },
    ['name'] = "九十九道拐",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 389,
    ['desc'] = "这是著名的「九十九道拐」，道路纡曲陡竖，千折百回。据说过去曾有个百余岁的疯僧至此，见一巨蟒挡路，便念咒驱蟒。但人们得知此处有巨蟒出没后，便再也无人敢碰这里的草木，并以「龙居」名之。由此东可至千佛庵，西达九老洞。",
    ['esc'] = 390,
    ['exits'] = { { "eastdown", "southwest" } },
    ['links'] = {
      ['eastdown'] = 390,
      ['southwest'] = 388
    },
    ['name'] = "九十九道拐",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 390,
    ['desc'] = "这是著名的「九十九道拐」，道路纡曲陡竖，千折百回。据说过去曾有个百余岁的疯僧至此，见一巨蟒挡路，便念咒驱蟒。但人们得知此处有巨蟒出没后，便再也无人敢碰这里的草木，并以「龙居」名之。由此东可至千佛庵，西达九老洞。",
    ['esc'] = 391,
    ['exits'] = { { "northeast", "westup" } },
    ['links'] = {
      ['northeast'] = 391,
      ['westup'] = 389
    },
    ['name'] = "九十九道拐",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 391,
    ['esc'] = 392,
    ['links'] = {
      ['enter'] = 393,
      ['north'] = 392,
      ['southwest'] = 390
    },
    ['name'] = "千佛庵",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 392,
    ['desc'] = "黑龙江栈道沿黑龙江而建。这里一山中开，两崖并立，形成一道宽仅数尺，长达几百米的深峡——白云峡。黑龙江栈道就从狭窄的白云峡中转折穿过，架设在绝壁上。走在栈道上，只觉道窄人危；俯视深涧，急流飞旋，山静而觉动；仰观头顶，天光如隙，崖开而欲合。这就是天开画图的「一线天」。栈道南通千佛庵，北至清音阁。",
    ['esc'] = 391,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 407,
      ['south'] = 391
    },
    ['name'] = "黑龙江栈道",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 393,
    ['links'] = {
      ['east'] = 395,
      ['out'] = 391,
      ['west'] = 394
    },
    ['name'] = "千佛庵大殿",
    ['npcs'] = { "静慧", "jinghui", "文音", "wenyin" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 394,
    ['desc'] = "这是一间特别安静的小屋，供峨嵋弟子疗毒用的。室内打扫得一尘不染，室中央零散的摆着几个蒲团。空气中似乎还带着一丝丝的草药味。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 393
    },
    ['name'] = "静室",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 395,
    ['desc'] = "这里是一间安静宽敞的禅房，乃是千佛庵中弟子打坐修行之所。地下整整齐齐放着许多蒲团。几位年轻师太和俗家女弟子正肃容入定。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 393
    },
    ['name'] = "禅房",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 396,
    ['desc'] = "这是一间马厩，常年供应新鲜草料。此地民风淳朴，马夫们把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净，一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 350
    },
    ['name'] = "马厩",
    ['npcs'] = { "马夫", "mafu", "黑马", "heima", "白马", "baima" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 397,
    ['links'] = {
      ['east'] = 398,
      ['out'] = 345
    },
    ['name'] = "万年庵砖殿",
    ['npcs'] = { "文方", "wenfang", "静空", "jingkong" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 398,
    ['desc'] = "这里是一间安静宽敞的禅房，乃是庵中弟子打坐修行之所。地下整整齐齐地放着许多蒲团。几位年轻师太和俗家女弟子正肃容入定。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 397
    },
    ['name'] = "禅房",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 399,
    ['links'] = {
      ['enter'] = 400,
      ['north'] = 341
    },
    ['name'] = "福寿庵",
    ['npcs'] = { "男弟子", "nandizi", "静真", "jingzhen" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 400,
    ['links'] = {
      ['east'] = 402,
      ['out'] = 399
    },
    ['name'] = "灵文阁",
    ['npcs'] = { "静照", "jingzhao", "小猴子", "monkey" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 401,
    ['links'] = {
      ['east'] = 400
    },
    ['name'] = "福寿庵斋堂",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 402,
    ['desc'] = "这里是一间安静宽敞的禅房，乃是福寿庵中弟子打坐修行之所。地下整整齐齐地放着许多蒲团。几位年轻师太和俗家女弟子正肃容入定。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 400
    },
    ['name'] = "禅房",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 403,
    ['desc'] = "这是归云阁边的玉女峰，峰顶有一个四尺见方的小池，深亦四尺，四季不枯，传为天女沐浴之器。古时州刺史冯楫，曾在此结茅而居，发奋诵读《华严经》，不食人间烟火，于是玉女下凡，为他馈赠食物。",
    ['exits'] = { { "northdown" } },
    ['links'] = {
      ['northdown'] = 339
    },
    ['name'] = "玉女峰",
    ['npcs'] = { "方碧琳", "fangbilin" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 404,
    ['links'] = {
      ['north'] = 406,
      ['out'] = 332,
      ['west'] = 405
    },
    ['name'] = "大雄殿",
    ['npcs'] = { "香客", "xiangke" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 405,
    ['links'] = {
      ['east'] = 404
    },
    ['name'] = "报国寺禅房",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 406,
    ['items'] = { "道明", "daoming", "《大般涅磐经》", "jingshu", "《楞严经》", "jingshu" },
    ['links'] = {
      ['south'] = 404
    },
    ['name'] = "藏经楼",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 407,
    ['desc'] = "黑龙江栈道沿黑龙江而建。这里一山中开，两崖并立，形成一道宽仅数尺，长达几百米的深峡——白云峡。黑龙江栈道就从狭窄的白云峡中转折穿过，架设在绝壁上。走在栈道上，只觉道窄人危；俯视深涧，急流飞旋，山静而觉动；仰观头顶，天光如隙，崖开而欲合。这就是天开画图的「一线天」。栈道南通千佛庵，北至清音阁。",
    ['esc'] = 343,
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 343,
      ['south'] = 392
    },
    ['name'] = "黑龙江栈道",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 408,
    ['desc'] = "这里是大理境内，你走在一条黄土大路上，行人多是本地的摆夷族人。也间或有些中原打扮的人事走动，此路北面通向官道，向西北有路通往大理城的南门，东行可达广东佛山。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 143,
      ['southeast'] = 92
    },
    ['name'] = "黄土路",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 409,
    ['links'] = {
      ['eastdown'] = 647,
      ['westup'] = 410
    },
    ['name'] = "大雪山口",
    ['npcs'] = { "秃鹰", "condor" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 410,
    ['desc'] = "这儿遍地冰雪，你眼前白皑皑的一片。从东边爬上来的，心跳开始加速。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 409,
      ['southup'] = 411
    },
    ['name'] = "大雪山",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 411,
    ['desc'] = "冰天雪地，寒风刺骨。不是内力高深的人，已然经受不住了。",
    ['exits'] = { { "northdown", "westup" } },
    ['links'] = {
      ['northdown'] = 410,
      ['westup'] = 412
    },
    ['name'] = "大雪山",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 412,
    ['desc'] = "群山环绕，四周积雪终年不化。南边不远处有一个山谷。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 411,
      ['go1984'] = 1984,
      ['southup'] = 413
    },
    ['name'] = "大雪山",
    ['npcs'] = { "采药人", "caiyaoren" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 413,
    ['links'] = {
      ['northdown'] = 412,
      ['southup'] = 414
    },
    ['name'] = "谷口",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 414,
    ['desc'] = "山谷里遍地积雪，四周都是峭壁。只北面有一个出口，东面似乎有个山洞。",
    ['exits'] = { { "east", "northdown" } },
    ['links'] = {
      ['east'] = 415,
      ['northdown'] = 413
    },
    ['name'] = "大雪山山谷",
    ['npcs'] = { "胜谛", "shengdi" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 415,
    ['desc'] = "山谷里积雪被拢成几个雪堆，这里时常有人扫除积雪。你前面的峭壁下隐隐约约有一个山洞。",
    ['exits'] = { { "enter", "west" } },
    ['links'] = {
      ['enter'] = 416,
      ['west'] = 414
    },
    ['name'] = "洞口",
    ['npcs'] = { "宝象", "baoxiang" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 416,
    ['desc'] = "这是一个小小的山洞，血刀老祖的藏身之地。由於此地比较隐秘，仇家很难寻到这来。洞底有一张供桌，上面供了什麽东西，你看不清。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 415
    },
    ['name'] = "洞口",
    ['npcs'] = { "血刀老祖", "xuedaolaozu", "小喇嘛", "xiaolama" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 417,
    ['desc'] = "你走在一山路上，四周有一座座小山丘。能遥望见西南方大雪山的北麓。山前隐隐约约象是有一座寺院。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 944,
      ['westup'] = 418
    },
    ['name'] = "山路",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 418,
    ['links'] = {
      ['eastdown'] = 417,
      ['south'] = 419
    },
    ['name'] = "大雪山北麓",
    ['npcs'] = { "花铁干", "huatiegan" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 419,
    ['links'] = {
      ['north'] = 418,
      ['westup'] = 420
    },
    ['name'] = "大雪山山路",
    ['npcs'] = { "陆天抒", "lutianshu", "秃鹰", "condor" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 420,
    ['desc'] = "这里是大轮寺的山门，门前是络绎不绝的进香朝圣的信徒，有的甚至来自乌丝藏西南的波斯。山门前站了几个手持法器的葛伦布在维持秩序，东方是一条青石板铺成的山路。",
    ['exits'] = { { "eastdown", "north" } },
    ['links'] = {
      ['eastdown'] = 419,
      ['kill ge lunbu;north'] = 421
    },
    ['name'] = "山门",
    ['npcs'] = { "进香客", "jinxiangke", "葛伦布", "gelunbu" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 421,
    ['desc'] = "这里是院前的大广场，是举行全寺大型活动的场所，每年一度的辩经大会就在这里举办。北面是前院，向南是山门。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 422,
      ['south'] = 420
    },
    ['name'] = "大广场",
    ['npcs'] = { "昌齐大喇嘛", "changqilama", "葛伦布", "gelunbu" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 422,
    ['desc'] = "前院面阔七间，正中供逢着松赞干不像。这里是观看大活佛主持法会和观看法舞之地。前院四周立有大型明柱一百四十根，上面尽是彩绘佛传故事图。北面正上方是孔雀殿，东西各有一座宝塔，南方是大广场。",
    ['exits'] = { { "east", "north", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 443,
      ['north'] = 425,
      ['northup'] = 424,
      ['south'] = 421,
      ['west'] = 423
    },
    ['name'] = "前院",
    ['npcs'] = { "法坛", "fatan", "葛伦布", "gelunbu" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 423,
    ['items'] = { "法轮", "falun" },
    ['links'] = {
      ['east'] = 422
    },
    ['name'] = "菩提塔",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 424,
    ['links'] = {
      ['southdown'] = 422
    },
    ['name'] = "孔雀殿",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 425,
    ['links'] = {
      ['east'] = 442,
      ['north'] = 430,
      ['northup'] = 439,
      ['south'] = 422,
      ['west'] = 426
    },
    ['name'] = "演武场",
    ['npcs'] = { "法坛", "fatan", "葛伦布", "gelunbu" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 426,
    ['items'] = { "《六字神咒经》", "fojing" },
    ['links'] = {
      ['east'] = 425,
      ['north'] = 427
    },
    ['name'] = "经堂",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 427,
    ['desc'] = "这里是一般僧侣居住的地方，一律为木构平顶小屋组成的小院。僧侣大多集中在一处。小院内洁净朴素，清静幽雅。小院之间有小巷相通，每座僧舍通常有三、五僧侣。北面是时伦院。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 430,
      ['north'] = 428,
      ['south'] = 426
    },
    ['name'] = "僧舍",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 428,
    ['esc'] = 429,
    ['items'] = { "法铃", "faling", "法杵", "fachu", "法轮", "falun" },
    ['links'] = {
      ['east'] = 429,
      ['south'] = 427
    },
    ['name'] = "时伦院",
    ['npcs'] = { "灵智上人", "lingzhishangren" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 429,
    ['links'] = {
      ['north'] = 433,
      ['south'] = 430,
      ['west'] = 428
    },
    ['name'] = "金刚院",
    ['npcs'] = { "萨木活佛", "samuhuofo" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 430,
    ['desc'] = "你走在一条走廊上，从东边飘来一股酥油的香味，北边是一座楼阁。",
    ['esc'] = 425,
    ['exits'] = { { "east", "north", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 432,
      ['north'] = 429,
      ['northup'] = 431,
      ['south'] = 425,
      ['west'] = 427
    },
    ['name'] = "走廊",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 431,
    ['links'] = {
      ['southdown'] = 430
    },
    ['name'] = "红殿",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 432,
    ['desc'] = "这里是供应全寺膳食的所在，几个油光满面的喇嘛正在忙碌，旁边有几个附近请来帮手的居民。",
    ['exits'] = { { "west" } },
    ['items'] = { "酥油茶", "tea" },
    ['links'] = {
      ['west'] = 430
    },
    ['name'] = "厨房",
    ['npcs'] = { "小喇嘛", "xiaolama" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 433,
    ['desc'] = "这里是后院，墙边上放着一个鸠摩智从少林寺偷来研习少林武功用的木人。北面是活佛居住的昂欠楼，西边是天龙殿，南面是金刚院。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 437,
      ['north'] = 435,
      ['south'] = 429,
      ['west'] = 434
    },
    ['name'] = "后院",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 434,
    ['links'] = {
      ['east'] = 433
    },
    ['name'] = "天龙殿",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 435,
    ['links'] = {
      ['south'] = 433,
      ['up'] = 436
    },
    ['name'] = "昂欠一楼",
    ['npcs'] = { "嘉木活佛", "jiamuhuofo" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 436,
    ['links'] = {
      ['down'] = 435
    },
    ['name'] = "昂欠二楼",
    ['npcs'] = { "鸠摩智", "jiumozhi", "鸠摩智", "jiumozhi" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 437,
    ['desc'] = "这里是后院，东边墙脚下有一口水井，南面是拉章别院。",
    ['exits'] = { { "south", "west" } },
    ['items'] = { "法轮", "falun" },
    ['links'] = {
      ['south'] = 438,
      ['west'] = 433
    },
    ['name'] = "后院",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 438,
    ['links'] = {
      ['north'] = 437
    },
    ['name'] = "拉章别院",
    ['npcs'] = { "拉章活佛", "lazhanghuofo" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 439,
    ['links'] = {
      ['north'] = 440,
      ['southdown'] = 425
    },
    ['name'] = "度母殿",
    ['npcs'] = { "遍照雪海", "tonggang", "值日喇嘛", "zhirilama" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 440,
    ['desc'] = "一条略显阴暗的长廊，长廊一侧是一溜排开的转经轮，另一侧顺序点着一排酥油灯。昏黄的灯光在影子里摇弋，发出温暖的香气，几个喇嘛来回逡迅着往灯里加着酥油，再往北走就是大殿了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['kill jielv seng;north'] = 441,
      ['south'] = 439
    },
    ['name'] = "长廊",
    ['npcs'] = { "戒律僧", "jielvseng" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 441,
    ['desc'] = "大殿内光线昏暗，烟雾缭绕，隐约可见华丽的柱子上，横梁上，佛像上都积了厚厚一层酥油。许多喇嘛和信徒们对着大大小小的佛像叩拜，祈祷，添酥油。殿内供奉的释迦牟尼像相传是文成公主下嫁时带来的，由于年久失修，像上的金漆以剥脱了许多，斑斑驳驳的。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 440
    },
    ['name'] = "大殿",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 442,
    ['items'] = { "《金光明经》", "fojing" },
    ['links'] = {
      ['west'] = 425
    },
    ['name'] = "诵经堂",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 443,
    ['links'] = {
      ['west'] = 422
    },
    ['name'] = "舍利宝塔",
    ['npcs'] = { "进香客", "jinxiangke", "酥油灯", "lamp" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 444,
    ['links'] = {
      ['east'] = 598,
      ['out'] = 445
    },
    ['name'] = "烈火旗大厅",
    ['npcs'] = { "辛然", "xinran", "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 445,
    ['desc'] = "众多明教弟子于此经过，成群结队，喧哗亦大。左边是一片密松林，不时传来一阵阵猿啼。右边是悬崖陡壁，万一失足，无人能救。",
    ['exits'] = { { "enter", "southdown", "west" } },
    ['links'] = {
      ['enter'] = 444,
      ['southdown'] = 451,
      ['west'] = 446
    },
    ['name'] = "山路",
    ['npcs'] = { "明教弟子", "mingjiaodizi", "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 446,
    ['links'] = {
      ['east'] = 445,
      ['north'] = 447
    },
    ['name'] = "密松林",
    ['npcs'] = { "松树", "pine" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 447,
    ['desc'] = "此处野草丛杂，道路难辨，四周被高大密集的松树林包围着。仔细听听，似乎有轰隆轰隆的响声从林中传来。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 448,
      ['south'] = 446
    },
    ['name'] = "林中小路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 448,
    ['links'] = {
      ['north'] = 449,
      ['southwest'] = 447
    },
    ['name'] = "密林深处",
    ['npcs'] = { "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 449,
    ['links'] = {
      ['north'] = 450,
      ['south'] = 448
    },
    ['name'] = "巨木旗广场",
    ['npcs'] = { "闻苍松", "wencangsong" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 450,
    ['desc'] = "林深处，参天巨松结根盘骨，错干攀枝，偶有几线光亮渗进，更显万般豪姿雄态。不远处，时时传来声声巨木旗弟子们昂扬的号令，又使这古老的密林不怒自威。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 449
    },
    ['name'] = "密林",
    ['npcs'] = { "松树", "pine" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 451,
    ['links'] = {
      ['northup'] = 445,
      ['southdown'] = 452
    },
    ['name'] = "神火峰",
    ['npcs'] = { "周颠", "zhoudian" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 452,
    ['desc'] = "地上长满了嫩草，不远处有一群山羊正在吃草。北面有一凸峰，因山石本为赤色，日暮时分，特别醒目。山樵们称其为神火峰。",
    ['exits'] = { { "eastdown", "northup", "southwest" } },
    ['links'] = {
      ['eastdown'] = 591,
      ['northup'] = 451,
      ['southwest'] = 453
    },
    ['name'] = "山岗",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 453,
    ['links'] = {
      ['northeast'] = 452,
      ['southeast'] = 454
    },
    ['name'] = "小山崖",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 454,
    ['desc'] = "几只蜜蜂在匆匆得忙碌着，给这小小的山路增添了几分生机。清晨的阳光撒来，草上的水珠散射出绚丽的生命。偶有一只野兔蹿过，在草上留下淡淡的记痕。",
    ['exits'] = { { "east", "northwest", "southdown" } },
    ['links'] = {
      ['east'] = 587,
      ['northwest'] = 453,
      ['southdown'] = 455
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 455,
    ['desc'] = "这是一条又深又长的甬道。每隔三丈处，便点着一个火把，将甬道照得亮如白昼。两边的墙壁上刻着些不知名的图案，似鬼似魔，似神似兽。当年明教流转中土时，其弟子为开凿此甬道，不知历经了多少岁月。",
    ['exits'] = { { "northup", "northwest", "south", "west" } },
    ['links'] = {
      ['northup'] = 454,
      ['northwest'] = 556,
      ['south'] = 542,
      ['west'] = 456
    },
    ['name'] = "甬道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 456,
    ['desc'] = "这是一条又深又长的甬道。每隔三丈处，便点着一个火把，将甬道照得亮如白昼。两边的墙壁上刻着些不知名的图案，似鬼似魔，似神似兽。当年明教流转中土时，其弟子为开凿此甬道，不知历经了多少岁月。",
    ['exits'] = { { "east", "northeast", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 455,
      ['northeast'] = 556,
      ['northup'] = 543,
      ['south'] = 470,
      ['west'] = 457
    },
    ['name'] = "甬道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 457,
    ['desc'] = "这是一条弯弯曲曲的小山路，两边种满了绿竹，路边偶而开着几朵喇叭花。绿竹挡住两边昆仑山的美景，透过竹林，只能隐隐看到被云雾环绕的山峰。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 456,
      ['west'] = 458
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 458,
    ['desc'] = "小径以青石铺成，虽无人清扫，然山间多风，亦显干净。两边碧柏成阴，翠松为林，树下长满各色野花，蝴蝶纷飞，林鸟时临。",
    ['exits'] = { { "east", "northwest", "southdown" } },
    ['links'] = {
      ['east'] = 457,
      ['northwest'] = 463,
      ['southdown'] = 459
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 459,
    ['links'] = {
      ['northup'] = 458,
      ['southeast'] = 462,
      ['southwest'] = 460
    },
    ['name'] = "小山脚",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 460,
    ['links'] = {
      ['northeast'] = 459,
      ['west'] = 461
    },
    ['name'] = "山泉",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 461,
    ['links'] = {
      ['east'] = 460
    },
    ['name'] = "碧水寒潭",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 462,
    ['desc'] = "此处松林极为茂密，阳光被松枝遮住，甚是昏暗，看来已没有道路了。",
    ['exits'] = { { "northwest" } },
    ['links'] = {
      ['northwest'] = 459
    },
    ['name'] = "松林",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 463,
    ['links'] = {
      ['northwest'] = 464,
      ['southeast'] = 458
    },
    ['name'] = "青云峰",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 464,
    ['links'] = {
      ['north'] = 465,
      ['southeast'] = 463
    },
    ['name'] = "洪山亭",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 465,
    ['desc'] = "此处乃是明教洪水旗校场。场地甚大，四角上各竖一面镶边大旗，迎风忽忽作响。东西两侧摆着几个木架，除十八般兵器之外，更有些喷筒，供洪水旗弟子们操练阵法之用。",
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['enter'] = 466,
      ['south'] = 464
    },
    ['name'] = "校场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 466,
    ['links'] = {
      ['north'] = 467,
      ['out'] = 465
    },
    ['name'] = "洪水旗大厅",
    ['npcs'] = { "唐洋", "tangyang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 467,
    ['desc'] = "这是一条静悄悄的走廊，偶尔看见几名洪水旗弟子匆忙地穿行此地。从这里向北便是洪水旗的后堂，东边隐有阵阵寒气逼来。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 469,
      ['north'] = 468,
      ['south'] = 466
    },
    ['name'] = "走廊",
    ['npcs'] = { "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 468,
    ['desc'] = "粉白的四壁上悬挂着几幅泼墨山水。西墙下一红木帐床。床与南窗之间的角落里置有一盆悬崖菊，虽不到花季，但在这山阴处，也已结满了骨蕾，倍着几朵耐不住寂寞的花瓣，喧哗着秋的来临。房中间摆放着红木八仙桌，不知为谁准备的一桌酒菜，还散着热气。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 467
    },
    ['name'] = "后堂",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 469,
    ['links'] = {
      ['west'] = 467
    },
    ['name'] = "藏水室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 470,
    ['desc'] = "这是一条长长的青石阶，两旁站着几个明教护卫，每人的左袖上都绣有一血红的火焰。在石阶的尽头，耸立着两个高十丈的箭楼。如有外人闯进这里，箭楼上的弓箭手将会发动攻击。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north'] = 456,
      ['southeast'] = 471
    },
    ['name'] = "石阶",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 471,
    ['links'] = {
      ['northeast'] = 542,
      ['northwest'] = 470,
      ['southdown'] = 472
    },
    ['name'] = "山门通道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 472,
    ['links'] = {
      ['northup'] = 471,
      ['south'] = 473
    },
    ['name'] = "明教山门",
    ['npcs'] = { "明教弟子", "mingjiaodizi", "明教守卫", "shouwei" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 473,
    ['links'] = {
      ['north'] = 472,
      ['southdown'] = 474
    },
    ['name'] = "光明顶山口",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 474,
    ['desc'] = "只见此处道路崎岖，地势险峻，一处处关隘均有铁闸石门。北面即是光明顶的山口。左右都有山间的岔道，不知通向何方。",
    ['exits'] = { { "eastup", "northup", "southdown", "westup" } },
    ['links'] = {
      ['eastup'] = 540,
      ['northup'] = 473,
      ['southdown'] = 478,
      ['westup'] = 475
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 475,
    ['desc'] = "山间的道路崎岖不平，走来煞是费力。这里仍然是明教的地盘。偶尔可以看见巡视的明教人众。向西望去，是一片半黄半绿的树林。",
    ['exits'] = { { "eastdown", "west" } },
    ['links'] = {
      ['eastdown'] = 474,
      ['west'] = 476
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 476,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。树上有个牌子(paizi)。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 475,
      ['west'] = 477
    },
    ['name'] = "树林",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 477,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['esc'] = 476,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 476,
      ['west'] = 477
    },
    ['name'] = "树林",
    ['npcs'] = { "秃鹰", "eagle" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 478,
    ['desc'] = "只见此处道路崎岖，地势险峻，一处处关隘均有铁闸石门。再向北就是明教的光明顶了。四周长草掩映，西风猎猎。一片苍凉的西域风光。",
    ['exits'] = { { "northup", "southeast" } },
    ['links'] = {
      ['northup'] = 474,
      ['southeast'] = 479
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 479,
    ['desc'] = "只见此处道路崎岖，地势险峻，一处处关隘均有铁闸石门。西北方就是明教的光明顶了。明教在此虽无甚多埋伏，但来攻者却也不易迅速奄至。加之明教名头甚响，来袭敌人心存忌惮，未敢贸然深入。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 478,
      ['southeast'] = 480
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 480,
    ['links'] = {
      ['eastdown'] = 496,
      ['northwest'] = 479,
      ['southdown'] = 481
    },
    ['name'] = "巴达克山",
    ['npcs'] = { "狼", "lang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 481,
    ['links'] = {
      ['northup'] = 480,
      ['southdown'] = 486,
      ['westdown'] = 482
    },
    ['name'] = "星子山",
    ['npcs'] = { "狼", "lang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 482,
    ['links'] = {
      ['eastup'] = 481,
      ['west'] = 483
    },
    ['name'] = "新开泉",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 483,
    ['links'] = {
      ['east'] = 482,
      ['northup'] = 538,
      ['southup'] = 484
    },
    ['name'] = "榆树泉",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 484,
    ['links'] = {
      ['northdown'] = 483,
      ['southeast'] = 485
    },
    ['name'] = "倚南山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 485,
    ['links'] = {
      ['eastdown'] = 486,
      ['northwest'] = 484
    },
    ['name'] = "兜衔山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 486,
    ['links'] = {
      ['northeast'] = 487,
      ['northup'] = 481,
      ['westup'] = 485
    },
    ['name'] = "龙泉谷",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 487,
    ['links'] = {
      ['northeast'] = 488,
      ['southwest'] = 486
    },
    ['name'] = "清水沟",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 488,
    ['links'] = {
      ['eastdown'] = 492,
      ['southdown'] = 489,
      ['southwest'] = 487
    },
    ['name'] = "大青山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 489,
    ['links'] = {
      ['northup'] = 488,
      ['southdown'] = 490
    },
    ['name'] = "积石山",
    ['npcs'] = { "老虎", "laohu" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 490,
    ['links'] = {
      ['eastup'] = 491,
      ['northup'] = 489,
      ['westdown'] = 2861
    },
    ['name'] = "陵伽山",
    ['npcs'] = { "老虎", "laohu" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 491,
    ['esc'] = 490,
    ['items'] = { "硝磺石", "xiaohuangshi" },
    ['links'] = {
      ['kneel'] = 3144,
      ['westdown'] = 490
    },
    ['name'] = "紫山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 492,
    ['links'] = {
      ['north'] = 493,
      ['westup'] = 488
    },
    ['name'] = "绿玉河",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 493,
    ['links'] = {
      ['east'] = 536,
      ['north'] = 494,
      ['south'] = 492
    },
    ['name'] = "燕然渡",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 494,
    ['links'] = {
      ['south'] = 493,
      ['westup'] = 495
    },
    ['name'] = "通天河",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 495,
    ['links'] = {
      ['eastdown'] = 494,
      ['northdown'] = 497,
      ['southdown'] = 496
    },
    ['name'] = "末南山",
    ['npcs'] = { "狼", "lang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 496,
    ['links'] = {
      ['northup'] = 495,
      ['westup'] = 480
    },
    ['name'] = "白龙堆",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 497,
    ['links'] = {
      ['north'] = 498,
      ['southup'] = 495
    },
    ['name'] = "土山台",
    ['npcs'] = { "狼", "lang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 498,
    ['desc'] = "这里是汉代人为修建的一条山道，据说此道修成后，每逢月朗星稀之夜，整条道便闪出银色光泽，故而得名。年深日久，此道破损了不少，不过仍然平坦易行。东边却有一条新修的栈道，绵绵通入山里。远远看去，似乎有一间佛寺，矗立在不远的东方。",
    ['exits'] = { { "east", "northup", "south", "westup" } },
    ['links'] = {
      ['east'] = 501,
      ['northup'] = 500,
      ['south'] = 497,
      ['westup'] = 499
    },
    ['name'] = "银山道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 499,
    ['links'] = {
      ['eastdown'] = 498
    },
    ['name'] = "极葱岭",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 500,
    ['esc'] = 498,
    ['links'] = {
      ['north'] = 1978,
      ['southdown'] = 498
    },
    ['name'] = "汉哭山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 501,
    ['desc'] = "这是一条蜿蜒的山路。相较於银山一带的栈道，此地仍看得出斧凿痕迹，应当是修成不久的新路。从堆在路旁的木料中，看得出来似乎有人常常在修补这个栈道。或许是因为常有行人来往出入，地面看来颇为光滑。栈道绵绵地通往东方，远远看去似乎有一间佛寺，矗立在不远的地方。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 502,
      ['west'] = 498
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 502,
    ['desc'] = "这是一条蜿蜒的山路。相较於银山一带的栈道，此地仍看得出斧凿痕迹，应当是修成不久的新路。从堆在路旁的木料中，看得出来似乎有人常常在修补这个栈道。或许是因为常有行人来往出入，地面看来颇为光滑。栈道绵绵地通往东北方，远远看去似乎有一间佛寺，矗立在不远的地方。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 503,
      ['west'] = 501
    },
    ['name'] = "山路",
    ['npcs'] = { "小贩", "xiaofan" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 503,
    ['desc'] = "只见一座由纯白花岗石所建成的宏伟山门，矗立在眼前。一条不甚宽，由青石所筑成的山道，缓缓而上，似乎透入了云雾之间。四周的地面皆以西域出产的上等大理石所铺成，隐然透出一股肃穆森然的气息。山门上方的匾额上，龙飞凤舞地写著四个大字『西域少林』。",
    ['exits'] = { { "eastup", "southwest" } },
    ['links'] = {
      ['eastup'] = 504,
      ['southwest'] = 502
    },
    ['name'] = "山门",
    ['npcs'] = { "知客僧人", "zhikeseng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 504,
    ['desc'] = "青石的山道缓缓而上，在它的顶端便是西域少林寺的大校场。这里的地面全由整块的大片青石所直接雕塑而成，而且似乎完工不久，还光可鉴人。校场似乎常常有人在整理，所以青石之间的细缝中，看不到杂草的痕迹。校场上面摆著几个沙袋(shadai)，另外有几个木头人(mutouren)立在一旁。有几个僧人正在校场上习练拳法和掌法，看来虎虎生风。",
    ['exits'] = { { "east", "north", "south", "westdown" } },
    ['links'] = {
      ['east'] = 509,
      ['north'] = 507,
      ['south'] = 505,
      ['westdown'] = 503
    },
    ['name'] = "大校场",
    ['npcs'] = { "卫天望", "weitianwang", "方天劳", "fangtianlao", "潘天耕", "pantianwang" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 505,
    ['desc'] = "这里是大校场南端的一个练武场。地上改以青砖铺成，四周并有几个僧人在一旁练武。向南望去，另有一进房宅，上面写著『兵器库』几个大字。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 504,
      ['south'] = 506
    },
    ['name'] = "练武场",
    ['npcs'] = { "武僧", "wuseng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 506,
    ['desc'] = "这里是练武场南方的兵器库，屋内两旁放了两个兵器架，上面摆著一些常见的兵器。",
    ['exits'] = { { "north" } },
    ['items'] = { "长剑", "changjian", "长鞭", "changbian", "齐眉棍", "qimeigun", "木刀", "mudao", "禅杖", "chanzhang" },
    ['links'] = {
      ['north'] = 505
    },
    ['name'] = "兵器库",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 507,
    ['desc'] = "这里是大校场北端的一个练武场。地上改以青砖铺成，四周并有几个僧人在一旁练武。向北望去，另有一进房宅，上面写著『兵器库』几个大字。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 508,
      ['south'] = 504
    },
    ['name'] = "练武场",
    ['npcs'] = { "武僧", "wuseng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 508,
    ['desc'] = "这里是练武场北方的兵器库，屋内两旁放了两个兵器架，上面摆著一些常见的兵器。",
    ['exits'] = { { "south" } },
    ['items'] = { "长剑", "changjian", "长鞭", "changbian", "齐眉棍", "qimeigun", "木刀", "mudao", "禅杖", "chanzhang" },
    ['links'] = {
      ['south'] = 507
    },
    ['name'] = "兵器库",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 509,
    ['desc'] = "这里是西域少林寺的正殿『大雄宝殿』。正中供奉著三宝如来，左右各是迦叶及目健莲两大弟子，而被摆放再配祀位置上的分别是文殊、普贤菩萨。一群青衣小沙弥们正在佛像前的地上诵经，木鱼和其他法器的声音此起彼落。缕缕香烟与梵唱交错在一起，仰视佛祖拈花浅笑的面容，令人顿时生起几分脱俗之感。大殿上也有不少从各地来此的进香客正虔诚的膜拜著。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 512,
      ['north'] = 511,
      ['south'] = 510,
      ['west'] = 504
    },
    ['name'] = "大雄宝殿",
    ['npcs'] = { "进香客", "jinxiangke", "小沙弥", "shami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 510,
    ['desc'] = "这里是西域少林寺的南配殿『地藏殿』。正中供奉著地狱不空，誓不成佛的地藏王菩萨金身。金身两旁乃是信众为祈求先祖以及历劫怨亲，能够早日往生西方极乐世界所书写的消灾牌位。金身前的香炉中，正有一股檀香冉冉而上。不少进香客正从大殿那头的走廊进进出出著。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 509
    },
    ['name'] = "地藏殿",
    ['npcs'] = { "进香客", "jinxiangke", "小沙弥", "shami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 511,
    ['links'] = {
      ['south'] = 509
    },
    ['name'] = "观音殿",
    ['npcs'] = { "进香客", "jinxiangke", "小沙弥", "shami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 512,
    ['desc'] = "这里是西域少林寺的后殿。正中央有一个雕工精细的青铜大香炉(lu)，乃是专门奉献香火给护法龙天所用。一旁则有两个供桌，似乎是给法会期间，来寺拜佛的信众供奉之用。两侧的回廊上，雕梁画栋，壁上画有天王及天女像，栩栩如生。进香客络绎不绝，出出入入於精进堂和客堂之间。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 523,
      ['north'] = 519,
      ['south'] = 513,
      ['west'] = 509
    },
    ['name'] = "后殿",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 513,
    ['links'] = {
      ['north'] = 512,
      ['south'] = 514
    },
    ['name'] = "客堂",
    ['npcs'] = { "监寺", "jiansi", "知宾僧人", "zhibinseng", "照客僧人", "zhaokeseng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 514,
    ['desc'] = "这里是西域少林寺的斋堂，合寺僧众以及来寺参访的信众都是在这儿用斋。左右两边三个厢房加起来，一共有大约百来张木桌，足以供应数百人同时进膳。几位行堂的小沙弥正忙著进进出出於厨房与斋堂之间。正中的供台上，供奉著当来下生弥勒尊佛，金身之前，摆著几碗供奉的斋菜。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 518,
      ['north'] = 513,
      ['south'] = 516,
      ['west'] = 515
    },
    ['name'] = "斋堂",
    ['npcs'] = { "进香客", "jinxiangke", "行堂沙弥", "xingtangshami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 515,
    ['desc'] = "这里是西域少林寺的斋堂的左进，合寺僧众以及来寺参访的信众都是在这儿用斋。两边三个厢房加起来，一共有大约百来张木桌，足以供应数百人同时进膳。几位行堂的小沙弥正忙著进进出出於厨房与斋堂之间。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 514
    },
    ['name'] = "斋堂",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 516,
    ['desc'] = "一进到这儿，便觉得香味扑鼻。放眼望去，靠墙的那一排大灶同时厨烟弥漫，一群烧饭僧正忙著生火烧饭。另外有好几个火工头陀正忙著从后面的小门进进出出，替大灶加添柴火。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 517,
      ['north'] = 514
    },
    ['name'] = "厨房",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 517,
    ['desc'] = "这里堆积著好几十担的柴火，好几个火工头陀正忙著整理附近居民挑来卖的柴火，然后挑到前面的厨房去。几个香积僧人正忙著和居民们结算柴钱。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 516
    },
    ['name'] = "柴房",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 518,
    ['desc'] = "这里是西域少林寺的斋堂的右进，合寺僧众以及来寺参访的信众都是在这儿用斋。两边三个厢房加起来，一共有大约百来张木桌，足以供应数百人同时进膳。几位行堂的小沙弥正忙著进进出出於厨房与斋堂之间。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 514
    },
    ['name'] = "斋堂",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 519,
    ['links'] = {
      ['north'] = 520,
      ['south'] = 512
    },
    ['name'] = "精进堂",
    ['npcs'] = { "僧人", "sengren", "进香客", "jinxiangke" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 520,
    ['desc'] = "这是一条长长的回廊，通往合寺僧众平日念佛的念佛堂以及藏经阁。两旁的墙上，用油画画著许多佛教经典故事。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 522,
      ['north'] = 521,
      ['south'] = 519
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 521,
    ['desc'] = "此地乃是西域少林寺收藏各类典籍的藏经阁，屋内东西两边各有一个大书架。东首书架(east_jia)按门别类的供奉著禅宗经典和梵文佛经。西首的书架(west_jia)上，则是零零落落地摆放著少林派的武籍。不过这些书籍凌凌乱乱的摆在书架上，你可能得找(search)一下，才能找到你想要的书。几个小沙弥正在藏经阁首座的指点下，整理书物。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 520
    },
    ['name'] = "藏经阁",
    ['npcs'] = { "藏经阁首座", "cangjinggeshouzuo", "小沙弥", "shami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 522,
    ['links'] = {
      ['west'] = 520
    },
    ['name'] = "念佛堂",
    ['npcs'] = { "僧人", "sengren", "小沙弥", "shami" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 523,
    ['desc'] = "此地就是西域少林寺的戒律院，一走进来便可感到四周传来的阵阵压力。整间殿堂内只有一张给戒律院首座的椅子。几个戒律院执法僧人肃穆地站在一旁。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 526,
      ['north'] = 525,
      ['south'] = 524,
      ['west'] = 512
    },
    ['name'] = "戒律院",
    ['npcs'] = { "戒律院首座", "jieluyuanshouzuo" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 524,
    ['desc'] = "这是座落於戒律院南方一间小屋子，整间屋子没有隔间，也不见任何摆设。由於除了进来的那扇门外，一个窗户也没有，所以整间屋子看来是黑漆漆地，伸手不见五指。放眼看去，仅有几个黄铜烛台立在四周的墙边，另外有一个蒲团放在屋内中心的地上。烛台上的灯火(fire)忽明忽暗，似乎随时都会熄灭。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 523
    },
    ['name'] = "禅修室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 525,
    ['desc'] = "这是座落於戒律院南方一间小屋子，整间屋子没有隔间，也不见任何摆设。由於除了进来的那扇门外，一个窗户也没有，所以整间屋子看来是黑漆漆地，伸手不见五指。放眼看去，仅有几个黄铜烛台立在四周的墙边，另外有一个蒲团放在屋内中心的地上。烛台上的灯火(fire)忽明忽暗，似乎随时都会熄灭。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 523
    },
    ['name'] = "禅修室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 526,
    ['desc'] = "此地就是西域少林寺的方丈楼，屋檐及砖瓦间虽不见豪华雕设，但却隐隐有股庄重沉稳之感。放眼看去，屋内陈设甚是简单，完全呈现了禅宗『本来无一物，何处惹尘埃』的宗旨。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 533,
      ['south'] = 527,
      ['west'] = 523
    },
    ['name'] = "方丈楼",
    ['npcs'] = { "苦慧大师", "kuhuidashi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 527,
    ['desc'] = "这是一条长长的回廊，通往寺院后进的禅房。两旁的墙上，用油画画著许多佛教经典故事。北方则通往方丈楼。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 530,
      ['north'] = 526,
      ['south'] = 528
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 528,
    ['desc'] = "这是一条长长的回廊，通往寺院后进的禅房。两旁的墙上，用油画画著许多佛教经典故事。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 529,
      ['north'] = 527
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 529,
    ['links'] = {
      ['north'] = 530,
      ['west'] = 528
    },
    ['name'] = "大势寮",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 530,
    ['links'] = {
      ['north'] = 531,
      ['south'] = 529,
      ['west'] = 527
    },
    ['name'] = "大悲寮",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 531,
    ['links'] = {
      ['north'] = 532,
      ['south'] = 530
    },
    ['name'] = "大愿寮",
    ['npcs'] = { "行寮僧人", "xingliaoseng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 532,
    ['links'] = {
      ['north'] = 535,
      ['south'] = 531,
      ['west'] = 533
    },
    ['name'] = "大行寮",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 533,
    ['desc'] = "这是一条长长的回廊，通往寺院后进的禅房。两旁的墙上，用油画画著许多佛教经典故事。南方则通往方丈楼。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 532,
      ['north'] = 534,
      ['south'] = 526
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 534,
    ['desc'] = "这是一条长长的回廊，通往寺院后进的禅房。两旁的墙上，用油画画著许多佛教经典故事。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 535,
      ['south'] = 533
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 535,
    ['links'] = {
      ['south'] = 532,
      ['west'] = 534
    },
    ['name'] = "大智寮",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 536,
    ['links'] = {
      ['northup'] = 537,
      ['west'] = 493
    },
    ['name'] = "罗布绎",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 537,
    ['links'] = {
      ['southdown'] = 536
    },
    ['name'] = "酒泉山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 538,
    ['links'] = {
      ['north'] = 539,
      ['southdown'] = 483
    },
    ['name'] = "随北山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 539,
    ['items'] = { "硝磺石", "xiaohuangshi" },
    ['links'] = {
      ['south'] = 538
    },
    ['name'] = "摩黎山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 540,
    ['desc'] = "只见此处道路崎岖，地势险峻，一处处关隘均有铁闸石门。东北边云雾缭绕，不知是什么去处。",
    ['exits'] = { { "northeast", "westdown" } },
    ['links'] = {
      ['northeast'] = 541,
      ['westdown'] = 474
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 541,
    ['desc'] = "一道陡峭的悬崖拦住了你的去路，对山约在五十丈开外。低头向下一望，深谷中却无云雾，只是一片黑沉沉地，深不见底，令人不禁头晕目眩。",
    ['exits'] = { { "southwest" } },
    ['links'] = {
      ['southwest'] = 540
    },
    ['name'] = "山崖",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 542,
    ['desc'] = "这是一条长长的青石阶，两旁站着几个明教的护卫，每人的左袖上都绣有一血红的火焰。在石阶的尽头处，耸立着两个高十仗的箭楼。如有外人闯进这里，箭楼上的弓箭手将会发动攻击。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 455,
      ['southwest'] = 471
    },
    ['name'] = "石阶",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 543,
    ['links'] = {
      ['northeast'] = 544,
      ['southdown'] = 456
    },
    ['name'] = "神威门",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 544,
    ['desc'] = "山间土道并无石阶，山雨过后，因此地土硬，也非十分泥泞。两边树木不多，野花草却是遍地。清风吹来，满山的蒲英一朵一朵地浮了起来，淡淡得弥漫四野。是雾，是烟，是花，是雨。。。。。。",
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 545,
      ['southwest'] = 543
    },
    ['name'] = "山道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 545,
    ['desc'] = "光秃秃的山丘，连飞鸟也难见一只。时有厚土旗下弟子路过。由于土质坚硬，倒没被雨水冲去多少。",
    ['exits'] = { { "northdown", "southeast", "southwest" } },
    ['links'] = {
      ['northdown'] = 553,
      ['southeast'] = 544,
      ['southwest'] = 546
    },
    ['name'] = "小山丘",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 546,
    ['links'] = {
      ['down'] = 547,
      ['northeast'] = 545
    },
    ['name'] = "地道入口",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 547,
    ['desc'] = "这里是厚土旗挖的地道，里面黑漆漆的，只有几柄火把插在墙上。",
    ['exits'] = { { "east", "north", "south", "up", "west" } },
    ['links'] = {
      ['east'] = 551,
      ['north'] = 550,
      ['south'] = 549,
      ['up'] = 546,
      ['west'] = 548
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 548,
    ['desc'] = "这是一条刚刚挖成的地道，看样子是往西延伸。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 547
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 549,
    ['desc'] = "这是一条刚刚挖成的地道，看样子是往南延伸。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 547
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 550,
    ['desc'] = "这是一条刚刚挖成的地道，看样子是往北延伸。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 547
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 551,
    ['desc'] = "这是一条刚刚挖成的地道，看样子是往东延伸。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 552,
      ['west'] = 547
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 552,
    ['desc'] = "这是一条刚刚挖成的地道，看样子是往东延伸。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 551
    },
    ['name'] = "地道",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 553,
    ['links'] = {
      ['enter'] = 554,
      ['southup'] = 545
    },
    ['name'] = "厚土旗校场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 554,
    ['links'] = {
      ['north'] = 555,
      ['out'] = 553
    },
    ['name'] = "厚土旗大厅",
    ['npcs'] = { "颜垣", "yanyuan" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 555,
    ['desc'] = "此处为厚土旗内堂，地上铺着波斯地毯，几名厚土旗弟子在此守卫。堂中陈设甚是简单，靠北有一扇半旧的屏风，室内也有几张桌椅，",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 554
    },
    ['name'] = "内堂",
    ['npcs'] = { "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 556,
    ['esc'] = 456,
    ['links'] = {
      ['kill shuo bude;up'] = 557,
      ['southeast'] = 455,
      ['southwest'] = 456
    },
    ['name'] = "摩罗门",
    ['npcs'] = { "说不得", "shuobude" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 557,
    ['desc'] = "半天然的石阶偶能看到釜凿的印记。两边植满了翠竹，密而有序，杂而不乱。有一条小蹊镶入西边的竹中，探首过去，似并不很长。晨光撒过，气息清然，碧竹亭亭而立，几只山雀小啼，五分幽逸，半成素爽。",
    ['exits'] = { { "down", "east", "northup", "west" } },
    ['links'] = {
      ['down'] = 556,
      ['east'] = 586,
      ['northup'] = 559,
      ['west'] = 558
    },
    ['name'] = "石阶",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 558,
    ['desc'] = "室间除一香炉和几个座垫，并无它物。四周因有竹林遮掩，没有一丝杂音。偶而几声蝉鸣，更显幽静。功力深厚的弟子们常常整日在此勤练内功。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 557
    },
    ['name'] = "练功房",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 559,
    ['links'] = {
      ['east'] = 585,
      ['northup'] = 563,
      ['southdown'] = 557,
      ['west'] = 560
    },
    ['name'] = "乾坤坊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 560,
    ['desc'] = "这是一条昏暗寂静的走廊，彩梁画栋，连顶棚也用彩漆绘满了各种飞天的图形。走廊西南两侧均与弟子寝室相连。",
    ['esc'] = 559,
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 559,
      ['south'] = 562,
      ['west'] = 561
    },
    ['name'] = "走廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 561,
    ['links'] = {
      ['east'] = 560
    },
    ['name'] = "男寝室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 562,
    ['links'] = {
      ['north'] = 560
    },
    ['name'] = "女寝室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 563,
    ['desc'] = "此处石阶连接着乾坤坊和大广场。向北望去，可隐约看到几座大殿。石阶虽不很长，但人来人往甚是热闹。由此往上可到大广场，东西各与军机处和执法处相连。",
    ['exits'] = { { "northeast", "northup", "northwest", "southdown" } },
    ['links'] = {
      ['northeast'] = 584,
      ['northup'] = 565,
      ['northwest'] = 564,
      ['southdown'] = 559
    },
    ['name'] = "石阶",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 564,
    ['desc'] = "此处乃明教首领商讨决策之处。西墙下摆一斑斓虎皮宝座，两侧列有几张紫红木椅。门口站着数名明教卫士。教中首领们常在这里谈到深夜。因乃最高机密，故常人不得随便进入。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 563
    },
    ['name'] = "军机处",
    ['npcs'] = { "彭莹玉", "pengyingyu" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 565,
    ['desc'] = "此处乃明教大广场，二里方圆的空旷平地，下铺青砖，上盖蓝天，山风吹过，顿生满腔豪气。广场中央，青石砌成一方大平台，二十来丈的旗杆高耸入云，火焰一样的圣火大旗(daqi)在烈日下闪闪耀目，随风呼呼做响。龙、狮、鹰、蝠四王殿环绕其周，更显明教光明顶雄雄气势。",
    ['exits'] = { { "northeast", "northup", "northwest", "southdown", "southeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 583,
      ['northup'] = 569,
      ['northwest'] = 568,
      ['southdown'] = 563,
      ['southeast'] = 567,
      ['southwest'] = 566
    },
    ['name'] = "大广场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 566,
    ['links'] = {
      ['northeast'] = 565
    },
    ['name'] = "鹰王殿",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 567,
    ['links'] = {
      ['northwest'] = 565
    },
    ['name'] = "蝠王殿",
    ['npcs'] = { "韦一笑", "weiyixiao" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 568,
    ['links'] = {
      ['southeast'] = 565
    },
    ['name'] = "龙王殿",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 569,
    ['links'] = {
      ['east'] = 580,
      ['enter'] = 573,
      ['southdown'] = 565,
      ['west'] = 570
    },
    ['name'] = "圣火门",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 570,
    ['desc'] = "此处是一小广场，但见一队队弟子出出进进，行色匆匆。他们身着各种服色，却都携带着刀、枪、棍、杖等兵器，个个身姿矫健，神态庄重。北面是天字门大厅，南方是地字门。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 569,
      ['north'] = 572,
      ['south'] = 571
    },
    ['name'] = "广场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 571,
    ['links'] = {
      ['north'] = 570
    },
    ['name'] = "地字门",
    ['npcs'] = { "吴宝琴", "wubaoqin" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 572,
    ['links'] = {
      ['south'] = 570
    },
    ['name'] = "天字门",
    ['npcs'] = { "肖济民", "xiaojimin" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 573,
    ['links'] = {
      ['east'] = 577,
      ['out'] = 569,
      ['west'] = 574
    },
    ['name'] = "光明圣火厅",
    ['npcs'] = { "杨逍", "yangxiao", "mingjiaojiaozhu" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 574,
    ['desc'] = "侧厅并非太大，然所置甚为淡雅。正中一方白玉瓷桌，环有四个汉白石座。墨荷翠竹琳琅于壁，南墙下为一小画，上有小山假景。北面门外是庭院，花木中亦有几棵茶枝。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 573,
      ['north'] = 575
    },
    ['name'] = "侧厅",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 575,
    ['desc'] = "院子中青石小道，遍满奇花异草，怪干稀枝，暗香浮动，月影漫情，时闻虫草风律。虽无山水之丽，然居清闭阁，幽回尘绝，兰掬之属，蔚然深秀。但见西厢房的窗子中透出灯火之光。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 574,
      ['west'] = 576
    },
    ['name'] = "院子",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 576,
    ['links'] = {
      ['east'] = 575
    },
    ['name'] = "西厢房",
    ['npcs'] = { "小鳸", "xiaohuan" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 577,
    ['desc'] = "一入此厅，心中即感逸然。环目于前，厅壁并非太素，亦非太华。名人尺幅，自是不少，然浓淡得宜，错综有致。室间设大屏风，上多花鸟，屏前设坐榻，旁几陈琴棋，置瓶花，格调清雅，极富情趣。南墙挂一山水中堂，有联称装左右：案前看鹤浴，棂下见鱼游，横幅(hengfu)又题：会心山水，故此厅又名会心厅。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 578,
      ['west'] = 573
    },
    ['name'] = "侧厅",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 578,
    ['desc'] = "自廊中望去，此处覆坚土为台，聚奇石为山，环斗水为池。岸上绿柳成阴，花繁朵絮，蝉鸣鹤啼。再看水中，荷碧莲红，虾游鱼戏。于中体会物情，留连光景，小园小山足可神游。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 579,
      ['south'] = 577
    },
    ['name'] = "九曲廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 579,
    ['links'] = {
      ['push dashi;enter'] = 1968,
      ['southwest'] = 578
    },
    ['name'] = "假山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 580,
    ['desc'] = "此处是一个小广场，只见一队队弟子来来去去，身着各种服色，有的携带刀，枪，棍，杖等兵器，个个身姿矫健，神态庄重。广场不大，贯通了南北两边的风字、雷字门大厅。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 582,
      ['south'] = 581,
      ['west'] = 569
    },
    ['name'] = "广场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 581,
    ['links'] = {
      ['north'] = 580
    },
    ['name'] = "雷字门",
    ['npcs'] = { "哈斯", "hasi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 582,
    ['links'] = {
      ['south'] = 580
    },
    ['name'] = "风字门",
    ['npcs'] = { "清平道人", "qingpingdaoren" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 583,
    ['links'] = {
      ['southwest'] = 565
    },
    ['name'] = "狮王殿",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 584,
    ['links'] = {
      ['southwest'] = 563
    },
    ['name'] = "执法处",
    ['npcs'] = { "冷谦", "lengqian" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 585,
    ['links'] = {
      ['west'] = 559
    },
    ['name'] = "大食殿",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 586,
    ['desc'] = "室中布置得一尘不染，清洁非常。四壁陈挂几幅字画，岁月颇久，笔法依是不俗。窗前有一书案，上面笔墨纸砚，无一不全。案旁炉中香烟未歇，也不知焚得什么香，时闻一股奇馨，顿感心旷神怡。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 557
    },
    ['name'] = "书院",
    ['npcs'] = { "张中", "zhangzhong" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 587,
    ['links'] = {
      ['southup'] = 588,
      ['west'] = 454
    },
    ['name'] = "山麓",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 588,
    ['links'] = {
      ['northdown'] = 587,
      ['southeast'] = 589
    },
    ['name'] = "铁汉山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 589,
    ['desc'] = "路边渐渐荒秃，花草越来越淡。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 588,
      ['southwest'] = 590
    },
    ['name'] = "小山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 590,
    ['links'] = {
      ['northeast'] = 589
    },
    ['name'] = "铁矿",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 591,
    ['links'] = {
      ['southeast'] = 592,
      ['westup'] = 452
    },
    ['name'] = "天摩岭",
    ['npcs'] = { "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 592,
    ['links'] = {
      ['east'] = 593,
      ['northwest'] = 591
    },
    ['name'] = "锐金旗校场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 593,
    ['desc'] = "青石路边开满山菊。黄黄一片，随风回动。对面时时走过几个明教弟子，有的怀里抱着几把刀剑。朝西边而去。",
    ['exits'] = { { "enter", "north", "south", "southeast", "west" } },
    ['links'] = {
      ['enter'] = 597,
      ['north'] = 596,
      ['south'] = 595,
      ['southeast'] = 594,
      ['west'] = 592
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 594,
    ['desc'] = "地是青砖埔，壁为红墙砌。东边置有兵器架，十八般兵器，无一不有。再朝西面看，左有梅花桩，右是铁沙场，齐备非常。场子南边齐整地放着百来个大小不一的青石锁，不时有几个明教弟子过去提举两下。",
    ['exits'] = { { "northwest" } },
    ['links'] = {
      ['northwest'] = 593
    },
    ['name'] = "精练场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 595,
    ['desc'] = "地是青砖埔，壁为红墙砌。东边置有兵器架，十八般兵器，无一不有。再朝西面看，左有梅花桩，右是铁沙场，齐备非常。场子南边齐整地放着百来个大小不一的青石锁，不时有几个明教弟子过去提举两下。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 593
    },
    ['name'] = "精练场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 596,
    ['desc'] = "这里是一间不小的房间，屋里一排排整齐的摆放着架子(jia)，架上或放，或靠，或摆，或挂不少兵器，十八般兵刃样样具全，还有不少大铁锤。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 593
    },
    ['name'] = "武器库",
    ['npcs'] = { "吴劲草", "wujincao", "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 597,
    ['desc'] = "但见四壁挂着十几柄兵器，除两三把古色刀剑外，其他皆是些古怪的奇门武器，闪着寒光，经灯光一照，更显明亮。室中有一方桌，围聚四条长凳。左侧为床，右边是长案，案上有几件古玩，亦都是青铜，金铁之类。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 593
    },
    ['name'] = "内厅",
    ['npcs'] = { "庄铮", "zhuangzheng" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 598,
    ['desc'] = "两旁松树并不浓密，然而每棵都各有姿态。有的古态隆重，有的气势豪迈，有的叶茂干粗，有的位险根奇，各有回味，情趣不同。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 599,
      ['west'] = 444
    },
    ['name'] = "山路",
    ['npcs'] = { "明教弟子", "mingjiaodizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 599,
    ['links'] = {
      ['north'] = 600,
      ['west'] = 598
    },
    ['name'] = "铸造场",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 600,
    ['links'] = {
      ['south'] = 599
    },
    ['name'] = "火器库",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 601,
    ['desc'] = "这里置群山之中，山路曲折盘旋，山路上甚是荒秃，路边也无甚花，草。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "northdown", "northeast" } },
    ['links'] = {
      ['northdown'] = 2861,
      ['northeast'] = 602
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 602,
    ['desc'] = "这里置群山之中，山路曲折盘旋，山路上甚是荒秃，路边也无甚花，草。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "southdown", "southwest" } },
    ['links'] = {
      ['southdown'] = 603,
      ['southwest'] = 601
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 603,
    ['desc'] = "这里置群山之中，山路曲折盘旋，山路上甚是荒秃，路边也无甚花，草。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 602,
      ['south'] = 604
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 604,
    ['desc'] = "这里置群山之中，山路曲折盘旋，山路上甚是荒秃，路边也无甚花，草。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 605,
      ['north'] = 603
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 605,
    ['desc'] = "这里置群山之中，山路曲折盘旋，山路上甚是荒秃，路边也无甚花，草。前面望去，一堆堆乱石，杂错无章，人际全无。道路也坎坷难行。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 944,
      ['west'] = 604
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 606,
    ['desc'] = "你来到山峰腰部的一处峭壁，岩壁上不知是谁用剑刻得有两行字（zi），自此向上，数十丈光溜溜的寸草不生，终年云雾环绕，天风猛烈，便飞鸟也甚难在峰顶停足。山崖旁边就是一道深渊（shenyuan）。悬崖边上长着一棵老松树（song）斜斜的探出崖边。",
    ['links'] = {
      ['bang song;climb down'] = 2322,
      ['jump back'] = 2806
    },
    ['name'] = "峭壁",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 607,
    ['desc'] = "这里是陕西境内。一条静悄悄的黄土路，两旁有些小土屋，疏疏落落的。但路上行人很少，都行色匆匆向前赶路。",
    ['exits'] = { { "north", "northeast", "west" } },
    ['links'] = {
      ['north'] = 636,
      ['northeast'] = 937,
      ['west'] = 608
    },
    ['name'] = "小路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 608,
    ['links'] = {
      ['east'] = 607,
      ['southeast'] = 620,
      ['southwest'] = 609
    },
    ['name'] = "三不管",
    ['npcs'] = { "大黄牛", "Cow" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 609,
    ['desc'] = "这是四川与湖北的交界。一条静悄悄的小土路，两旁有疏疏落落的农舍耕田，但路上行人很少，都匆匆赶路。",
    ['exits'] = { { "northwest", "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 608,
      ['northwest'] = 2113,
      ['west'] = 610
    },
    ['name'] = "小路",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 610,
    ['desc'] = "这里已经是四川境内了。一条静悄悄的小土路，在这里分成三叉。路旁有疏疏落落的农舍耕田，但路上行人很少，都匆匆赶路。",
    ['exits'] = { { "east", "south", "north", "westup" } },
    ['links'] = {
      ['east'] = 609,
      ['north'] = 2114,
      ['south'] = 613,
      ['westup'] = 611
    },
    ['name'] = "小路",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 611,
    ['desc'] = "川西多是崇山峻岭，交通不便。一条山路蜿蜒在山间，连接着藏边和中原。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 610,
      ['westup'] = 612
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 612,
    ['desc'] = "一条山路蜿蜒在山间。向西望去，可以见到大雪山的银色的雪顶在熠熠生辉。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 611,
      ['westup'] = 647
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 613,
    ['desc'] = "快到峨嵋山了。这是一条通往峨嵋山的青石阶，两旁绿树荫蔽，空气十分清新。时常能见到些游人香客。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 610,
      ['southwest'] = 614
    },
    ['name'] = "青石阶",
    ['npcs'] = { "年轻少妇", "woman", "仆人", "puren" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 614,
    ['desc'] = "已经是峨嵋山脚下了。南面一条通往峨嵋的青石阶，两旁绿树荫蔽，空气十分清新。西南方通向南诏的大理国。西边好象有人搭了个小草棚。",
    ['exits'] = { { "northeast", "southup", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 613,
      ['southup'] = 646,
      ['southwest'] = 617,
      ['west'] = 615
    },
    ['name'] = "青石阶",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 615,
    ['desc'] = "这是峨嵋山脚下一个简单的草棚，地上堆著些上货。很多上山的游客都在这里买些上山用品。草棚后有个口井，西面是一间马厩。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 614,
      ['west'] = 616
    },
    ['name'] = "草棚",
    ['npcs'] = { "小贩", "xiaofan" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 616,
    ['desc'] = "这是草棚边的马厩，常年供应新鲜草料。据说此地民风淳朴，马夫们会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净，一直伺候到客人上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east" } },
    ['items'] = { "草料", "caoliao" },
    ['links'] = {
      ['east'] = 615
    },
    ['name'] = "马厩",
    ['npcs'] = { "马夫", "mafu", "红马", "hongma", "骝马", "liuma" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 617,
    ['desc'] = "这是一条蜿蜒崎岖的山间土路，是由中原通向大理的官道。此处属川南，向西南去的盘山路通上云贵山区，继而可达南昭大理国，此去向北不远就是蜀中名川——峨嵋山。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 614,
      ['southwest'] = 618
    },
    ['name'] = "官道",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 618,
    ['desc'] = "脚下崎岖的土路穿越川南的山区连接南北，这里已经进入云贵，横断山脉延绵耸立，乃是一道天然屏障隔绝南昭和蜀中。继续向西南穿过山区，可达大理，北去下山即是天府之国。道路两旁都是一望无际的崇山峻岭(mountain)，和联绵不绝的大森林(forest)。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 617,
      ['southwest'] = 619
    },
    ['name'] = "官道",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 619,
    ['desc'] = "你走在一条青石官道上，这里已经是南诏境内了，路上时时可以看到各色各样的商人来来往往，络驿不绝。路边站了几个衣饰华艳的摆夷女子，其中一个身穿白衣的显得格外秀丽。此去向南即是大理国北关口太和城，沿官道向东北可达中原。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 618,
      ['southwest'] = 645
    },
    ['name'] = "官道",
    ['npcs'] = { "摆夷女子", "girl", "摆夷女子", "girl" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 620,
    ['desc'] = "你走在一条尘土飞扬的黄土路上，两旁是阴森森的树林。这里是湖北境界，据说经常有土匪出没，不可久留。向东南去可至湖南。",
    ['exits'] = { { "northwest", "south", "southeast", "west" } },
    ['links'] = {
      ['northwest'] = 608,
      ['south'] = 630,
      ['southeast'] = 622,
      ['west'] = 621
    },
    ['name'] = "黄土路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 621,
    ['items'] = { "草料", "caoliao" },
    ['links'] = {
      ['east'] = 620
    },
    ['name'] = "草店",
    ['npcs'] = { "店夥计", "dianhuoji" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 622,
    ['desc'] = "这里是一条林间小道，在树丛中蜿蜒。西北方连着一条黄土路，南面的道路要宽一些。",
    ['exits'] = { { "northwest", "south" } },
    ['items'] = { "小树枝", "shuzhi" },
    ['links'] = {
      ['northwest'] = 620,
      ['south'] = 623
    },
    ['name'] = "林间道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 623,
    ['desc'] = "这里是一条林间大道，在树丛中蜿蜒。这里是湖北境内。南边是湖南。",
    ['exits'] = { { "south", "north", "east" } },
    ['links'] = {
      ['east'] = 2482,
      ['north'] = 622,
      ['south'] = 624
    },
    ['name'] = "林间大道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 624,
    ['desc'] = "这里是一条林间大道，在树丛中蜿蜒。这里是湖南境内。北边是湖北。路边有可供路人休息的小茶亭。",
    ['esc'] = 623,
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 938,
      ['north'] = 623,
      ['south'] = 625
    },
    ['name'] = "林间大道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 625,
    ['desc'] = "这里是一条林间大道。这里是湖南境内。南边通向南岭的一个山口。路西有个小村子。",
    ['exits'] = { { "north", "southup", "west" } },
    ['links'] = {
      ['north'] = 624,
      ['southup'] = 648,
      ['west'] = 626
    },
    ['name'] = "林间大道",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 626,
    ['links'] = {
      ['east'] = 625,
      ['southup'] = 629,
      ['west'] = 627
    },
    ['name'] = "麻溪铺",
    ['npcs'] = { "潇湘子", "xiaoxiangzi" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 627,
    ['links'] = {
      ['east'] = 626,
      ['west'] = 628
    },
    ['name'] = "戚家大院",
    ['npcs'] = { "戚长发", "qichangfa", "戚芳", "qifang" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 628,
    ['items'] = { "空心菜", "kongxincai" },
    ['links'] = {
      ['east'] = 627
    },
    ['name'] = "戚家后院",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 629,
    ['desc'] = "这里是村外的一个小山丘。到处是荒草没没。秋风吹过，发出飒飒之声。",
    ['exits'] = { { "northdown" } },
    ['links'] = {
      ['northdown'] = 626
    },
    ['name'] = "山丘",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 630,
    ['desc'] = "你走在一条尘土飞扬的黄土路上，两旁是阴森森的树林。这里是湖北境界，据说经常有土匪出没，不可久留。南边一条小道，通向密林深处。",
    ['exits'] = { { "north", "southup", "west" } },
    ['links'] = {
      ['north'] = 620,
      ['southup'] = 632,
      ['west'] = 631
    },
    ['name'] = "黄土路",
    ['npcs'] = { "小喽罗", "xiaolouluo" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 631,
    ['desc'] = "你走在一条尘土飞扬的黄土路上，两旁是阴森森的树林。西边是一座高山。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 630,
      ['westup'] = 721
    },
    ['name'] = "黄土路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 632,
    ['desc'] = "你走在一条僻静的林中小路上，两旁是阴森森的树林。只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。据说这里经常有土匪出没，不可久留。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 630,
      ['southup'] = 633
    },
    ['name'] = "林中小路",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 633,
    ['desc'] = "你走在一条僻静的林中小路上，两旁是阴森森的树林。只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。据说这里经常有土匪出没，不可久留。边上有个小山洞(dong)。",
    ['exits'] = { { "northdown", "south" } },
    ['links'] = {
      ['northdown'] = 632,
      ['south'] = 634
    },
    ['name'] = "林中小路",
    ['npcs'] = { "土匪", "tufei" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 634,
    ['desc'] = "你走在一条僻静的林中小路上，两旁是阴森森的树林。只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。据说这里经常有土匪出没，不可久留。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 635,
      ['north'] = 633
    },
    ['name'] = "林中小路",
    ['npcs'] = { "土匪", "tufei", "张三", "zhangsan" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 635,
    ['desc'] = "你走在一条僻静的林中小路上，两旁是阴森森的树林。只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。据说这里经常有土匪出没，不可久留。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 634
    },
    ['name'] = "林中小路",
    ['npcs'] = { "土匪", "tufei", "土匪头", "tufeitou" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 636,
    ['links'] = {
      ['east'] = 644,
      ['northup'] = 642,
      ['south'] = 607,
      ['west'] = 637
    },
    ['name'] = "道路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 637,
    ['desc'] = "这是一条位於终南山脚，鲜为人知的小径。四周古木叁天，树林苍翠，遍地山花，枝头啼鸟唱和不绝。往东可看到一条道路。往西北可通往山林深处。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 636,
      ['northwest'] = 638
    },
    ['name'] = "山间小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 638,
    ['desc'] = "这是一条位於终南山脚，鲜为人知的小径。四周古木叁天，树林苍翠，遍地山花，枝头啼鸟唱和不绝。往西和东南可通往山林深处。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 637,
      ['west'] = 639
    },
    ['name'] = "山间小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 639,
    ['desc'] = "这是一条位於终南山脚，鲜为人知的小径。四周古木叁天，树林苍翠，遍地山花，枝头啼鸟唱和不绝。往南可看到一条小河。往东可通往山林深处。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 638,
      ['south'] = 640
    },
    ['name'] = "山间小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 640,
    ['links'] = {
      ['enter dong'] = 641,
      ['north'] = 639
    },
    ['name'] = "小河边",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 641,
    ['desc'] = "在这小山洞的深处，一股强大的水流自地上流出，形成一条小河流向洞外。如果想再进一步深入的话，就得要跳入水中了。往外可到小河边。往里就要潜水了。",
    ['exits'] = { { "westdown", "out" } },
    ['links'] = {
      ['out'] = 640,
      ['westdown'] = 2365
    },
    ['name'] = "山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 642,
    ['desc'] = "这是一条非常崎岖难行的山路，一路蜿蜒盘山ㄦ上，沿途均是葱郁的古柏山林，蔚然森秀。在此处可眺望终南山的景色，只见山险岭峻，山川毓秀，往南下是一条道路。往北上走是一条蜿蜒的山路。往南下是一条道路。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 643,
      ['southdown'] = 636
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 643,
    ['desc'] = "这是一条非常崎岖难行的山路，一路蜿蜒盘山ㄦ上，沿途均是葱郁的古柏山林，蔚然森秀。在此处可眺望终南山的景色，只见山险岭峻，山川毓秀，往南下是一条道路。往北上走是金莲阁。往南走是崎岖的山路。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 812,
      ['southdown'] = 642
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 644,
    ['links'] = {
      ['northeast'] = 2554,
      ['west'] = 636
    },
    ['name'] = "普光寺",
    ['npcs'] = { "鹿清笃", "luqingjia", "申志凡", "shenzhifan" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 645,
    ['links'] = {
      ['northeast'] = 619,
      ['south'] = 293
    },
    ['name'] = "南诏德化碑",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 646,
    ['links'] = {
      ['northdown'] = 614,
      ['west'] = 332
    },
    ['name'] = "报国寺山门",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 647,
    ['desc'] = "这里是靠近川西的崇山峻岭，怪石嶙峋。再往东去就是川西边缘了。往西有一座雪山高耸入云。路边上有一个大雪坑。",
    ['exits'] = { { "eastdown", "northdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 612,
      ['jump 雪坑'] = 2008,
      ['northdown'] = 944,
      ['westup'] = 409
    },
    ['name'] = "山路",
    ['npcs'] = { "刘承风", "liuchengfeng" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 648,
    ['links'] = {
      ['northdown'] = 625,
      ['southdown'] = 107
    },
    ['name'] = "南岭山口",
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 649,
    ['links'] = {
      ['east'] = 721,
      ['southup'] = 650
    },
    ['name'] = "玄岳门",
    ['npcs'] = { "灵虚道长", "lingxudaozhang" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 650,
    ['desc'] = "你走在一条坚实的石阶上，不时地有进香客从你的身边走过。一边是峭壁，一边是悬崖，抬头隐约可见笼罩在云雾中的天柱峰，听着流水淙淙，令人心旷神怡。山上五里是一座宫宇。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 649,
      ['southup'] = 651
    },
    ['name'] = "石阶",
    ['npcs'] = { "进香客", "jinxingke" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 651,
    ['links'] = {
      ['northdown'] = 650,
      ['southup'] = 652
    },
    ['name'] = "遇真宫",
    ['npcs'] = { "凌虚道长", "lingxudaozhang" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 652,
    ['links'] = {
      ['northdown'] = 651,
      ['southup'] = 653
    },
    ['name'] = "武当柏林",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 653,
    ['links'] = {
      ['northdown'] = 652,
      ['southdown'] = 654
    },
    ['name'] = "好汉坡",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 654,
    ['desc'] = "你走在登山的路径上，路的左右各有一条大铁链，象两条长蛇向山上山下蜿蜒爬去。满眼是乔木夹道，如行于绿幕中。",
    ['exits'] = { { "east", "northup", "southup" } },
    ['links'] = {
      ['east'] = 720,
      ['northup'] = 653,
      ['southup'] = 655
    },
    ['name'] = "山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 655,
    ['links'] = {
      ['east'] = 719,
      ['northdown'] = 654,
      ['southdown'] = 656
    },
    ['name'] = "太子坡",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 656,
    ['links'] = {
      ['northup'] = 655,
      ['southup'] = 657
    },
    ['name'] = "石梁",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 657,
    ['links'] = {
      ['northdown'] = 656,
      ['southup'] = 658
    },
    ['name'] = "十八盘",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 658,
    ['desc'] = "你走在一条坚实的石阶上，不时地有进香客从你的身边走过。一边是峭壁，一边是悬崖，抬头隐约可见笼罩在云雾中的天柱峰，听着流水淙淙，令人心旷神怡。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 657,
      ['southup'] = 659
    },
    ['name'] = "石阶",
    ['npcs'] = { "进香客", "jinxingke" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 659,
    ['desc'] = "你走在一条坚实的石阶上，不时地有进香客从你的身边走过。一边是峭壁，一边是悬崖，抬头隐约可见笼罩在云雾中的天柱峰，听着流水淙淙，令人心旷神怡。北边是一座牌坊。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 658,
      ['southup'] = 660
    },
    ['name'] = "石阶",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 660,
    ['links'] = {
      ['northdown'] = 659,
      ['southup'] = 661
    },
    ['name'] = "紫霄宫大门",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 661,
    ['links'] = {
      ['east'] = 698,
      ['eastdown'] = 683,
      ['northdown'] = 660,
      ['south'] = 662
    },
    ['name'] = "武当广场",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 662,
    ['links'] = {
      ['north'] = 661,
      ['south'] = 663
    },
    ['name'] = "滴水檐",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 663,
    ['desc'] = "穿过滴水檐来到大厅上，只见眼前豁然一片开阔。大厅地上铺着青石砖片，十几张桃木椅左右排开。厅内布局虽简雅朴素，却丝毫不失庄严之风。这里也是武当派接见来客的客厅。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 662,
      ['south'] = 664
    },
    ['name'] = "大厅",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 664,
    ['desc'] = "这里是紫霄宫的三清殿，是武当派会客的地点。供着元始天尊、太上道君和太上老君的神像。正中间是个敬香的大香案(an)，靠墙放着几张太师椅，地上放着几个蒲团。东西两侧是走廊，北边是练武的广场，南边是后院。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 663,
      ['south'] = 665
    },
    ['name'] = "三清殿",
    ['npcs'] = { "谷虚道长", "guxudaozhang", "宋远桥", "songyuanqiao" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 665,
    ['esc'] = 664,
    ['links'] = {
      ['kill zhang songxi;east'] = 679,
      ['kill zhang songxi;south'] = 672,
      ['kill zhang songxi;west'] = 666,
      ['north'] = 664
    },
    ['name'] = "后殿走廊",
    ['npcs'] = { "张松溪", "zhangsongxi" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 666,
    ['desc'] = "你走在一条幽静的走廊上。东边是后殿，南面有一扇虚掩的门（men），里面便是武当女弟子的休息室。走过这里可隐约闻到一股由北边丹药房飘来的药香。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 665,
      ['north'] = 671,
      ['west'] = 667
    },
    ['name'] = "西厢走廊",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 667,
    ['desc'] = "你走在一条幽静的走廊上，北面是一座阁楼，往南是武当弟子的练功房所在，不时传出弟子们练功的声音。",
    ['exits'] = { { "east", "northup", "south" } },
    ['links'] = {
      ['east'] = 666,
      ['northup'] = 669,
      ['south'] = 668
    },
    ['name'] = "西厢走廊",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 668,
    ['desc'] = "这里是武当弟子的练功房。房内纸窗虚掩，窗外的阳光投射进来，只见并无一桌一椅，地上铺着草垫和蒲团。几个武当弟子正盘膝坐在蒲团上观看两个武当弟子以武当的入门拳法相互切磋技艺。有弟子见你进来，朝你点头微笑，却并不做声。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 667
    },
    ['name'] = "练功房",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 669,
    ['desc'] = "你走上了阁楼，抬头看见正前方中央挂这一块木匾（bian）。靠墙是一排书架，摆满了道教的典籍。中央有一个长方形的大桌子，上面也堆满了书。一个道童正在旁整理书籍。正北方有个小木门，通往武当弟子清谈讲玄的净室。",
    ['esc'] = 667,
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 670,
      ['southdown'] = 667
    },
    ['name'] = "藏经阁",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 670,
    ['links'] = {
      ['southdown'] = 669
    },
    ['name'] = "讲玄室",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 671,
    ['links'] = {
      ['south'] = 666
    },
    ['name'] = "丹药房",
    ['npcs'] = { "俞岱岩", "yudaiyan" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 672,
    ['desc'] = "这里是后院，北面是三清殿，西南面是一个圆形的门洞，有一条小路通往后山。抬头可见东边天井大榕树的树冠。",
    ['exits'] = { { "east", "north", "southwest" } },
    ['links'] = {
      ['east'] = 678,
      ['north'] = 665,
      ['southwest'] = 673
    },
    ['name'] = "后院",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 673,
    ['desc'] = "你走在一条小径上，两旁种满了竹子，修篁森森，绿荫满地，除了竹叶声和鸟鸣声，听不到别的动静。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 672,
      ['southwest'] = 674
    },
    ['name'] = "林间小径",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 674,
    ['desc'] = "你走在一条小径上，两旁种满了竹子，修篁森森，绿荫满地，除了竹叶声和鸟鸣声，听不到别的动静。南面似乎有一条后山小路。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 673,
      ['south'] = 675
    },
    ['name'] = "林间小径",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 675,
    ['desc'] = "这里四周都是竹林，一条鹅卵石铺成的小路向竹林深处延伸。微风轻拂动青竹叶发出刹刹的声音，显得一片清凉宁静。清晨的薄日从林梢透射下来，照得人身上懒洋洋的。你走过草丛的旁边，不时擦过几片青草，幽幽静静之中，小鸟的鸣啼倏然响起，旋而归于沉寂。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 674,
      ['south'] = 676
    },
    ['name'] = "竹林深处",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 676,
    ['links'] = {
      ['north'] = 675,
      ['open door;south'] = 677
    },
    ['name'] = "后山小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 677,
    ['esc'] = 676,
    ['links'] = {
      ['open door;north'] = 676
    },
    ['name'] = "后山小院",
    ['npcs'] = { "张三丰", "zhangsanfeng" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 678,
    ['desc'] = "这里是紫霄宫后院旁的天井，四周十分幽静。只见墙边的一棵大榕树枝叶十分茂盛，树上不时传来蝉鸟之声。白石小径通向西边的后院。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 672
    },
    ['name'] = "天井",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 679,
    ['desc'] = "你走在一条幽静的走廊上，东边可通往茶室和武当弟子的休息室。往北便是武当弟子的练功房。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 681,
      ['north'] = 680,
      ['west'] = 665
    },
    ['name'] = "东厢走廊",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 680,
    ['desc'] = "这里是练功房，地下凌乱地放着几个蒲团，几位武当弟子正盘膝坐在上面打坐。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 679
    },
    ['name'] = "练功房",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 681,
    ['desc'] = "你走在一条幽静的走廊上，隐约可以听到东边传来呼吸声，似乎有人正在那里练功，北边有一扇门（men）， 好象是虚掩着。南边是间竹子扎就的屋子，十分的素雅，里面飘出一阵阵的茶香，有人轻声细语地不知说些什么，引得女孩子“吃吃”笑出声来。",
    ['esc'] = 679,
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 682,
      ['west'] = 679
    },
    ['name'] = "东厢走廊",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 682,
    ['desc'] = "满屋的果香和茶香，沁人心脾。山西面的茶农们因感激武当弟子保护他们免受土匪的骚乱和官府的苛捐杂税，每年开春采茶季节，总要送来上好的茶叶。这茶叶由少女在三更至日出间采摘，并放在怀中用体温焙制，得天地精华，汇处子体香，故名＂女儿香＂，据说喝了能提精补神，十分珍贵。屋里四周得体地摆着些桌子（table）和椅子（chair），坐满了武当的男女弟子。南边有扇窗子（window），景色宜人。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 681
    },
    ['name'] = "茶室",
    ['npcs'] = { "小翠", "cui" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 683,
    ['desc'] = "这是一条宽大坚实的石阶路，不时地有进香客和游人从你的身边走过。抬头西望，雄伟的三清殿顶浮现在香烟袅绕之中，巍峨壮观；东边一条石阶通往山下，隐约可见远处桃花片片，赏心悦目。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 684,
      ['westup'] = 661
    },
    ['name'] = "石阶",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 684,
    ['desc'] = "这是一条宽大坚实的石阶路，不时地有进香客和游人从你的身边走过。抬头西望，雄伟的三清殿顶浮现在香烟袅绕之中，巍峨壮观；东边一条石阶通往山下，隐约可见远处桃花片片，赏心悦目。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 685,
      ['west'] = 683
    },
    ['name'] = "石阶",
    ['npcs'] = { "进香客", "jinxingke" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 685,
    ['desc'] = "这是一条宽大坚实的石阶路，不时地有进香客和游人从你的身边走过。抬头西望，雄伟的三清殿顶浮现在香烟袅绕之中，巍峨壮观；东边一条石阶通往山下，隐约可见远处桃花片片，赏心悦目。",
    ['exits'] = { { "eastup", "west" } },
    ['links'] = {
      ['eastup'] = 686,
      ['west'] = 684
    },
    ['name'] = "石阶",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 686,
    ['desc'] = "从这里你可以遥望到天柱峰的峰顶(feng)。每当黎明时分，大地混沌一片时，为武当之巅的金顶首先受曙光照射。这时，金殿光灿夺目，峰峦云雾氤氲，景色如画。四周，可清楚见到连绵的山峰都向“一柱擎天”的天柱峰俯首倾倒，这便是所谓的“万山来朝”景像。",
    ['exits'] = { { "southdown", "westdown" } },
    ['links'] = {
      ['southdown'] = 687,
      ['westdown'] = 685
    },
    ['name'] = "崎岖山路",
    ['npcs'] = { "小土匪", "xiaotufei" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 687,
    ['desc'] = "只见远处山高险幽深飞云荡雾，峰奇谷险，风景秀丽。身旁溪涧潺潺，山岚渺渺。远眺藏于飘袅的云雾里的陡峰(feng)，耳畔仿佛传来阵阵的虫鸣鸟啼。你如置身于世外桃源一般，与世无争。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 688,
      ['northup'] = 686
    },
    ['name'] = "崎岖山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 688,
    ['desc'] = "了望远处峻岭，陡峰形如双柱般拔空峭立，旁无依附，犹如金铸玉琢的宝柱，好比利剑直刺云霄般地雄屹众锋之中。也因此，其峰 (feng) 得名为“天柱峰”，素以“一柱擎天”名传天下。",
    ['exits'] = { { "southdown", "westup" } },
    ['links'] = {
      ['southdown'] = 689,
      ['westup'] = 687
    },
    ['name'] = "崎岖山路",
    ['npcs'] = { "小喽罗", "xiaolouluo" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 689,
    ['desc'] = "这是一条崎岖狭窄的山路，一边是峭壁，一边是悬崖。眼前，正是高耸的天柱峰(feng)。放眼望去，只见其形威峻极，上接青天，下临深谷，周围峰林拱向环簇，峰峰俯身颔首朝向主峰，形成“七十二峰朝大顶”的壮观景象，令人生出畏惧之心。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 690,
      ['northup'] = 688
    },
    ['name'] = "崎岖山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 690,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。两边是桃树林，树上盛开着粉红的桃花，红云一片，望不到边。不时有蜜蜂「嗡嗡」地飞过，消失在在花丛中；几只猴子在树上互相追逐着，叽叽喳喳地争抢桃子。这是武当山脚，西边有条陡峭的山路，通向山顶。",
    ['exits'] = { { "east", "north", "south", "westup" } },
    ['links'] = {
      ['east'] = 693,
      ['north'] = 692,
      ['south'] = 691,
      ['westup'] = 689
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 691,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。路上落英缤纷，一边是桃树林，盛开着粉红的桃花，红云一片，望不到边。还可以看见蜜蜂「嗡嗡」地在花间飞上飞下忙个不停，间或传来猿猴的叽咋声。这儿是武当山脚，南边是条环山的皇土路。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 690
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 692,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。路上落英缤纷，一边是桃树林，盛开着粉红的桃花，红云一片，望不到边。还可以看见蜜蜂「嗡嗡」地在花间飞上飞下忙个不停，间或传来猿猴的叽咋声。这儿是武当山脚，北边是条环山的皇土路。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 690
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 693,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。两边是桃树林，树上盛开着粉红的桃花，红云一片，望不到边。不时有蜜蜂「嗡嗡」地飞过，消失在在花丛中；几只猴子在树上互相追逐着，叽叽喳喳地争抢桃子。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 694,
      ['west'] = 690
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 694,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。两边是桃树林，树上盛开着粉红的桃花，红云一片，望不到边。不时有蜜蜂「嗡嗡」地飞过，消失在在花丛中；几只猴子在树上互相追逐着，叽叽喳喳地争抢桃子。南北方向是通向两个桃园的入口。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 697,
      ['north'] = 696,
      ['south'] = 695,
      ['west'] = 693
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 695,
    ['links'] = {
      ['north'] = 694
    },
    ['name'] = "桃园木门",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 696,
    ['links'] = {
      ['south'] = 694
    },
    ['name'] = "桃园篱笆",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 697,
    ['desc'] = "眼前豁然开朗，你轻松地走在桃园边的小路上。两边是桃树林，树上盛开着粉红的桃花，红云一片，望不到边。不时有蜜蜂「嗡嗡」地飞过，消失在在花丛中；几只猴子在树上互相追逐着，叽叽喳喳地争抢桃子。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 694
    },
    ['name'] = "桃园小路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 698,
    ['desc'] = "你走在登山的路径上，路的左右各有一条大铁链，象两条长蛇向山上山下蜿蜒爬去。满眼是乔木夹道，如行于绿幕中。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 699,
      ['west'] = 661
    },
    ['name'] = "山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 699,
    ['desc'] = "你走在登山的路径上，路的左右各有一条大铁链，象两条长蛇向山上山下蜿蜒爬去。满眼是乔木夹道，如行于绿幕中。",
    ['exits'] = { { "southup", "west" } },
    ['links'] = {
      ['southup'] = 700,
      ['west'] = 698
    },
    ['name'] = "山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 700,
    ['desc'] = "你走在登山的路径上，路的左右各有一条大铁链，象两条长蛇向山上山下蜿蜒爬去。满眼是乔木夹道，如行于绿幕中。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 699,
      ['southup'] = 701
    },
    ['name'] = "山路",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 701,
    ['links'] = {
      ['northdown'] = 700,
      ['southdown'] = 702
    },
    ['name'] = "太子岩",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 702,
    ['links'] = {
      ['northup'] = 701,
      ['southup'] = 706,
      ['westup'] = 703
    },
    ['name'] = "榔梅园",
    ['npcs'] = { "成高道长", "chenggaodaozhang" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 703,
    ['links'] = {
      ['eastdown'] = 702,
      ['southup'] = 705,
      ['west'] = 704
    },
    ['name'] = "南岩",
    ['npcs'] = { "莫声谷", "moshenggu" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 704,
    ['links'] = {
      ['east'] = 703
    },
    ['name'] = "飞升岩",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 705,
    ['links'] = {
      ['northdown'] = 703
    },
    ['name'] = "石殿",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 706,
    ['links'] = {
      ['northdown'] = 702,
      ['southup'] = 707
    },
    ['name'] = "乌鸦岭",
    ['npcs'] = { "乌鸦", "wuya" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 707,
    ['links'] = {
      ['northdown'] = 706,
      ['southup'] = 708
    },
    ['name'] = "三老峰",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 708,
    ['links'] = {
      ['northdown'] = 707,
      ['southup'] = 709
    },
    ['name'] = "五老峰",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 709,
    ['links'] = {
      ['northdown'] = 708,
      ['southup'] = 710
    },
    ['name'] = "虎头岩",
    ['npcs'] = { "老虎", "laohu" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 710,
    ['links'] = {
      ['northdown'] = 709,
      ['south'] = 711
    },
    ['name'] = "朝天宫",
    ['npcs'] = { "清虚道长", "qingxudaozhang" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 711,
    ['links'] = {
      ['north'] = 710,
      ['south'] = 712
    },
    ['name'] = "会仙桥",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 712,
    ['links'] = {
      ['north'] = 711,
      ['southup'] = 713
    },
    ['name'] = "头天门",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 713,
    ['desc'] = "这里是“二天门”，金光灿灿的金顶就在眼前了。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 712,
      ['southup'] = 714
    },
    ['name'] = "二天门",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 714,
    ['links'] = {
      ['northdown'] = 713,
      ['southup'] = 715
    },
    ['name'] = "三天门",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 715,
    ['desc'] = "你感到寒意阵阵袭来，原来你已到了武当山的主峰天柱峰的绝顶。武当山景尽览，你不禁觉得气息陡升，头脑似乎明朗了起来。前面的金殿由铜铸成，镀以黄金，每当旭日临空，整个殿宇金光闪闪，故名金顶。天柱峰高高独立于群峰之上，东西壁立二山，名叫蜡烛峰，中壁立一山似香炉，名香炉峰，万山千壑，隐隐下伏。",
    ['exits'] = { { "northdown", "south", "west" } },
    ['links'] = {
      ['northdown'] = 714,
      ['south'] = 717,
      ['west'] = 716
    },
    ['name'] = "金顶",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 716,
    ['links'] = {
      ['east'] = 715
    },
    ['name'] = "十二莲台",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 717,
    ['links'] = {
      ['north'] = 715,
      ['south'] = 718
    },
    ['name'] = "紫金城",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 718,
    ['links'] = {
      ['north'] = 717
    },
    ['name'] = "金殿",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 719,
    ['links'] = {
      ['west'] = 655
    },
    ['name'] = "复真观五层楼",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 720,
    ['links'] = {
      ['west'] = 654
    },
    ['name'] = "磨针井",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 721,
    ['links'] = {
      ['eastdown'] = 631,
      ['north'] = 2978,
      ['south'] = 2979,
      ['west'] = 649
    },
    ['name'] = "松林大道",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 722,
    ['links'] = {
      ['southdown'] = 723
    },
    ['name'] = "重阳宫大门",
    ['npcs'] = { "全真教第四代弟子", "皮清玄", "piqingxuan" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 723,
    ['desc'] = "这是一个位於终南山山腰的圆坪，四周群山环抱。山脚下有一座大池。每年腊月，全真派便於此地举行大校，以考察门下弟子在这一年间的进境。往南是一条崎岖的山道。往西是一条通往峰顶的山路。往北行便是重阳宫。只见远处十馀幢道观屋宇疏疏落落的散处山间。",
    ['exits'] = { { "northup", "southdown", "westup" } },
    ['links'] = {
      ['northup'] = 722,
      ['southdown'] = 761,
      ['westup'] = 724
    },
    ['name'] = "大校场",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 724,
    ['desc'] = "这是一条非常崎岖难行的山路，一路蜿蜒盘山ㄦ上，沿途均是葱郁的古柏山林，蔚然森秀。在此处可眺望终南山的景色，只见山险岭峻，山川毓秀，不少鸟ㄦ在枝头高声啼唱不绝。往北下是草堂寺。往西上是一条山路。往东是一块广大的空地。往西北通往后山下。",
    ['exits'] = { { "eastdown", "northdown", "northwest", "westup" } },
    ['links'] = {
      ['eastdown'] = 723,
      ['northdown'] = 752,
      ['northwest'] = 745,
      ['westup'] = 725
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 725,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往东下和北上各是一条山路。往南下是白马潭。",
    ['exits'] = { { "eastdown", "northup", "southdown" } },
    ['links'] = {
      ['eastdown'] = 724,
      ['northup'] = 727,
      ['southdown'] = 726
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 726,
    ['links'] = {
      ['northup'] = 725
    },
    ['name'] = "白马潭",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 727,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往南下和西上各是一条山路。",
    ['exits'] = { { "southdown", "westup" } },
    ['links'] = {
      ['southdown'] = 725,
      ['westup'] = 728
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 728,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往东下和西上各是一条山路。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 727,
      ['westup'] = 729
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 729,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往东下和南上各是一条山路。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 728,
      ['southup'] = 730
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 730,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往北下是一条山路。往东上就是终南山主峰。",
    ['exits'] = { { "eastup", "northdown" } },
    ['links'] = {
      ['eastup'] = 731,
      ['northdown'] = 729
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 731,
    ['links'] = {
      ['southdown'] = 732,
      ['westdown'] = 730
    },
    ['name'] = "终南山主峰",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 732,
    ['desc'] = "这条山路盘终南山主峰而上，山路贴着石璧凿出，只容一人可过，形势极为险峻。往远处望去。群山环绕，列於脚下，百里美景尽收眼底，顿时令人豪气陡声，想要长啸一声。往南下是一片空地。往北上就是终南山主峰。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 731,
      ['southdown'] = 733
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 733,
    ['desc'] = "这是终南山山腰处的一块空地，地势平坦。北面一条小路直攀山璧而上，通往是终南山主峰。南边和西边一大片密林，只闻阵阵琴声自林中传出。往北是一条山路。往南和西各有一条小径。",
    ['exits'] = { { "northup", "south", "west" } },
    ['links'] = {
      ['northup'] = 732,
      ['south'] = 744,
      ['west'] = 734
    },
    ['name'] = "空地",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 734,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。只见一块石碑(shibei)立在当眼ㄦ处。往东是一块空地。其它方向尽是茂密的树林。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 733,
      ['south'] = 742,
      ['west'] = 735
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 735,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。往南是一座古墓。其它方向尽是茂密的树林。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 734,
      ['south'] = 741,
      ['west'] = 736
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 736,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。不论往哪ㄦ走尽是茂密的树林。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 735,
      ['south'] = 737
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 737,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。只见一块石碑(shibei)立在当眼ㄦ处。往东是一座古墓。其它方向尽是茂密的树林。往西是黄沙岭。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 741,
      ['north'] = 736,
      ['south'] = 739,
      ['west'] = 738
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 738,
    ['links'] = {
      ['east'] = 737
    },
    ['name'] = "黄沙岭",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 739,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。不论往哪ㄦ走尽是茂密的树林。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 740,
      ['north'] = 737
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 740,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。往北是一座古墓。其它方向尽是茂密的树林。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 743,
      ['north'] = 741,
      ['west'] = 739
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 741,
    ['links'] = {
      ['east'] = 742,
      ['move shi;enter'] = 2381,
      ['north'] = 735,
      ['south'] = 740,
      ['west'] = 737
    },
    ['name'] = "古墓",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 742,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。往西是一座古墓。其它方向尽是茂密的树林。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 744,
      ['north'] = 734,
      ['south'] = 743,
      ['west'] = 741
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 743,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。不论往哪ㄦ走尽是茂密的树林。附近有一团花丛。",
    ['exits'] = { { "north", "northeast", "west" } },
    ['links'] = {
      ['north'] = 742,
      ['northeast'] = 744,
      ['west'] = 740
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 744,
    ['desc'] = "走在林中，你只闻铮铮琴声，一股淡淡白烟，带着极甜的花香，自密林深处传出。一群乳白色的蜜蜂在你身旁飞来飞去。只见一块石碑(shibei)立在当眼ㄦ处。往东是一块空地。其它方向尽是茂密的树林。",
    ['exits'] = { { "north", "southwest", "west" } },
    ['links'] = {
      ['north'] = 733,
      ['southwest'] = 743,
      ['west'] = 742
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 745,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。有时峭壁边必须面贴山璧，侧身而过。尤其当山凤吹来时，更需特别小心，不然一失足，就要掉进万丈深渊了。往东南是一块广大的空地。往北下通往后山脚，远远可以望见一个较大的湖。",
    ['exits'] = { { "northdown", "southeast" } },
    ['links'] = {
      ['northdown'] = 746,
      ['southeast'] = 724
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 746,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。有时峭壁边必须面贴山璧，侧身而过。尤其当山凤吹来时，更需特别小心，不然一失足，就要掉进万丈深渊了。往北下通往后山脚，远远可以望见一个较大的湖。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 747,
      ['southup'] = 745
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 747,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往北、南各有一条小径。",
    ['exits'] = { { "north", "southup" } },
    ['links'] = {
      ['north'] = 748,
      ['southup'] = 746
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 748,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往北、南各有一条小径。",
    ['exits'] = { { "northdown", "south" } },
    ['links'] = {
      ['northdown'] = 749,
      ['south'] = 747
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 749,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往北、南各有一条小径。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 750,
      ['southup'] = 748
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 750,
    ['desc'] = "此段山路是通往后山脚。往南上是一大片树林。往北下可以望见一个较大的湖。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 751,
      ['southup'] = 749
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 751,
    ['links'] = {
      ['southup'] = 750
    },
    ['name'] = "太乙池",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 752,
    ['links'] = {
      ['north'] = 753,
      ['southup'] = 724
    },
    ['name'] = "草堂寺",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 753,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛。往西北是一条阴森森的小径。往南是一间小寺。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 754,
      ['south'] = 752
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 754,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛。往西北和东南各是一条阴森森的小径。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 755,
      ['southeast'] = 753
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 755,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛。往西北和东南各是一条阴森森的小径。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 756,
      ['southeast'] = 754
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 756,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛。往东北和东南各是一条阴森森的小径。",
    ['exits'] = { { "northeast", "southeast" } },
    ['links'] = {
      ['northeast'] = 757,
      ['southeast'] = 755
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 757,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛，往西似乎有座山洞。往北和西南各是一条阴森森的小径。",
    ['exits'] = { { "northup", "southwest", "west" } },
    ['links'] = {
      ['northup'] = 759,
      ['southwest'] = 756,
      ['west'] = 758
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 758,
    ['links'] = {
      ['east'] = 757
    },
    ['name'] = "玉虚洞",
    ['npcs'] = { "王志坦", "wangzhidan" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 759,
    ['desc'] = "这後山小路蜿蜒於终南山区中，也不知通往何处。只见浓荫蔽天，越走越是阴森，越行越是荒凉，不时还有野兽吼声传来，令人心中发毛，往东是个小门。往南是一条阴森森的小径。",
    ['exits'] = { { "east", "southdown" } },
    ['links'] = {
      ['east'] = 760,
      ['southdown'] = 757
    },
    ['name'] = "後山小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 760,
    ['desc'] = "这是厨房後的一个小院子。不远的围墙那ㄦ，一扇小门正关着。出了小门後就是後山了。往南是厨房。往西是後山。",
    ['esc'] = 759,
    ['exits'] = { { "south", "west" }, { "west" } },
    ['links'] = {
      ['open door;south'] = 791,
      ['west'] = 759
    },
    ['name'] = "小院子",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 761,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。有时峭壁边必须面贴山璧，侧身而过。尤其当山凤吹来时，更需特别小心，不然一失足，就要掉进万丈深渊了。往北是一块广大的空地。往南下是一块巨岩。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 723,
      ['southdown'] = 762
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 762,
    ['links'] = {
      ['northup'] = 761,
      ['southdown'] = 763
    },
    ['name'] = "老妪岩",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 763,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往北、南、和东各有一条小径。",
    ['exits'] = { { "eastdown", "northup", "south" } },
    ['links'] = {
      ['eastdown'] = 772,
      ['northup'] = 762,
      ['south'] = 764
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 764,
    ['links'] = {
      ['north'] = 763,
      ['southeast'] = 766,
      ['west'] = 765
    },
    ['name'] = "神禾原",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 765,
    ['links'] = {
      ['east'] = 764
    },
    ['name'] = "佛爷掌",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 766,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往西北和往东各有一条小径。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 767,
      ['northwest'] = 764
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 767,
    ['links'] = {
      ['south'] = 768,
      ['west'] = 766
    },
    ['name'] = "抱子岩",
    ['npcs'] = { "陈志益", "chenzhiyi" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 768,
    ['desc'] = "这位於终南山间的一大片树林，生的颇为茂密。走在其间，只听得脚下沙沙的落叶声，四周昏昏暗暗的，不时几道日光穿过浓密的枝头，投射而下。偶而远处几声兽吼声，更添了一份神秘感。往北和往南各有一条小径。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 767,
      ['southdown'] = 769
    },
    ['name'] = "树林",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 769,
    ['desc'] = "这是一条非常崎岖难行的山路，一路蜿蜒盘山ㄦ上，沿途均是葱郁的古柏山林，蔚然森秀。在此处可眺望终南山的景色，只见山险岭峻，山川毓秀，不少鸟ㄦ在枝头高声啼唱不绝。往南下是两块耸天而立的巨石。往北是一片蓊郁的山林。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 768,
      ['southdown'] = 770
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 770,
    ['links'] = {
      ['eastdown'] = 771,
      ['northup'] = 769
    },
    ['name'] = "日月岩",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 771,
    ['desc'] = "这是一条非常崎岖难行的山路，一路蜿蜒盘山ㄦ上，沿途均是葱郁的古柏山林，蔚然森秀。在此处可眺望终南山的景色，只见山险岭峻，山川毓秀，不少鸟ㄦ在枝头高声啼唱不绝。往东下是莲花寺。往西上是一条山路。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 812,
      ['westup'] = 770
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 772,
    ['links'] = {
      ['westup'] = 763
    },
    ['name'] = "黑凤洞",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 773,
    ['desc'] = "这里是重阳宫的前殿接引殿。殿内青砖铺地，两边各放一红木供桌，陈列香烛，以供叩拜。南面是一道三丈来高的朱红杉木包铜大门(door)。",
    ['exits'] = { { "south", "north" }, { "north" } },
    ['links'] = {
      ['north'] = 774,
      ['open door;south'] = 722
    },
    ['name'] = "接引殿",
    ['npcs'] = { "尹志平", "yinzhiping" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 774,
    ['desc'] = "穿过接引殿，面前三道平行的青石台阶通向前方的一个高台。台阶上精工镂刻着麒麟，玄龟，松鹤等瑞兽，形态逼真动人。高台正中方着个二人高的青铜大香炉，前面摆着个香台，几位香客正在虔诚谟拜。再往前就是三清殿。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 775,
      ['south'] = 773
    },
    ['name'] = "台阶",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 775,
    ['desc'] = "这里是重阳宫的三清殿，是全真教会客的地点。供着元始天尊、太上道君和太上老君的神像。正中间是个敬香的大香案，靠墙放着几张太师椅，地上放着几个蒲团。东西两侧是走廊，北边是广场，南边通往山门殿。",
    ['exits'] = { { "east", "north", "southdown", "west" } },
    ['links'] = {
      ['east'] = 811,
      ['north'] = 777,
      ['southdown'] = 774,
      ['west'] = 776
    },
    ['name'] = "三清殿",
    ['npcs'] = { "王处一", "wangchuyi" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 776,
    ['links'] = {
      ['east'] = 775
    },
    ['name'] = "重阳宫西侧殿",
    ['npcs'] = { "道童", "daotong" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 777,
    ['desc'] = "这里是三清殿后面的广场，地上铺着青砖。正前方有一道台阶，通往重阳宫广宁殿。殿前有个丈许高的大香炉，香炉前的香台上，红烛高烧，香烟飘绕。广场上有几个小道士正在练功。往北是广宁殿。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 778,
      ['south'] = 775
    },
    ['name'] = "广场",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 778,
    ['links'] = {
      ['east'] = 810,
      ['north'] = 781,
      ['south'] = 777,
      ['west'] = 779
    },
    ['name'] = "广宁殿",
    ['npcs'] = { "郝大通", "haodatong" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 779,
    ['desc'] = "你走在一条走廊上，东边是广宁殿，西边有一座丹房，丹房有一扇门(men)，可是却紧闭着。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 778,
      ['north'] = 780
    },
    ['name'] = "西厢走廊",
    ['npcs'] = { "王志谨", "wangzhijin" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 780,
    ['desc'] = "这里是重阳宫的练功场，地上铺着青砖。中央立着几个木头人(mutouren)。有几个小道士正在练功。往东是广场。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 781,
      ['south'] = 779
    },
    ['name'] = "练功场",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 781,
    ['links'] = {
      ['east'] = 809,
      ['northup'] = 782,
      ['south'] = 778,
      ['west'] = 780
    },
    ['name'] = "重阳宫广场",
    ['npcs'] = { "姬清虚", "jiqingxu" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 782,
    ['links'] = {
      ['north'] = 795,
      ['northeast'] = 786,
      ['southdown'] = 781,
      ['west'] = 783
    },
    ['name'] = "重阳宫长春殿",
    ['npcs'] = { "丘处机", "qiuchuji" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 783,
    ['desc'] = "你走在一条走廊上，再往前就是养心殿。东面通往长春殿。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 782,
      ['west'] = 784
    },
    ['name'] = "走廊",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 784,
    ['desc'] = "青石台阶通向西边的一个宫殿。台阶上精工镂刻着麒麟，玄龟，松鹤等瑞兽，形态逼真动人。再往前就是养心殿。东面有一条小路通往长春殿。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 783,
      ['kill zhang zhiguang;westup'] = 785
    },
    ['name'] = "台阶",
    ['npcs'] = { "张志光", "zhangzhiguang" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 785,
    ['desc'] = "这里是重阳宫的养心殿。正中间是个敬香的大香案，地上放着几个蒲团。养心殿四周是密密的竹林，环境十分幽雅，是全真宫真人们修身养性的地方。据说在这里打坐、吐呐可以事半功倍。东面有一条小路通往长春殿。",
    ['exits'] = { { "eastdown" } },
    ['links'] = {
      ['eastdown'] = 784
    },
    ['name'] = "养心殿",
    ['npcs'] = { "孙不二", "sunbuer" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 786,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往西南是重阳宫大殿。往北和往东各是一条小径。",
    ['exits'] = { { "east", "north", "southwest" } },
    ['links'] = {
      ['east'] = 804,
      ['north'] = 787,
      ['southwest'] = 782
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 787,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往北和往南各是一条小径。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 788,
      ['south'] = 786
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 788,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往北是演武厅。往西和往南各是一条小径。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 797,
      ['south'] = 787,
      ['west'] = 789
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 789,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往南和往东各是一条小径。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 788,
      ['south'] = 790
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 790,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉。不远处一个伙工正在劈柴，看他那一劈一砍，颇具武功架势，有可能是个会家子呢。往西是厨房。往北是一条小径。往南是重阳宫后殿.",
    ['esc'] = 789,
    ['exits'] = { { "south", "north", "west" }, { "north", "west" } },
    ['links'] = {
      ['north'] = 789,
      ['open door;south'] = 792,
      ['west'] = 791
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 791,
    ['desc'] = "这里位於山间僻静处。两三个伙工正忙着准备食物，没时间理你。只见那灶上一个蒸笼，正冒着腾腾热气，不知蒸了什麽东西。旁边几个水缸，盛满了清水。几个葫芦挂在墙上。北边一堆干柴後，一扇小门半掩着，不知通向何处。往东是一条小径。往北可出小门。",
    ['exits'] = { { "north", "east" }, { "east" } },
    ['links'] = {
      ['east'] = 790,
      ['open door;north'] = 760
    },
    ['name'] = "厨房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 792,
    ['links'] = {
      ['open door;north'] = 790,
      ['southdown'] = 793
    },
    ['name'] = "重阳宫後殿",
    ['npcs'] = { "马钰", "mayu" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 793,
    ['desc'] = "穿过大殿，面前三道平行的青石台阶通向前方的一个高台。台阶上精工镂刻着麒麟，玄龟，松鹤等瑞兽，形态逼真动人。高台正中方着个二人高的青铜大香炉，前面摆着个香台，几位香客正在虔诚膜拜。再往前就是后殿。",
    ['exits'] = { { "east", "northup", "southup" } },
    ['links'] = {
      ['east'] = 796,
      ['northup'] = 792,
      ['southup'] = 794
    },
    ['name'] = "台阶",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 794,
    ['links'] = {
      ['northdown'] = 793,
      ['southdown'] = 795
    },
    ['name'] = "长生殿",
    ['npcs'] = { "刘处玄", "liuchuxuan" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 795,
    ['desc'] = "穿过大殿，面前三道平行的青石台阶通向前方的一个高台。台阶上精工镂刻着麒麟，玄龟，松鹤等瑞兽，形态逼真动人。高台正中放着个二人高的青铜大香炉，前面摆着个香台，几位香客正在虔诚谟拜。再往前就是长生殿。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 794,
      ['south'] = 782
    },
    ['name'] = "台阶",
    ['npcs'] = { "进香客", "jinxiangke" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 796,
    ['desc'] = "这里是一个宽阔的广场，青石铺成的地板被全真道士打扫的干干净净，广场正中立着一座石碑(bei)。上面密密麻麻地刻着小字。石碑旁边坐着一个木头人，五心向天，形象逼真，怀中抱着一柄拂尘。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 793
    },
    ['name'] = "广场",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 797,
    ['links'] = {
      ['east'] = 802,
      ['north'] = 801,
      ['south'] = 788,
      ['west'] = 798
    },
    ['name'] = "演武厅",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 798,
    ['desc'] = "这静室空荡荡的，只有几个垫子放在一旁，给弟子打坐练功用。这ㄦ是严禁说话的，所以弟子们都轻声轻脚的走动，以免打扰了他人的静修。往东是演武厅，往北通往女厢房。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 797,
      ['north'] = 799
    },
    ['name'] = "静室",
    ['npcs'] = { "程瑶迦", "chengyaojia" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 799,
    ['desc'] = "练功房是供弟子修练内功，或研读武学书籍之处。房内并无特别摆设，以免弟子行功时分心，耽误了进度。北边是女厢房。南边是静室。",
    ['esc'] = 798,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 800,
      ['south'] = 798
    },
    ['name'] = "练功房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 800,
    ['desc'] = "这ㄦ是女厢房。虽然全真教的女弟子不多，但在清净散人孙不二的指导下，也能不让须眉。这ㄦ和男弟子寝室布置的大同小异，几张木床和一张桌子，床上的被子折的整整齐齐，并且还有一股香香的味道。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 799
    },
    ['name'] = "女厢房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 801,
    ['desc'] = "这里是重阳宫的兵器房，墙上各处挂了许多长剑，短剑，竹剑和拂尘。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 797
    },
    ['name'] = "兵器房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 802,
    ['desc'] = "练功房是供弟子修练内功，或研读武学书籍之处。房内并无特别摆设，以免弟子行功时分心，耽误了进度。东边是男厢房。西边是演武厅。",
    ['esc'] = 797,
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 803,
      ['west'] = 797
    },
    ['name'] = "练功房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 803,
    ['desc'] = "这ㄦ是男厢房，打埽的极是干净。虽然布置简单，却也给人一种温暖的感觉。房中几张木床和一张桌子，几个弟子正在蒙头大睡。往西是演武厅。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 802
    },
    ['name'] = "男厢房",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 804,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往北和往西各是一条小径。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 805,
      ['west'] = 786
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 805,
    ['desc'] = "这全真教的後院面积颇为广大，殿宇散於山间，山上遍植松杉翠林，泉水淙淙，环境清幽肃静，小径曲回通幽。走到宁静处，只闻枝头鸟啼，给人一种闲适的感觉，不少弟子於山林间找寻密处，打坐练功。往北是一座三层高的楼阁。往南是一条小径。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 806,
      ['south'] = 804
    },
    ['name'] = "院内小径",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 806,
    ['desc'] = "这里是重阳宫外不远的藏经阁，不少教内的书典便是存放在此。只见这三层高的建筑，檐角高卷，恍如临流画舫，甚是精巧美观。往南是一条小径。",
    ['exits'] = { { "south", "up" } },
    ['links'] = {
      ['south'] = 805,
      ['up'] = 807
    },
    ['name'] = "藏经阁",
    ['npcs'] = { "李志常", "lizhichang" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 807,
    ['desc'] = "这里是重阳宫藏经阁二楼，不少教内的书典便是存放在此。只见靠墙处是一排排书架，摆满了道教的典籍。中央有一个长方形的大桌子，上面也堆满了书。一个道童正在整理书籍。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 806,
      ['kill tan chuduan;up'] = 808
    },
    ['name'] = "藏经阁二楼",
    ['npcs'] = { "谭处端", "tanchuduan" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 808,
    ['links'] = {
      ['down'] = 807
    },
    ['name'] = "藏经阁三楼",
    ['npcs'] = { "王志伟", "wangzhiwei" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 809,
    ['desc'] = "这里是重阳宫的练功场，地上铺着青砖。练功场吊着几个沙袋(shadai)。有几个小道士正在练功。往西是广场。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 810,
      ['west'] = 781
    },
    ['name'] = "练功场",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 810,
    ['desc'] = "你走在一条走廊上，西边是广宁殿，东边有一座丹房，丹房有一扇门(men)，可是却紧闭着。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 809,
      ['west'] = 778
    },
    ['name'] = "东厢走廊",
    ['npcs'] = { "房志起", "fangzhiqi" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 811,
    ['links'] = {
      ['west'] = 775
    },
    ['name'] = "重阳宫东侧殿",
    ['npcs'] = { "道童", "daotong" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 812,
    ['links'] = {
      ['southdown'] = 643,
      ['westup'] = 771
    },
    ['name'] = "金莲阁",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 813,
    ['items'] = { "草料", "caoliao" },
    ['links'] = {
      ['east'] = 832,
      ['northeast'] = 830,
      ['northwest'] = 825,
      ['south'] = 814
    },
    ['name'] = "打谷场",
    ['npcs'] = { "小孩", "xiaohai" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 814,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。这是一条南北向的碎石路，往北就是村子中心的打谷场了，东面是村里唯一的青砖瓦房。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 823,
      ['north'] = 813,
      ['south'] = 815
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 815,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。这是一条南北向的碎石路，西边有一条黑黑暗暗的小巷子。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 814,
      ['south'] = 818,
      ['west'] = 816
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 816,
    ['desc'] = "这是一条黑暗、肮脏的小巷，空气中仿佛飘扬着一股罪恶的气息，西北边通向小巷深处，正人君子是不会往那边走去的。往东走就会回到村中大路了。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 815,
      ['northwest'] = 817
    },
    ['name'] = "小巷",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 817,
    ['links'] = {
      ['southeast'] = 816
    },
    ['name'] = "小巷尽头",
    ['npcs'] = { "小流氓", "punk", "地痞", "dipi" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 818,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。这是一条南北方向的碎石路，东面是一间小土房。西边有一所私塾，传出学童们朗朗读书声。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 822,
      ['north'] = 815,
      ['south'] = 820,
      ['west'] = 819
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 819,
    ['desc'] = "这是村里的一所简陋的私塾，乡下孩童便在此上课。老秀才也是这村里的人，平时除教学外，也帮村子里的老乡亲写读信件，是以非常得人尊敬。私塾里摆设简单，由几张方桌，数张凳子，将就凑合起来，倒是书架上满满都是书籍，看来老秀才也确实是有几分墨水。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 818
    },
    ['name'] = "私塾",
    ['npcs'] = { "老秀才", "laoxiucai" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 820,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。一条碎石路边有两个小孩子在玩耍，往北通向村子的中心，往南就是出村的路了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 818,
      ['south'] = 821
    },
    ['name'] = "碎石路",
    ['npcs'] = { "女孩", "girl", "男孩", "boy" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 821,
    ['links'] = {
      ['north'] = 820,
      ['south'] = 936
    },
    ['name'] = "南村口",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 822,
    ['items'] = { "公鸡", "gongji" },
    ['links'] = {
      ['west'] = 818
    },
    ['name'] = "小土房",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 823,
    ['desc'] = "这是一间很普通的青砖瓦房，但在这个小村子里已是首屈一指的「豪宅」了。这里是前厅，厅里的摆设很简单，大概是因为乡下土财主都很财迷，就算有几个钱儿，也是舍不得花。东边是个小门通向内室。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 824,
      ['west'] = 814
    },
    ['name'] = "前厅",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 824,
    ['desc'] = "这里是一间寝室，屋子中间有一张大床，床上的被褥居然是绸缎的，在这样一个小村庄里能有如此的手工的确很令人吃惊。看来这个土财主对自己并不是十分刻薄。屋里摆着几只木箱子，墙角里有一只大柜子，古色古香的韵味让你凑上前去看个仔细。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 823
    },
    ['name'] = "内室",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 825,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。东南边就是村子中心的打谷场了，西南是间民房。",
    ['exits'] = { { "northwest", "southeast", "southwest" } },
    ['links'] = {
      ['northwest'] = 827,
      ['southeast'] = 813,
      ['southwest'] = 826
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 826,
    ['desc'] = "这是一个小房间，屋子里飘着一股大葱加香粉的味道。靠墙摆着张大床，床头有个小梳妆台。",
    ['exits'] = { { "northeast" } },
    ['links'] = {
      ['northeast'] = 825
    },
    ['name'] = "民房",
    ['npcs'] = { "翠花", "cuihua" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 827,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。东北边有间小庙，庙匾上的字早已模糊不清，看不出是什麽庙了。",
    ['exits'] = { { "north", "northeast", "southeast", "west" } },
    ['links'] = {
      ['north'] = 829,
      ['northeast'] = 828,
      ['southeast'] = 825,
      ['west'] = 1402
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 828,
    ['links'] = {
      ['southwest'] = 827
    },
    ['name'] = "玄坛庙",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 829,
    ['desc'] = "这是一间十分简陋，四壁漏风的小房子，屋子里连一张象样的床都没有，只有一面门板上面铺着些干草。这屋子的主人一定是贫困潦倒，穷的叮当响。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 827
    },
    ['name'] = "民宅",
    ['npcs'] = { "穷汉", "poorman" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 830,
    ['desc'] = "这是杂货店边上的马厩，且常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 831,
      ['southwest'] = 813
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "马夫", "mafu" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 831,
    ['links'] = {
      ['south'] = 832,
      ['west'] = 830
    },
    ['name'] = "杂货店",
    ['npcs'] = { "李四", "lisi" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 832,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。这是一条东西向的碎石路，往西就是村子中心的打谷场了，南面是一间铁匠铺子，北面是家杂货店。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 834,
      ['north'] = 831,
      ['south'] = 833,
      ['west'] = 813
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 833,
    ['desc'] = "这是一间甚是简陋的铁匠铺，门口挂着一块大牌子，入门正中是个大铁砧，满地煤渣碎铁，墙上挂着几张犁头，屋子的角落里堆着几把破锄头、镰刀，靠墙放着几把新出炉的铁锤。东面有一个小门，门上挂著个破布帘。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 832
    },
    ['name'] = "铁匠铺",
    ['npcs'] = { "冯铁匠", "feng" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 834,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。这是一条东西向的碎石路，北面是间结实的民宅。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 836,
      ['north'] = 835,
      ['west'] = 832
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 835,
    ['desc'] = "这是一间很结实的房子，虽然也是间土坯房，但看的出建造的比村里其他的土坯房要好很多。墙上挂着、地下摆着一些农具。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 834
    },
    ['name'] = "民宅",
    ['npcs'] = { "地保", "dibao" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 836,
    ['desc'] = "这是一个宁静的小村子，稀稀落落的分布着几十间土坯泥房，看来村中人家不多，而且大都生活很艰辛。一条碎石路，往西通向村子的中心，往东就是出村的路了。南面是一间很简陋的草棚。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 838,
      ['south'] = 837,
      ['west'] = 834
    },
    ['name'] = "碎石路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 837,
    ['desc'] = "这是一个简单的草棚，地上摆著一堆堆的货物，上山的游客可以在这买些上山用品。草棚的墙上贴着个牌子。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 836
    },
    ['name'] = "草棚",
    ['npcs'] = { "小贩", "seller" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 838,
    ['links'] = {
      ['east'] = 839,
      ['west'] = 836
    },
    ['name'] = "东村口",
    ['npcs'] = { "男孩", "boy" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 839,
    ['desc'] = "村外的土路向前延伸，路上有些稀稀疏疏的足印，悠闲的村民挑着扁担或赶着牲畜缓缓走过。路边草丛渐密，低矮的灌木杂乱无章地排列着。巍峨的西岳华山遥遥在望。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 840,
      ['west'] = 838
    },
    ['name'] = "村外土路",
    ['npcs'] = { "野狗", "dog" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 840,
    ['desc'] = "这里离村庄很远，左右道旁都是密林，在道路上投下大片阴影，感觉甚是凉爽。一阵风紧，空中几片落叶飞舞。路旁依稀有几条小径通往林中。",
    ['exits'] = { { "east", "northeast", "southeast", "west" } },
    ['links'] = {
      ['east'] = 841,
      ['northeast'] = 1998,
      ['southeast'] = 1988,
      ['west'] = 839
    },
    ['name'] = "村外土路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 841,
    ['desc'] = "这里左右道旁仍是密林，在道路上投下大片阴影，感觉甚是凉爽。一阵风紧，空中几片落叶飞舞。路旁依稀有几条小径通往林中。前面远处隐约可闻人马喧哗。",
    ['esc'] = 840,
    ['exits'] = { { "east", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 842,
      ['northwest'] = 1998,
      ['south'] = 1988,
      ['west'] = 840
    },
    ['name'] = "村外土路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 842,
    ['desc'] = "这里是华山脚下的土路，游客们或骑马，或坐轿，兴致勃勃地前去游山玩水。五岳剑派之一的华山派便在华山玉女峰之上，故此经常可以看见身带佩剑的华山弟子。偶尔也有行色匆匆的其他江湖人士，或神采飞扬，或垂头丧气。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 921,
      ['west'] = 841
    },
    ['name'] = "村外土路",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 843,
    ['links'] = {
      ['southup'] = 859,
      ['west'] = 844
    },
    ['name'] = "黑虎岭",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 844,
    ['links'] = {
      ['east'] = 843,
      ['north'] = 858,
      ['south'] = 857,
      ['west'] = 845
    },
    ['name'] = "俯渭崖",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 845,
    ['links'] = {
      ['east'] = 844,
      ['westdown'] = 846
    },
    ['name'] = "仙人桥",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 846,
    ['links'] = {
      ['eastup'] = 845,
      ['northdown'] = 847
    },
    ['name'] = "百尺峡",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 847,
    ['links'] = {
      ['northdown'] = 848,
      ['southup'] = 846
    },
    ['name'] = "千尺幢",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 848,
    ['links'] = {
      ['southup'] = 847,
      ['westdown'] = 849
    },
    ['name'] = "回心石",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 849,
    ['links'] = {
      ['eastup'] = 848,
      ['northdown'] = 851,
      ['southwest'] = 850
    },
    ['name'] = "青柯坪",
    ['npcs'] = { "游人", "youren", "江湖豪客", "jianghuhaoke" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 850,
    ['links'] = {
      ['northeast'] = 849
    },
    ['name'] = "通仙观",
    ['npcs'] = { "游人", "youren" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 851,
    ['links'] = {
      ['northwest'] = 852,
      ['southup'] = 849
    },
    ['name'] = "莎萝坪",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 852,
    ['desc'] = "向上已经来到石门，这里向北隐约可望见渭河、泾水和黄河。向南便是莎萝坪。陡峭的山势逐渐显露锋芒，开始没有了平路可走。山回路转，青石台阶鳞次栉比，尽管凉风阵阵，颇有寒意，但你还是一身身的出汗。",
    ['exits'] = { { "northdown", "southeast" } },
    ['links'] = {
      ['northdown'] = 853,
      ['southeast'] = 851
    },
    ['name'] = "石门",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 853,
    ['links'] = {
      ['north'] = 854,
      ['southup'] = 852
    },
    ['name'] = "毛女洞",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 854,
    ['links'] = {
      ['east'] = 856,
      ['north'] = 855,
      ['south'] = 853,
      ['west'] = 921
    },
    ['name'] = "五里关",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 855,
    ['links'] = {
      ['south'] = 854
    },
    ['name'] = "西岳庙",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 856,
    ['links'] = {
      ['west'] = 854
    },
    ['name'] = "山洪瀑布",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 857,
    ['links'] = {
      ['north'] = 844
    },
    ['name'] = "聚仙台",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 858,
    ['links'] = {
      ['south'] = 844
    },
    ['name'] = "群仙观",
    ['npcs'] = { "游人", "youren" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 859,
    ['links'] = {
      ['northdown'] = 843,
      ['southup'] = 860
    },
    ['name'] = "老君沟",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 860,
    ['links'] = {
      ['northdown'] = 859,
      ['northeast'] = 918,
      ['southup'] = 861
    },
    ['name'] = "猢狲愁",
    ['npcs'] = { "小猴子", "monkey", "大马猴", "mahou" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 861,
    ['links'] = {
      ['northdown'] = 860,
      ['southup'] = 862
    },
    ['name'] = "仙人砭",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 862,
    ['links'] = {
      ['northdown'] = 861,
      ['southup'] = 863
    },
    ['name'] = "上天梯",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 863,
    ['links'] = {
      ['northdown'] = 862,
      ['southup'] = 864
    },
    ['name'] = "阎王砭",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 864,
    ['links'] = {
      ['northdown'] = 863,
      ['southup'] = 865
    },
    ['name'] = "苍龙岭",
    ['npcs'] = { "江湖豪客", "jianghuhaoke" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 865,
    ['links'] = {
      ['northdown'] = 864,
      ['southup'] = 866
    },
    ['name'] = "通天门",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 866,
    ['desc'] = "此地峰岩险峻陡峭，如刀劈斧剁一般。在山巅石子中有一大丫口，左边直立着一块巨石，右边是山脊。那丫口上面，又横着一块扁石，如同门楣一样。《说铃》记述：「南峰下有峡曰天门，西出当南峰之背。」",
    ['exits'] = { { "east", "northdown", "west" } },
    ['links'] = {
      ['east'] = 898,
      ['northdown'] = 865,
      ['west'] = 867
    },
    ['name'] = "南天门",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 867,
    ['links'] = {
      ['east'] = 866,
      ['southwest'] = 868
    },
    ['name'] = "无上洞",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 868,
    ['desc'] = "这里是华山的中峰，玉女峰。玉女峰地势略为平缓，不似其它四峰般险峻，江湖上赫赫有名的华山剑派就在此处。东边有所小小的庙宇，那就是玉女祠了。南面稀稀落落有十几间房子，是华山派的地方，闲杂游客最好别往那里去。",
    ['exits'] = { { "east", "northeast", "northup", "south", "westdown" } },
    ['links'] = {
      ['east'] = 897,
      ['northeast'] = 867,
      ['northup'] = 893,
      ['south'] = 872,
      ['westdown'] = 869
    },
    ['name'] = "玉女峰",
    ['npcs'] = { "小猴子", "monkey", "大马猴", "mahou" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 869,
    ['desc'] = "这是一条通向华山后山的小路。沿途风景极之清幽，参天古树，拔地而起，两旁百花争艳。令人留连忘返。",
    ['exits'] = { { "eastup", "southdown" } },
    ['links'] = {
      ['eastup'] = 868,
      ['southdown'] = 870
    },
    ['name'] = "小山路",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 870,
    ['desc'] = "小路顺着山脊一路蜿蜒而下至华山后山里。此处是华山前辈避世之处，轻易见不得人迹。就连华山弟子若是不得传招，也不能来此。南方的几栋小屋，便是华山前辈的居所。",
    ['exits'] = { { "northup", "west" } },
    ['links'] = {
      ['kill shi daizi;west'] = 871,
      ['northup'] = 869
    },
    ['name'] = "小山路",
    ['npcs'] = { "施戴子", "shidaizi" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 871,
    ['links'] = {
      ['east'] = 870
    },
    ['name'] = "华山小筑",
    ['npcs'] = { "高老者", "gaolao", "矮老者", "ailao" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 872,
    ['desc'] = "这里是华山派的练武场，有许多华山派弟子在此习武练剑。南边的房屋门上挂着一块匾，上书「有所不为轩」，是华山掌门及众弟子的居所。西边有个兵器房。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['kill lao denuo;south'] = 874,
      ['kill lao denuo;west'] = 873,
      ['north'] = 868
    },
    ['name'] = "练武场",
    ['npcs'] = { "劳德诺", "laodenuo" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 873,
    ['desc'] = "这里就是华山派的兵器房，房间内堆放了各种各样的武器。因为华山一派以剑为主，所以墙上各处挂了许多长剑，短剑和竹剑。墙角把了几把钢刀。",
    ['exits'] = { { "east" } },
    ['items'] = { "竹剑", "zhujian", "长剑", "changjian", "短剑", "duanjian", "钢刀", "blade" },
    ['links'] = {
      ['east'] = 872
    },
    ['name'] = "兵器房",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 874,
    ['desc'] = "这是华山掌门岳不群的居所「有所不为轩」，此处是前厅，厅上挂着「正气堂」三字匾额。厅中很宽敞，却没什么摆设，靠墙放着两把交椅，这里是岳不群议事、授徒的地方，后面则是个花园。客厅东面有间偏厅。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 891,
      ['north'] = 872,
      ['south'] = 875
    },
    ['name'] = "客厅",
    ['npcs'] = { "岳不群", "yuebuqun" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 875,
    ['desc'] = "这是一个园子，庭院清幽，异种花卉甚是不少。百花争放，山石古拙，杨柳垂清，苍松翠竹，景致煞是宜人。清澈的溪流旁耸立着一座小亭子，潺潺溪水向西南流去。",
    ['exits'] = { { "east", "north", "south", "southwest", "west" } },
    ['links'] = {
      ['east'] = 890,
      ['north'] = 874,
      ['south'] = 879,
      ['southwest'] = 878,
      ['west'] = 876
    },
    ['name'] = "花园",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 876,
    ['esc'] = 875,
    ['links'] = {
      ['east'] = 875,
      ['kill yue lingshan;west'] = 877
    },
    ['name'] = "西廊",
    ['npcs'] = { "岳灵姗", "yuelingshan" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 877,
    ['desc'] = "厨房四周摆有几张桌子和椅子，几个女弟子正忙着烧饭煮菜。饭菜的香气，令人垂涎欲滴，还是赶快找个位子坐下，请负责弟子端上饭菜茶水吧！",
    ['exits'] = { { "east" } },
    ['items'] = { "粗磁大碗", "wan", "眉毛酥", "meimaosu" },
    ['links'] = {
      ['east'] = 876
    },
    ['name'] = "厨房",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 878,
    ['links'] = {
      ['east'] = 879,
      ['northeast'] = 875
    },
    ['name'] = "假山小池",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 879,
    ['desc'] = "这里是华山派的后院，里面是华山弟子的居室和练功房。华山派总所倚山而建，地势险峻，往东便是悬崖。西面是另一个小花院，有假山小池，景色怡人，颇有江南林园的特色。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 889,
      ['kill lu dayou;south'] = 880,
      ['north'] = 875,
      ['west'] = 878
    },
    ['name'] = "后院",
    ['npcs'] = { "陆大有", "ludayou" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 880,
    ['desc'] = "铺着木板的走廊贯穿东西两方面，南边是另一间偏厅。四周非常宁静，可闻吱吱鸟语和唧唧虫鸣，一片祥和。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 887,
      ['north'] = 879,
      ['south'] = 883,
      ['west'] = 881
    },
    ['name'] = "走廊",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 881,
    ['desc'] = "走廊向西伸延过去。旁边有一大片盛开的花朵，随风摇曳，散发阵阵幽香。不远处边是华山女弟子的休息室。",
    ['exits'] = { { "east", "west", "south" }, { "east", "west" } },
    ['links'] = {
      ['east'] = 880,
      ['open door;south'] = 884,
      ['west'] = 882
    },
    ['name'] = "走廊",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 882,
    ['desc'] = "这里是西向走廊的尽头，南边的房间便女弟子的休息室。西边远望过去是一片片包裹在白云里的崇峻峭壁，隐约可见有条瀑布自峰顶一泻而下，景色气象万千。",
    ['exits'] = { { "east" }, { "south", "east" } },
    ['links'] = {
      ['east'] = 881,
      ['open door;south'] = 2038
    },
    ['name'] = "走廊",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 883,
    ['desc'] = "这是华山内院的偏厅。厅里摆设简单，只有一张桌子和几张椅子，墙上挂着几幅图画。厅子的东西边各为练功房，是华山弟子静坐练功的地方。",
    ['esc'] = 880,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['kill ning zhongze;east'] = 886,
      ['kill ning zhongze;south'] = 885,
      ['kill ning zhongze;west'] = 884,
      ['north'] = 880
    },
    ['name'] = "偏厅",
    ['npcs'] = { "宁中则", "ningzhongze" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 884,
    ['desc'] = "练功房是供华山弟子修练内功，或研读武学书籍之处。房内并无特别摆设，以免弟子行功时分心，耽误了进度。西边是女弟子休息室。",
    ['exits'] = { { "north", "east" }, { "north", "east", "west" }, { "east" } },
    ['links'] = {
      ['east'] = 883,
      ['open door;north'] = 881,
      ['open west;west'] = 2038
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 885,
    ['desc'] = "这里是岳不群的寝室，岳不群在江湖上人称「君子剑」，他虽为一大派掌门，可他的卧室却布置的很简单。除了一张床，几只箱子，墙角有张化妆台，只有靠墙一张红木书桌还显得略有气派。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 883
    },
    ['name'] = "寝室",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 886,
    ['desc'] = "练功房是供华山弟子修练内功，或研读武学书籍之处。房内并无特别摆设，以免弟子行功时分心，耽误了进度。东边是男弟子休息室。",
    ['exits'] = { { "west", "north" }, { "west", "north", "east" }, { "west" } },
    ['links'] = {
      ['open door;north'] = 887,
      ['open east;east'] = 2037,
      ['west'] = 883
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 887,
    ['desc'] = "走廊向东伸延过去。旁边有一大丛翠茂的竹子，环境十分清幽。不远处边是华山男弟子的休息室。",
    ['exits'] = { { "east", "west", "south" }, { "east", "west" } },
    ['links'] = {
      ['east'] = 888,
      ['open door;south'] = 886,
      ['west'] = 880
    },
    ['name'] = "走廊",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 888,
    ['desc'] = "这里是走廊的尽头，南边连着的房间便是男弟子的休息室。东边却是一片险峻的悬崖。放眼望去，犹如置身云海之间，另人胸怀大畅。",
    ['exits'] = { { "west" }, { "west", "south" } },
    ['links'] = {
      ['open door;south'] = 2037,
      ['west'] = 887
    },
    ['name'] = "走廊",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 889,
    ['desc'] = "这里是地势险恶的华山悬崖。此崖下临深渊，自渊口下望，黑黝黝的深不见底。纵使悬崖前后风景清幽，但因地势实在太险，山石滑溜异常，极易掉入深渊，因此就连华山弟子都不常驻足于此。悬崖边上有个巨大的岩石，甚是突兀。此地处处断石残壁，像似经历过剧烈的打斗。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 879
    },
    ['name'] = "悬崖",
    ['tags'] = {},
    ['zone'] = "华山"
  },
{
    ['room_id'] = 890,
    ['links'] = {
      ['kill liang fa;east'] = 892,
      ['north'] = 891,
      ['west'] = 875
    },
    ['name'] = "东廊",
    ['npcs'] = { "梁发", "liangfa" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 891,
    ['desc'] = "偏厅里供奉着华山历代祖师的神位。正中神案的墙上是华山派开山祖师风祖师的画像。画中人物神情清隽，非常传神。神案上香炉里插着三柱清香，香烟袅袅上升，散发着一股檀香味。南面有扇门通往外面的走廊。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 890,
      ['west'] = 874
    },
    ['name'] = "偏厅",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 892,
    ['desc'] = "这里是华山书院，靠墙是一排书架，摆满了书籍。右侧有张书桌，桌上四宝俱备。书院经常有人打扫，十分干净整齐。",
    ['exits'] = { { "west" } },
    ['items'] = { "《紫氤吟诀谱》", "ziyinjuepu", "《正气诀诀谱》", "zhengqijuepu" },
    ['links'] = {
      ['west'] = 890
    },
    ['name'] = "书院",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 893,
    ['desc'] = "这是一条通向玉女峰绝顶上危崖的山路。一路上来，草木越来越少，与华山草木清华，景色极幽的特色成对比。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['kill gao genming;northup'] = 894,
      ['southdown'] = 868
    },
    ['name'] = "山路",
    ['npcs'] = { "高根明", "gaogenming" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 894,
    ['desc'] = "走完这条小径，便能到达峰顶的思过崖。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 895,
      ['southdown'] = 893
    },
    ['name'] = "小径",
    ['tags'] = {},
    ['zone'] = "华山"
  },
{
    ['room_id'] = 895,
    ['links'] = {
      ['enter'] = 896,
      ['southdown'] = 894
    },
    ['name'] = "思过崖",
    ['tags'] = {},
    ['zone'] = "华山"
  },
{
    ['room_id'] = 896,
    ['desc'] = "山洞内有块光溜溜的大石，不知道曾有多少华山派的前辈在此思过面壁，以致这块大石竟被坐得滑溜。石壁左侧刻着「风清扬」三个大字，是以利器所刻，笔划苍劲，深有半寸。这三字刻得劲力非凡，想必其人武功一定十分了得。",
    ['exits'] = { { "out" }, { "out", "enter" } },
    ['links'] = {
      ['mianbi;wield sword;strike wall;enter'] = 1953,
      ['out'] = 895
    },
    ['name'] = "山洞",
    ['tags'] = {},
    ['zone'] = "华山"
  },
{
    ['room_id'] = 897,
    ['links'] = {
      ['west'] = 868
    },
    ['name'] = "玉女祠",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 898,
    ['links'] = {
      ['eastup'] = 914,
      ['southwest'] = 899,
      ['west'] = 866
    },
    ['name'] = "迎阳门",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 899,
    ['links'] = {
      ['northeast'] = 898,
      ['southwest'] = 900
    },
    ['name'] = "紫气台",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 900,
    ['links'] = {
      ['northeast'] = 899,
      ['southwest'] = 901
    },
    ['name'] = "长空栈道",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 901,
    ['links'] = {
      ['east'] = 912,
      ['northeast'] = 900,
      ['south'] = 911,
      ['west'] = 902
    },
    ['name'] = "落雁峰",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 902,
    ['links'] = {
      ['east'] = 901,
      ['west'] = 903
    },
    ['name'] = "金天宫",
    ['npcs'] = { "老道士", "laodaoshi" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 903,
    ['desc'] = "这里便是华山西峰，峰巅有巨石形状好似花瓣，古代文人多称其为莲花瓣、芙蓉峰。你在这里极目远眺，只见四周群山起伏，云霞四披，周野屏开，黄渭曲流，置身其中若入仙乡神府，万种俗念一扫而空。南崖有山脊长约百丈，石色苍黛，好似一条屈缩的巨龙，人称屈岭，或小苍龙岭。旁边的石壁上刻有诗句，下面却没有署名。",
    ['exits'] = { { "east", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 902,
      ['northwest'] = 907,
      ['south'] = 905,
      ['west'] = 904
    },
    ['name'] = "莲花峰",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 904,
    ['links'] = {
      ['east'] = 903
    },
    ['name'] = "沉香劈山",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 905,
    ['links'] = {
      ['north'] = 903,
      ['southup'] = 906
    },
    ['name'] = "翠云宫",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 906,
    ['desc'] = "峰顶西面有一处绝壁。这绝壁一面较斜，尚可攀援；另一面却如一大堵平墙，毫无可容手足之处。峰顶上有着几株古松。",
    ['exits'] = { { "northdown" } },
    ['links'] = {
      ['northdown'] = 905
    },
    ['name'] = "峰顶",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 907,
    ['links'] = {
      ['northwest'] = 908,
      ['southeast'] = 903
    },
    ['name'] = "镇岳宫",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 908,
    ['links'] = {
      ['northwest'] = 910,
      ['southeast'] = 907,
      ['west'] = 909
    },
    ['name'] = "巨灵足",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 909,
    ['links'] = {
      ['east'] = 908
    },
    ['name'] = "西之洞",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 910,
    ['desc'] = "这是一段极窄极险的山崖，四周云雾飞绕，下面渊深无底。如不小心，一失足掉下去，只怕连骨头都找不到。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 908
    },
    ['name'] = "舍身崖",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 911,
    ['links'] = {
      ['north'] = 901
    },
    ['name'] = "仰天池",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 912,
    ['links'] = {
      ['northeast'] = 913,
      ['west'] = 901
    },
    ['name'] = "老君洞",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 913,
    ['links'] = {
      ['southwest'] = 912
    },
    ['name'] = "避诏崖",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 914,
    ['links'] = {
      ['east'] = 917,
      ['southeast'] = 915,
      ['westdown'] = 898
    },
    ['name'] = "朝阳峰",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 915,
    ['links'] = {
      ['northwest'] = 914,
      ['southeast'] = 916
    },
    ['name'] = "鹞子翻身",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 916,
    ['links'] = {
      ['northwest'] = 915
    },
    ['name'] = "孤峰",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 917,
    ['links'] = {
      ['west'] = 914
    },
    ['name'] = "华岳仙掌",
    ['npcs'] = { "游客", "youke" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 918,
    ['links'] = {
      ['eastup'] = 919,
      ['southwest'] = 860
    },
    ['name'] = "擦耳崖",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 919,
    ['links'] = {
      ['east'] = 920,
      ['northup'] = 3384,
      ['westdown'] = 918
    },
    ['name'] = "云台峰",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 920,
    ['links'] = {
      ['west'] = 919
    },
    ['name'] = "真武宫",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 921,
    ['desc'] = "这里是华山脚下，南面就是素有「奇峰天下第一山」的西岳华山，华山由于远望宛如一朵白莲花，因而得名。(古时，「华」与「花」通。)西面有个小村庄，北边有几间房屋。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 854,
      ['north'] = 922,
      ['west'] = 842
    },
    ['name'] = "小路",
    ['zone'] = "华山"
  },
{
    ['room_id'] = 922,
    ['links'] = {
      ['south'] = 921
    },
    ['name'] = "玉泉院",
    ['npcs'] = { "李铁嘴", "litiezui" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 923,
    ['desc'] = "青石大道往西方延伸。两旁并没有什么特别的景致可以吸引你驻足。东面隐隐约约的可以看到扬州城的垛口。西面一条小路通向密林深处，树林中好像笼罩着一层淡淡的白雾，让你觉得更加诡秘。",
    ['exits'] = { { "northwest", "east", "west" } },
    ['links'] = {
      ['east'] = 1042,
      ['northwest'] = 2479,
      ['west'] = 924
    },
    ['name'] = "大道",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 924,
    ['desc'] = "青石大道往西北方延伸。两旁并没有什么特别的景致可以吸引你驻足。东面隐隐约约的可以看到扬州城的垛口。西面一条小路通向密林深处，树林中好像笼罩着一层淡淡的白雾，让你觉得更加诡秘。",
    ['exits'] = { { "east", "northwest", "west" } },
    ['links'] = {
      ['east'] = 923,
      ['northwest'] = 927,
      ['west'] = 925
    },
    ['name'] = "大道",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 925,
    ['desc'] = "穿过了几片并不是很茂盛的树丛之后，一条崎岖的小土路从你的脚下延伸到西边的一个小土丘，那里阴气森森，就连空气中似乎也布满了诡秘的味道。不禁令你想转头回去扬州城里。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 924,
      ['kill binu;westup'] = 926
    },
    ['name'] = "小路",
    ['npcs'] = { "白骆驼", "camel", "马光佐", "maguangzuo" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 926,
    ['desc'] = "这是一座小山丘，连杂草都不生一根。一条小溪绕山而过，发出哗啦啦的声响。这一带本来没有什么毒虫，但最近不知何故常常听到有人被毒蛇咬死的传言。",
    ['exits'] = { { "eastdown" } },
    ['links'] = {
      ['eastdown'] = 925
    },
    ['name'] = "小山丘",
    ['npcs'] = { "欧阳克", "ouyangke", "毒蛇", "snake" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 927,
    ['desc'] = "你走在一条笔直的青石大道上，西首据说可通到三不管一带，而东南边隐约可见到扬州城的城墙。这儿人烟稀少，听说有不少尸首发现於此地，看似被毒蛇咬伤致死。",
    ['exits'] = { { "east", "southeast", "west" } },
    ['links'] = {
      ['east'] = 2480,
      ['southeast'] = 924,
      ['west'] = 928
    },
    ['name'] = "青石大道",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 928,
    ['desc'] = "你走在一条笔直的青石大道上，四周静悄悄的，一片荒凉。此地是通往华山村的必经要道，但据闻过往旅客常不明不白死于这里。看来你得多加防范。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 927,
      ['west'] = 929
    },
    ['name'] = "青石道",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 929,
    ['desc'] = "你走在一条笔直的青石大道上，四周静悄悄的，一片荒凉。此地是通往华山村的必经要道，但据闻过往旅客常不明不白死于这里。看来你得多加防范。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 928,
      ['west'] = 930
    },
    ['name'] = "青石道",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 930,
    ['desc'] = "你走在一条青石大道上，四周静悄悄的。西北方就是陕鄂边界了。北方有一片空地，不知道是什么时候被人平整出来的。遥遥向北望去，空地周围的树木长得甚是茂密。",
    ['exits'] = { { "east", "north", "northwest" } },
    ['links'] = {
      ['east'] = 929,
      ['north'] = 933,
      ['northwest'] = 931
    },
    ['name'] = "青石道",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 931,
    ['desc'] = "这里是陕西境内的一条静悄悄的黄土路，两旁有些小土屋，疏疏落落的。路上行人很少，都行色匆匆地向前赶路。北边有一座小村庄，过了小村就是西岳华山了。",
    ['exits'] = { { "north", "south", "southeast", "west" } },
    ['links'] = {
      ['north'] = 936,
      ['south'] = 932,
      ['southeast'] = 930,
      ['west'] = 937
    },
    ['name'] = "小土路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 932,
    ['desc'] = "这是一间小土屋，看样子是一户农家的房子。屋里简单地摆着些家具，墙角里堆着些农具。炕上坐着一个老婆婆和一个小孩，见有人冲进来，都神色紧张地望着你。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 931
    },
    ['name'] = "小土屋",
    ['npcs'] = { "小孩", "xiaohai", "老大娘", "oldwoman" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 933,
    ['desc'] = "这是荒山中的空地，前面有一间茅屋，门前疏散地排著几个土堆。四周树林茂密，偶闻鸟雀鸣啭，甚为幽静。那茅屋柴扉草顶，构造虽然平平无奇，但是因其朴素，反而与山中景致融为一体，更添淡雅意境，主人心思之巧密，自然流露。",
    ['esc'] = 930,
    ['exits'] = { { "enter", "south" } },
    ['items'] = { "小石子", "xiaoshizi" },
    ['links'] = {
      ['enter'] = 934,
      ['south'] = 930
    },
    ['name'] = "空地",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 934,
    ['links'] = {
      ['east'] = 935,
      ['out'] = 933
    },
    ['name'] = "茅舍",
    ['npcs'] = { "程英", "chengying" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 935,
    ['links'] = {
      ['west'] = 934
    },
    ['name'] = "斗室",
    ['tags'] = { "nojob" },
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 936,
    ['desc'] = "一条坑坑洼洼的土路，弯弯曲曲的通向山里。两旁是高及半身的草原。北面通向华山存，南则可到青石大道。据华山村村民说这里经常有草寇洗劫过路旅客的钱财，将这里弄得鸡犬不宁，民不聊生。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 821,
      ['south'] = 931
    },
    ['name'] = "黄土路",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 937,
    ['desc'] = "这里一条静悄悄的黄土路，两旁有些小土屋，疏疏落落的。路上行人很少，都行色匆匆向前赶路。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 931,
      ['southwest'] = 607
    },
    ['name'] = "小路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 938,
    ['desc'] = "这是一家路边的小茶亭，赶山路的人常在此处歇歇脚。亭子里有几张桌子和几支条凳。周围是一片树林。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 624
    },
    ['name'] = "茶亭",
    ['npcs'] = { "九个半门派总掌门", "袁紫衣", "yuanziyi" },
    ['tags'] = { "nojob" },
    ['zone'] = "广东佛山"
  },
{
    ['room_id'] = 939,
    ['desc'] = "你渐渐地能望见西面天边下的一座座小山，再往西走，很快就走出草原了。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1459,
      ['west'] = 940
    },
    ['name'] = "大草原",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 940,
    ['links'] = {
      ['east'] = 939,
      ['west'] = 941
    },
    ['name'] = "石峡谷",
    ['npcs'] = { "善勇", "shanyong" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 941,
    ['desc'] = "你走在一山路上，四周有一座座小山丘。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 940,
      ['south'] = 942
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 942,
    ['desc'] = "你走在一山路上，四周有一座座小山丘。",
    ['exits'] = { { "north", "southup" } },
    ['links'] = {
      ['north'] = 941,
      ['southup'] = 943
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 943,
    ['desc'] = "这是一条崎岖的山路，马队到了这里就不能在上去了。山路两旁杂草从生，路开始越来越难走。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 942,
      ['southup'] = 944
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 944,
    ['desc'] = "山路越走越窄，能隐隐望见前方又分出了几条叉路。",
    ['exits'] = { { "northwest", "eastdown", "westup", "southup", "northdown" } },
    ['links'] = {
      ['eastdown'] = 2115,
      ['northdown'] = 943,
      ['northwest'] = 605,
      ['southup'] = 647,
      ['westup'] = 417
    },
    ['name'] = "山路",
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 945,
    ['links'] = {
      ['west'] = 946
    },
    ['name'] = "玫瑰宴厅",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 946,
    ['links'] = {
      ['east'] = 945,
      ['north'] = 1031,
      ['south'] = 1030,
      ['west'] = 947
    },
    ['name'] = "醉仙楼大堂",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 947,
    ['esc'] = 948,
    ['links'] = {
      ['down'] = 948,
      ['east'] = 946
    },
    ['name'] = "醉仙楼二楼",
    ['npcs'] = { "冼老板", "xianlaoban", "王五", "wangwu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 948,
    ['links'] = {
      ['up'] = 947,
      ['west'] = 949
    },
    ['name'] = "醉仙楼",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 949,
    ['desc'] = "这里是扬州城的北集市。一到庙会时节这里往往都被人挤得水泄不通，东边是一座两层的楼阁，挂着『太白遗风』的招帘，而门额上则悬挂一方横匾，【醉仙楼】三字闪闪发亮，乃是苏学士的手笔。阵阵酒肉酒香让你垂涎欲滴。西边是一座古朴的庙宇，香火缭绕，那就是天下习武之人所共同敬仰的武庙了。",
    ['esc'] = 948,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 948,
      ['north'] = 1055,
      ['south'] = 954,
      ['west'] = 950
    },
    ['name'] = "北集市",
    ['npcs'] = { "行者", "xingzhe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 950,
    ['esc'] = 949,
    ['links'] = {
      ['east'] = 949,
      ['north'] = 953,
      ['northwest'] = 951
    },
    ['name'] = "武庙",
    ['npcs'] = { "欧阳锋", "ouyangfeng", "毕宿", "bixiu" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 951,
    ['esc'] = 950,
    ['links'] = {
      ['southeast'] = 950,
      ['west'] = 952
    },
    ['name'] = "神仙会客厅",
    ['npcs'] = { "门派更换人", "replace" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 952,
    ['links'] = {
      ['east'] = 951
    },
    ['name'] = "交流厅",
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 953,
    ['desc'] = "这里是岳王庙的偏殿，如今也算是《江湖路》的风云殿。偏殿正方供放着江湖上人人关注的侠客风云榜(Toplist) 。正所谓：叱诧风云瞬间骤变，江湖群雄百家争鸣，花落谁家一查便知。往南走可回到岳王庙正殿。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 950
    },
    ['name'] = "偏殿",
    ['npcs'] = { "庙祝", "miaozhu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 954,
    ['desc'] = "这里是集市上买鲜肉的地方。肉摊上有各种各样的肉类应有尽有。向南可通向扬州城的中心大街。东面的楼上写着【天宝阁】，那里是人们读书消遣的好去处。西边是一家生意兴隆的客栈，来自各地的人们进进出出，据说也是情人们的幽会地点。",
    ['esc'] = 960,
    ['exits'] = { { "east", "north", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 1029,
      ['north'] = 949,
      ['northwest'] = 959,
      ['south'] = 960,
      ['west'] = 955
    },
    ['name'] = "北集市",
    ['npcs'] = { "巡捕", "xunbu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 955,
    ['desc'] = "这是一家价钱低廉的客栈，生意非常兴隆。外地游客多选择这里落脚，你可以在这里打听到各地的风土人情。店小二里里外外忙得团团转，接待着南腔北调的客人。客店的主人从不露面，他究竟是谁，有各种各样的猜测。墙上挂着一个牌子(paizi)，北面是一间马厩。",
    ['esc'] = 954,
    ['exits'] = { { "east", "north", "south", "west", "up" }, { "east", "north", "south", "west", "up", "enter" } },
    ['links'] = {
      ['east'] = 954,
      ['kill xiao er;up'] = 957,
      ['north'] = 959,
      ['south'] = 958,
      ['west'] = 956
    },
    ['name'] = "客店",
    ['npcs'] = { "店小二", "xiaoer", "门派引导使者", "shizhe", "门派接引人", "guider" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 956,
    ['links'] = {
      ['east'] = 955
    },
    ['name'] = "鲜花店",
    ['npcs'] = { "英莲", "yinglian" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 957,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 955,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 955
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 958,
    ['desc'] = "这里是一家驿站，专门负责传递江湖人士的来往信件。里面摆着几张大红木桌，供人写信之用。你如有什么信件需要送给你的亲朋好友，不妨交给这里的驿丞。左边的墙上贴着一张告示。(gaoshi)",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 955
    },
    ['name'] = "驿站",
    ['npcs'] = { "驿丞", "yicheng" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 959,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。当你一脚步入这里，迎面就听见马夫殷勤的笑声。",
    ['exits'] = { { "south", "southeast" } },
    ['links'] = {
      ['south'] = 955,
      ['southeast'] = 954
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "大青马", "daqingma", "小马驹", "xiaoma", "红马", "hongma", "马夫", "mafu", "黄骠马", "huangbiaoma" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 960,
    ['desc'] = "城市的正中心是一个很宽阔的广场，地面上铺着青石，经常有艺人在这里表演。一些游手好闲的人在这里溜溜达达。中央有一棵大槐树，盘根错节，据传已有千年的树龄，是这座城市的历史见证。树干底部有一个很大的洞(dong)。你可以看到北边有来自各地的行人来来往往，南面人声鼎沸，一派繁华景象，东边不时地传来朗朗的读书声，西边则见不到几个行人，一片肃静。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1018,
      ['enter dong'] = 1983,
      ['north'] = 954,
      ['south'] = 982,
      ['west'] = 961
    },
    ['name'] = "中央广场",
    ['npcs'] = { "流氓", "liumang", "流氓头", "liumangtou" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 961,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。北面的茶馆时时传来一片喧哗之声，客人鱼贯般出入。朝南是有名的轩辕棋苑，不少文人雅士都喜欢到那高谈阔论，以棋会友。东边是一个热闹的广场。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 960,
      ['north'] = 978,
      ['south'] = 974,
      ['west'] = 962
    },
    ['name'] = "西大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 962,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。西大街是衙门所在，行人稀少，静悄悄地很是冷清。东边是两个棋苑，有不少风雅之士聚集在那里。北边是兵营，而南边就是衙门了。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 961,
      ['north'] = 972,
      ['south'] = 970,
      ['west'] = 963
    },
    ['name'] = "西大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 963,
    ['desc'] = "你走在西大街上，这里的街面要比别处的干净、整洁。因为靠近衙门、兵营可受保护，富人们都喜欢住在这里。东边静悄悄地没有几个行人，西边是西城门通往郊外。往南走是林远图创办的“福威镖局”，在北边是一所富丽堂皇的大宅院。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 962,
      ['north'] = 966,
      ['south'] = 964,
      ['west'] = 1042
    },
    ['name'] = "西大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 964,
    ['desc'] = "你来到一座结构宏伟的建筑前，左右石坛上各插着一根两丈多高的旗杆，杆上青旗飘扬。右首旗子用金线绣着一头张牙舞爪的狮子，狮子上头有一只蝙蝠飞翔。左首旗子上写着“福威镖局”四个金字，银钩铁划，刚劲非凡。入口处排着两条长凳，几名镖头坐着把守。少镖头正跟他们说笑。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 963,
      ['south'] = 965
    },
    ['name'] = "福威镖局",
    ['npcs'] = { "林平之", "linpingzhi", "镖头", "biaotou" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 965,
    ['links'] = {
      ['north'] = 964
    },
    ['name'] = "正厅",
    ['npcs'] = { "林震南", "linzhennan" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 966,
    ['links'] = {
      ['north'] = 967,
      ['south'] = 963
    },
    ['name'] = "翰林府门",
    ['npcs'] = { "大狼狗", "wolfdog" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 967,
    ['links'] = {
      ['north'] = 968,
      ['south'] = 966
    },
    ['name'] = "翰林府院",
    ['npcs'] = { "家丁", "jiading", "管家", "guanjia" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 968,
    ['desc'] = "这里是翰林府的后院。院子里种了不少的各种奇花异草，不知道是什么原因，花草中尤以各色菊花为多。院西是丫鬟的房间，东侧有一扇门(men)。凌翰林正在院中练功。",
    ['esc'] = 967,
    ['exits'] = { { "south", "west" }, { "south", "west", "east" } },
    ['links'] = {
      ['hit ling tuisi;west'] = 969,
      ['south'] = 967
    },
    ['name'] = "后院",
    ['npcs'] = { "凌退思", "lingtuisi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 969,
    ['desc'] = "这是丫鬟的房间。房中陈设简单，没什么东西。",
    ['links'] = {
      ['east'] = 968
    },
    ['name'] = "丫鬟卧房",
    ['npcs'] = { "菊友", "juyou" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 970,
    ['desc'] = "这里是衙门大门，两扇朱木大门紧紧关闭着。“肃静”“回避”的牌子分放两头石狮子的旁边。前面有一个大鼓，显然是供小民鸣冤用的。几名衙役在门前巡逻。大门边贴了一张安民告示(gaoshi)。",
    ['esc'] = 962,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['hit ya yi;south'] = 971,
      ['north'] = 962
    },
    ['name'] = "衙门",
    ['npcs'] = { "衙役", "yayi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 971,
    ['links'] = {
      ['east'] = 2044,
      ['north'] = 970,
      ['south'] = 2042,
      ['west'] = 2043
    },
    ['name'] = "衙门正厅",
    ['npcs'] = { "李克秀", "likexiu", "陆高止", "lugaozhi" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 972,
    ['esc'] = 962,
    ['links'] = {
      ['hit guan bing;north'] = 973,
      ['south'] = 962
    },
    ['name'] = "兵营大门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 973,
    ['desc'] = "这里是兵营，密密麻麻到处都是官兵，有的在武将的指挥下列队操练，有的独自在练功，有的坐着、躺着正在休息。南墙下坐着主帅，不动声色地寻视着四周。北面有一个小窗口(window)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 972
    },
    ['name'] = "兵营",
    ['npcs'] = { "赵良栋", "zhaoliangdong", "武将", "wujiang", "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 974,
    ['links'] = {
      ['east'] = 977,
      ['north'] = 961,
      ['south'] = 976,
      ['west'] = 975
    },
    ['name'] = "轩辕棋苑",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 975,
    ['desc'] = "这是一间布置简单却优雅的房间。房间中间摆这一张桃木桌子(table) ，上面放着一张棋盘和两个石钵，石钵里分别装这黑、白的棋子，桌旁摆着几张红木椅(chair)。第一次来的客人可以先看看(help)。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 974
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 976,
    ['desc'] = "这是一间布置简单却优雅的房间。房间中间摆这一张桃木桌子(table) ，上面放着一张棋盘和两个石钵，石钵里分别装这黑、白的棋子，桌旁摆着几张红木椅(chair)。第一次来的客人可以先看看(help)。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 974
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 977,
    ['desc'] = "这是一间布置简单却优雅的房间。房间中间摆这一张桃木桌子(table) ，上面放着一张棋盘和两个石钵，石钵里分别装这黑、白的棋子，桌旁摆着几张红木椅(chair)。第一次来的客人可以先看看(help)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 974
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 978,
    ['links'] = {
      ['east'] = 981,
      ['north'] = 980,
      ['south'] = 961,
      ['west'] = 979
    },
    ['name'] = "春来茶馆",
    ['npcs'] = { "王老板", "wanglaoban" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 979,
    ['desc'] = "这里是茶馆中的棋室之一，正是三五知己高谈阔论，品茶对奕的好地方。室内布置简单但也雅致。墙上挂著一幅对联 (duilian)。木桌上面放着象棋棋盘和棋子，随时可以开始(start)下棋，桌上(table)除了棋具外，还放了一本小册子(book)。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 978
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 980,
    ['desc'] = "这里是茶馆中的棋室之一，正是三五知己高谈阔论，品茶对奕的好地方。室内布置简单但也雅致。墙上挂著一幅对联 (duilian)。木桌上面放着象棋棋盘和棋子，随时可以开始(start)下棋，桌上(table)除了棋具外，还放了一本小册子(book)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 978
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 981,
    ['desc'] = "这里是茶馆中的棋室之一，正是三五知己高谈阔论，品茶对奕的好地方。室内布置简单但也雅致。墙上挂著一幅对联 (duilian)。木桌上面放着象棋棋盘和棋子，随时可以开始(start)下棋，桌上(table)除了棋具外，还放了一本小册子(book)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 978
    },
    ['name'] = "棋室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 982,
    ['esc'] = 960,
    ['links'] = {
      ['east'] = 1017,
      ['north'] = 960,
      ['south'] = 991,
      ['west'] = 983
    },
    ['name'] = "南集市",
    ['npcs'] = { "巡捕", "xunbu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 983,
    ['desc'] = "这里是赌场的大堂，四周的房间里传出来吆五喝六的赌博声，北边是赌「牌九」的房间。不知为何，西边的气氛却文雅得多，十分安静，一条走廊通往内堂，那就是扬州的象棋棋苑。",
    ['esc'] = 982,
    ['exits'] = { { "east", "north", "south", "up" } },
    ['links'] = {
      ['east'] = 982,
      ['north'] = 990,
      ['south'] = 989,
      ['up'] = 984
    },
    ['name'] = "赌场",
    ['npcs'] = { "通天晓", "tongtianxiao" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 984,
    ['desc'] = "≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌                                ≌≌≌≌　　　    拱　　猪　　房 　     ≌≌≌≌                                ≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌≌　　这里有四条走廊通向不同的拱猪房间。房间里面灯火通明，永远准备着为拱猪狂们服务。墙上贴着一张发黄的纸，上面写着拱猪门的级别。",
    ['exits'] = { { "down", "east", "north", "south", "west" } },
    ['links'] = {
      ['down'] = 983,
      ['east'] = 988,
      ['north'] = 987,
      ['south'] = 986,
      ['west'] = 985
    },
    ['name'] = "赌场",
    ['npcs'] = { "江湖百晓生", "baixiaosheng" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 985,
    ['desc'] = "这是一间专门为拱猪而特别设计的拱猪房。房间里面灯火通明，仿佛永远准备着为拱猪狂们服务似的。房间的中心放着一张用百年老松树木材特制的拱猪桌(table)，周围放着四把楠木靠背椅。桌子上摆着一本记分簿(scoreboard)，北边的墙上贴着一张纸(paper)。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 984
    },
    ['name'] = "拱猪房",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 986,
    ['desc'] = "这是一间专门为集体拱猪而设计的拱猪房。房间里面灯火通明，仿佛永远准备着为拱猪狂们服务似的。房间的中心放着一张用百年老松树木材特制的拱猪桌(table)，周围放着四把楠木靠背椅。桌子上摆着一本记分簿(scoreboard)，北边的墙上贴着一张纸(paper)。请注意，集体拱猪将对家的成绩加起来计算总分，因此配合很重要。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 984
    },
    ['name'] = "集体拱猪房",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 987,
    ['desc'] = "这是一间专门为集体拱猪而设计的拱猪房。房间里面灯火通明，仿佛永远准备着为拱猪狂们服务似的。房间的中心放着一张用百年老松树木材特制的拱猪桌(table)，周围放着四把楠木靠背椅。桌子上摆着一本记分簿(scoreboard)，北边的墙上贴着一张纸(paper)。请注意，集体拱猪将对家的成绩加起来计算总分，因此配合很重要。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 984
    },
    ['name'] = "集体拱猪房",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 988,
    ['desc'] = "这是一间专门为拱猪而特别设计的拱猪房。房间里面灯火通明，仿佛永远准备着为拱猪狂们服务似的。房间的中心放着一张用百年老松树木材特制的拱猪桌(table)，周围放着四把楠木靠背椅。桌子上摆着一本记分簿(scoreboard)，北边的墙上贴着一张纸(paper)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 984
    },
    ['name'] = "拱猪房",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 989,
    ['links'] = {
      ['north'] = 983
    },
    ['name'] = "扫雷游戏室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 990,
    ['links'] = {
      ['south'] = 983
    },
    ['name'] = "牌九室",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 991,
    ['desc'] = "这条大街是新近浙江李提督用收来的地税钱派人新铺的，目的是给西面刚开张的【聚金阁】架掂门面的。因为听说这里的老板给提督上贡甚勤，李克秀也就给他面子，特意在门口把本来用青石板铺设的路面改成了大理石。两个差人正把守着两旁。墙柱上挂了一个大布告，上面有一行大字：『凡损坏地面者罚银五十两。』东边是另外一条大街，南北两头都是热闹的集市。",
    ['exits'] = { { "north", "west", "east", "south" } },
    ['links'] = {
      ['east'] = 1002,
      ['north'] = 982,
      ['south'] = 993,
      ['west'] = 992
    },
    ['name'] = "南大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 992,
    ['links'] = {
      ['east'] = 991
    },
    ['name'] = "聚金阁",
    ['npcs'] = { "牛掌柜", "niuzhanggui", "聚金阁伙计", "huoji" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 993,
    ['desc'] = "繁华的南大街上向南北两头延伸。南边是南城门，北边通往市中心。西边是一家顾客众多的酒馆，三教九流人士都在那里谈天说地。东边一座两层的楼房传来阵阵浪笑，那就是天下闻名的丽春院。这个集市是南北集市中较热闹的一个，可能是由于酒馆和丽春院在这的缘故吧。",
    ['esc'] = 991,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 996,
      ['north'] = 991,
      ['south'] = 1123,
      ['west'] = 994
    },
    ['name'] = "南大街",
    ['npcs'] = { "托钵僧", "tuoboseng" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 994,
    ['links'] = {
      ['east'] = 993,
      ['up'] = 995
    },
    ['name'] = "高升酒馆",
    ['npcs'] = { "张十五", "zhangshiwu", "酒馆小二", "xiaoer" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 995,
    ['links'] = {
      ['down'] = 994
    },
    ['name'] = "酒馆二楼",
    ['npcs'] = { "丁不三", "dingbusan", "杜老板", "dulaoban" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 996,
    ['desc'] = "你一走进来，一眼就看到大厅的墙上挂着一幅幅春宫图(tu)，一下子就明白了这是什么地方。厅内到处张灯结彩，香气扑鼻。几名打扮得妖里妖气的女人分站两旁对你发出媚笑。主人韦春芳上上下下、前前后后招呼着客人。从楼上传来了阵阵打情骂俏的声音。",
    ['exits'] = { { "up", "west" } },
    ['links'] = {
      ['up'] = 997,
      ['west'] = 993
    },
    ['name'] = "丽春院",
    ['npcs'] = { "韦春芳", "weichunfang", "龟奴", "guinuibm" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 997,
    ['desc'] = "这是丽春院二楼，不时有丫鬟从各房穿进穿出，端茶送水，递送菜肴。有的厢房里不时传出打情骂俏之声，淫声浪语不一而足；有的厢房却门窗紧闭，偶而有几缕销魂夺魄的呻吟声飘出。",
    ['exits'] = { { "down", "east", "north", "south", "west" } },
    ['links'] = {
      ['down'] = 996,
      ['east'] = 1001,
      ['north'] = 1000,
      ['south'] = 999,
      ['west'] = 998
    },
    ['name'] = "丽春院",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 998,
    ['links'] = {
      ['east'] = 997
    },
    ['name'] = "夏荷居",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 999,
    ['links'] = {
      ['north'] = 997
    },
    ['name'] = "秋菊斋",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1000,
    ['links'] = {
      ['south'] = 997
    },
    ['name'] = "冬梅苑",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1001,
    ['links'] = {
      ['west'] = 997
    },
    ['name'] = "春桃阁",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1002,
    ['links'] = {
      ['east'] = 1010,
      ['north'] = 1004,
      ['south'] = 1003,
      ['west'] = 991
    },
    ['name'] = "东南街",
    ['npcs'] = { "女孩", "girl" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1003,
    ['links'] = {
      ['north'] = 1002
    },
    ['name'] = "果品摊",
    ['npcs'] = { "小贩", "xiaofan", "相士", "xiangshi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1004,
    ['links'] = {
      ['south'] = 1002,
      ['up'] = 1005
    },
    ['name'] = "小宝斋",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1005,
    ['links'] = {
      ['down'] = 1004,
      ['east'] = 1009,
      ['north'] = 1008,
      ['south'] = 1007,
      ['west'] = 1006
    },
    ['name'] = "麻将堂",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1006,
    ['links'] = {
      ['east'] = 1005
    },
    ['name'] = "黄菊苑",
    ['npcs'] = { "小厮", "xiaosi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1007,
    ['links'] = {
      ['north'] = 1005
    },
    ['name'] = "红木亭",
    ['npcs'] = { "小厮", "xiaosi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1008,
    ['links'] = {
      ['south'] = 1005
    },
    ['name'] = "蓝天阁",
    ['npcs'] = { "小厮", "xiaosi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1009,
    ['links'] = {
      ['west'] = 1005
    },
    ['name'] = "绿竹馆",
    ['npcs'] = { "小厮", "xiaosi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1010,
    ['links'] = {
      ['look;north'] = 1016,
      ['northeast'] = 1012,
      ['south'] = 1011,
      ['west'] = 1002
    },
    ['name'] = "象南街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1011,
    ['links'] = {
      ['north'] = 1010
    },
    ['name'] = "米铺",
    ['npcs'] = { "长乐帮伙计", "huoji", "米横野", "mihengye" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1012,
    ['desc'] = "这是一条没铺石板的黄土小路，这里来往的人很少，只有几个赶集回来的老乡从这经过。路旁几个小男孩正在和一只野狗玩耍。东边是座挺新的农家小屋，好象是建好没多久，看起来小屋的主人还较富裕。东南是座破旧的小庙，西南便是象南街了。",
    ['exits'] = { { "east", "southeast", "southwest" } },
    ['links'] = {
      ['east'] = 1014,
      ['southeast'] = 1013,
      ['southwest'] = 1010
    },
    ['name'] = "小土路",
    ['npcs'] = { "男孩", "boy", "野狗", "dog" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1013,
    ['links'] = {
      ['east'] = 1015,
      ['north'] = 1014,
      ['northwest'] = 1012
    },
    ['name'] = "小庙",
    ['npcs'] = { "朱聪", "zhucong", "练功师", "liangongshi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1014,
    ['desc'] = "这是一个尚有一点钱的老百姓家，与别的民屋不同的是这间房屋较为宽敞，家里的家具也较新，屋里的一位妇人看见你来了笑眯眯地向你迎来。西边是一条小土路，几个小孩正在那玩耍。向南可以看到一间破旧的小庙宇。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1013,
      ['west'] = 1012
    },
    ['name'] = "民屋",
    ['npcs'] = { "练功师", "liangongshi", "少妇", "youngwoman", "女孩", "girl" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1015,
    ['links'] = {
      ['west'] = 1013
    },
    ['name'] = "大院子",
    ['npcs'] = { "牛摩尼", "niumoni" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1016,
    ['desc'] = "这是一个典型的普通老百姓住屋。和别的民屋一样，不大且又破旧的屋子里只摆放着一张旧桌子和几张老床，几个人正躺在床上睡觉，鼾声如雷，想必这些壮汉们是累倒了。你发觉右边小床上躺着一个好像还没满月的婴儿正笑眯眯地看着你，许久也不哭。你像一个小偷似的在房间里走来走去，发现西墙脚放着一个大米缸(gang)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['move gang'] = 1706,
      ['south'] = 1010
    },
    ['name'] = "民屋",
    ['npcs'] = { "壮汉", "man" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1017,
    ['desc'] = "这是一家以买卖公平著称的当铺，一个五尺高的柜台挡在你的面前，柜台上摆着一个牌子(paizi)，柜台后面有五个大柜子，分别陈列着各式武器(weapon)、护具穿戴(armor)、药物(drug)、书藉(book)、和其它各式杂物(misc)。柜台后坐着唐老板，一双精明的眼睛上上下下打量着你。",
    ['esc'] = 982,
    ['exits'] = { { "west", "up" } },
    ['links'] = {
      ['up'] = 290,
      ['west'] = 982
    },
    ['name'] = "当铺",
    ['npcs'] = { "唐楠", "tangnan" },
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1018,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。东边不时地传来金属撞击声，西边人声嘈杂。北边是一座简朴的院子，半月形的大门上方写着【白鹿书院】四个烫金大字，苍劲有力。里面不时地传来学生们抑扬顿挫的读书声。南边是一家杂货铺。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1022,
      ['north'] = 1020,
      ['south'] = 1019,
      ['west'] = 960
    },
    ['name'] = "东大街",
    ['npcs'] = { "巡捕", "xunbu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1019,
    ['desc'] = "这是一家小小的杂货铺，大箱小箱堆满了一地，都是一些日常用品。杨掌柜懒洋洋地躺在一只躺椅上，招呼着过往行人。据说私底下他也卖一些贵重的东西。摊上立着一块招牌(zhaopai)。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1018
    },
    ['name'] = "杂货铺",
    ['npcs'] = { "杨永福", "Yangyongfu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1020,
    ['desc'] = "这里是书院的讲堂，窗明几净，一尘不染。一位庄重严肃的老者坐在太师椅上讲学，那就是当今大儒朱先生了。在他的两侧坐满了求学的学生。一张古意盎然的书案放在朱先生的前面，案上摆着几本翻开了的线装书籍。朱先生的身后是一个书架。讲堂内多历代楹联石刻，足见书院历史的悠久。值得一提的是嵌在讲堂前左壁的学规(xuegui)和右壁的证书(zhengshu)。",
    ['exits'] = { { "south", "up" } },
    ['links'] = {
      ['south'] = 1018,
      ['up'] = 1021
    },
    ['name'] = "书院",
    ['npcs'] = { "朱熹", "zhuxi" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1021,
    ['links'] = {
      ['down'] = 1020
    },
    ['name'] = "白鹿藏书阁",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1022,
    ['desc'] = "你走在东大街上，踩着坚实的青石板地面。东边是直通钱庄，嘈杂中隐隐约约可以听到钱币的撞击声。北边是有着百年老店之称的药铺，那里的良药是平一指药师亲自调配的，有着药到病除的神奇疗效，所以到这家药铺买药的人特别多。南面一家打铁铺，门脸儿挂着一牌子(paizi)。西边的朗朗读书声和南边打铁铺叮叮当当的声音相互呼应，感觉很有节奏。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1025,
      ['north'] = 1024,
      ['south'] = 1023,
      ['west'] = 1018
    },
    ['name'] = "东大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1023,
    ['desc'] = "这是一家简陋的打铁铺，中心摆着一个火炉，炉火把四周照得一片通红，你一走进去就感到浑身火热。墙角堆满了已完工和未完工的菜刀、铁锤、铁棍、匕首、盔甲等物。一位铁匠满头大汗挥舞着铁锤，专心致志地在打铁。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1022
    },
    ['name'] = "打铁铺",
    ['npcs'] = { "工匠", "gongjiang", "王铁匠", "wangtiejiang" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1024,
    ['desc'] = "这是一家药铺，一股浓浓的药味让你几欲窒息，那是从药柜上的几百个小抽屉里散发出来的。神医平一指坐在茶几旁，独自喝着茶，看也不看你一眼。一名小伙计站在柜台后招呼着顾客。柜台上贴着一张发黄的广告(guanggao)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1022
    },
    ['name'] = "药铺",
    ['npcs'] = { "平一指", "pingyizhi", "药铺伙计", "yaopuhuoji" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1025,
    ['desc'] = "这里是东大街的尽头，向东便可到扬州城的东大门了。远处传来官兵的吆喝声，不言而知官兵正在那里盘问来来往往的行人。北边是一家钱庄，可以听到叮叮当当的金银声音。南边是座月老亭，每天都有不少人进出。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1115,
      ['north'] = 1028,
      ['south'] = 1026,
      ['west'] = 1022
    },
    ['name'] = "东大街",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1026,
    ['esc'] = 1025,
    ['links'] = {
      ['north'] = 1025,
      ['south'] = 1027
    },
    ['name'] = "月老亭",
    ['npcs'] = { "小姗", "shan" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1027,
    ['items'] = { "郁金香", "tulip" },
    ['links'] = {
      ['north'] = 1026
    },
    ['name'] = "看台",
    ['npcs'] = { "穆易", "muyi", "招亲看台的柱子", "board" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1028,
    ['desc'] = "这是一家老字号的钱庄，已有几百年的历史，在全国各地都有分店。它发行的银票信誉非常好，通行全国。墙上新贴着一张布告(bugao)。在这里可以询问钱庄人士有关钱庄的使用(ask here about help)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1025
    },
    ['name'] = "钱庄",
    ['npcs'] = { "黄真", "huangzhen" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1029,
    ['links'] = {
      ['west'] = 954
    },
    ['name'] = "天宝阁",
    ['npcs'] = { "曹老板", "caolaoban" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1030,
    ['links'] = {
      ['north'] = 946
    },
    ['name'] = "牡丹宴厅",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1031,
    ['links'] = {
      ['south'] = 946
    },
    ['name'] = "芙蓉宴厅",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1032,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。林中立着一块牌子(paizi)。",
    ['exits'] = { { "east", "north", "south" } },
    ['items'] = { "大树枝", "shuzhi" },
    ['links'] = {
      ['east'] = 1035,
      ['north'] = 1323,
      ['south'] = 1033
    },
    ['name'] = "树林",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1033,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。南面是扬州城的西门。",
    ['exits'] = { { "north", "northeast", "south" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['north'] = 1032,
      ['northeast'] = 1035,
      ['south'] = 1034
    },
    ['name'] = "草地",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1034,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。南面是扬州城的西门。",
    ['exits'] = { { "north", "south" } },
    ['items'] = { "石块", "shikuai", "大石块" },
    ['links'] = {
      ['north'] = 1033,
      ['south'] = 1042
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1035,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。东面是扬州城的北门。",
    ['exits'] = { { "east", "southwest", "west" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['east'] = 1036,
      ['southwest'] = 1033,
      ['west'] = 1032
    },
    ['name'] = "草地",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1036,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。东面是扬州城的北门。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1055,
      ['west'] = 1035
    },
    ['name'] = "草地",
    ['npcs'] = { "练功师", "liangongshi", "野兔", "yetu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1037,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。北面是扬州城的西门。",
    ['exits'] = { { "north", "south" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['north'] = 1042,
      ['south'] = 1038
    },
    ['name'] = "草地",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1038,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "north", "south", "southeast" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['north'] = 1037,
      ['south'] = 1040,
      ['southeast'] = 1039
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1039,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "east", "northwest", "west" } },
    ['items'] = { "石块", "shikuai" },
    ['links'] = {
      ['east'] = 1041,
      ['northwest'] = 1038,
      ['west'] = 1040
    },
    ['name'] = "草地",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1040,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1039,
      ['north'] = 1038
    },
    ['name'] = "树林",
    ['npcs'] = { "毒蛇", "snake" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1041,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。东面是扬州城的南门。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1123,
      ['west'] = 1039
    },
    ['name'] = "草地",
    ['npcs'] = { "蜜蜂", "bee" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1042,
    ['desc'] = "这是西城门，几年前曾经遭到土匪的攻打，因此显得有些破败。城门正上方勉勉强强可以认出“西门”两个大字，城墙上贴着几张通缉告示(gaoshi)。这里是罪犯逃往西域的必经之地，官兵们戒备森严，动不动就截住行人盘问。一条笔直的青石板大道向东西两边延伸。西边是郊外，骑马的、坐轿的、走路的，行人匆匆。你加快了脚步，生怕官兵找碴。东边是城里。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 963,
      ['north'] = 1034,
      ['south'] = 1037,
      ['west'] = 923
    },
    ['name'] = "西门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1043,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。西面是扬州城的北门。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1044,
      ['west'] = 1055
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1044,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "east", "southeast", "west" } },
    ['links'] = {
      ['east'] = 1047,
      ['southeast'] = 1045,
      ['west'] = 1043
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1045,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "north", "northwest", "south" } },
    ['links'] = {
      ['north'] = 1047,
      ['northwest'] = 1044,
      ['south'] = 1046
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1046,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。南面是一片竹林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1045
    },
    ['name'] = "草地",
    ['npcs'] = { "毒蛇", "snake" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1047,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1045,
      ['west'] = 1044
    },
    ['name'] = "树林",
    ['npcs'] = { "毒蛇", "snake" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1048,
    ['desc'] = "汉水两岸，杨柳万千，鸥鹭齐飞，唐代诗人杜牧赞【汉水】云：「溶溶漾漾白鸥飞，绿净春色好染衣。南区北来人自老，夕阳长送钓船归。」远眺可以看到汉水(river)对岸。",
    ['exits'] = { { "southeast" }, { "southeast", "enter" } },
    ['links'] = {
      ['southeast'] = 1049,
      ['yell boat;enter'] = 1965
    },
    ['name'] = "汉水畔",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1049,
    ['links'] = {
      ['northwest'] = 1048,
      ['south'] = 1050,
      ['yell boat;enter'] = 1964
    },
    ['name'] = "汉水南岸",
    ['npcs'] = { "江上游", "jiangshangyou" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1050,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。马上的人个个身着劲装，衣甲鲜明，有的还随身佩带着刀剑。看来都是些些习武的江湖人。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1049,
      ['south'] = 1051
    },
    ['name'] = "大驿道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1051,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。马上的人个个身着劲装，衣甲鲜明，有的还随身佩带着刀剑。看来都是些些习武的江湖人。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1050,
      ['south'] = 1052
    },
    ['name'] = "大驿道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1052,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。马上的人个个身着劲装，衣甲鲜明，有的还随身佩带着刀剑。看来都是些些习武的江湖人。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north'] = 1051,
      ['southeast'] = 1053
    },
    ['name'] = "大驿道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1053,
    ['desc'] = "你走在一条青石大道上，南边隐约可见到扬州城的城墙。西北面一条驿道通向汉江边。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 1052,
      ['south'] = 1054
    },
    ['name'] = "青石大道",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1054,
    ['desc'] = "你走在一条青石大道上，人来人往非常繁忙，不时地有人骑着马匆匆而过。大道两旁有一些小货摊，似乎是一处集市。南边通向扬州城。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1053,
      ['south'] = 1055
    },
    ['name'] = "青石大道",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1055,
    ['desc'] = "这里便是远近闻名的扬州城了。许多南来北往的人从这里进进出出。守门的官兵正上下盯着你。你往城里望去，一片繁华的景象。北边是一条青石大道，人来人往。城墙上挂了一个告示(gaoshi)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1043,
      ['north'] = 1054,
      ['south'] = 949,
      ['west'] = 1036
    },
    ['name'] = "北门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1056,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1057,
      ['west'] = 1115
    },
    ['name'] = "大驿道",
    ['npcs'] = { "挑夫", "tiaofu" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1057,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。马上的人个个身着劲装，衣甲鲜明，有的还随身佩带着刀剑。看来都是些些习武的江湖人。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1058,
      ['west'] = 1056
    },
    ['name'] = "大驿道",
    ['npcs'] = { "趟子手", "tangzishou" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1058,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 1059,
      ['southwest'] = 1057
    },
    ['name'] = "大驿道",
    ['npcs'] = { "书生", "shusheng" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1059,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1060,
      ['south'] = 1058
    },
    ['name'] = "大驿道",
    ['npcs'] = { "刀客", "daoke" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1060,
    ['links'] = {
      ['northup'] = 1061,
      ['south'] = 1059,
      ['west'] = 1321
    },
    ['name'] = "岱宗坊",
    ['npcs'] = { "单正", "shanzheng" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1061,
    ['links'] = {
      ['northup'] = 1062,
      ['southdown'] = 1060
    },
    ['name'] = "白鹤泉",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1062,
    ['links'] = {
      ['northup'] = 1063,
      ['southdown'] = 1061
    },
    ['name'] = "一天门",
    ['npcs'] = { "刀客", "daoke" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1063,
    ['desc'] = "上了一段山路，游人一般都会在这里稍为休息。这里的地势已经比泰山邻近的徂徕山为高，从这里往东北走便是石经峪。",
    ['exits'] = { { "eastup", "southdown" } },
    ['links'] = {
      ['eastup'] = 1064,
      ['southdown'] = 1062
    },
    ['name'] = "斗母宫",
    ['npcs'] = { "剑客", "jianke" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1064,
    ['links'] = {
      ['northup'] = 1065,
      ['westdown'] = 1063
    },
    ['name'] = "经石峪",
    ['npcs'] = { "游方和尚", "sengren" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1065,
    ['links'] = {
      ['northup'] = 1066,
      ['southdown'] = 1064
    },
    ['name'] = "回马岭",
    ['npcs'] = { "挑夫", "tiaofu", "剑客", "jianke" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1066,
    ['desc'] = "这里又叫「中天门」。一般的登山者来到这里都已累极，但是这里才是泰山的一半啊！面对前面险峻的十八盘，很多人都不禁犹豫起来。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1067,
      ['southdown'] = 1065
    },
    ['name'] = "二天门",
    ['npcs'] = { "挑夫", "tiaofu" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1067,
    ['links'] = {
      ['northup'] = 1068,
      ['southdown'] = 1066
    },
    ['name'] = "五大夫松",
    ['npcs'] = { "蒙面人", "mengmianren" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1068,
    ['links'] = {
      ['northup'] = 1069,
      ['southdown'] = 1067
    },
    ['name'] = "龙门",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1069,
    ['links'] = {
      ['northup'] = 1070,
      ['southdown'] = 1068
    },
    ['name'] = "升仙坊",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1070,
    ['desc'] = "走完了十八盘，这里便是泰山顶的入口处。从这里附视山下，群山如龟伏地，河流如蚓缠绕，天地空阔，无可名状。从这里往东北走可到一个市集，往西走便是月观峰，往北走则是到玉皇顶之路。",
    ['esc'] = 1069,
    ['exits'] = { { "eastup", "northup", "southdown" } },
    ['links'] = {
      ['ask jiang baisheng about 上山;northup'] = 1071,
      ['eastup'] = 1084,
      ['southdown'] = 1069
    },
    ['name'] = "南天门",
    ['npcs'] = { "青衣武士", "weishi", "江百胜", "jiangbaisheng" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1071,
    ['links'] = {
      ['eastdown'] = 1081,
      ['southdown'] = 1070,
      ['up'] = 1074,
      ['west'] = 1072
    },
    ['name'] = "玉皇顶",
    ['npcs'] = { "红衣武士", "weishi" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1072,
    ['links'] = {
      ['east'] = 1071,
      ['northup'] = 1073
    },
    ['name'] = "丈人峰",
    ['npcs'] = { "白衣武士", "weishi" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1073,
    ['links'] = {
      ['southdown'] = 1072,
      ['walk'] = 2410
    },
    ['name'] = "北天门",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1074,
    ['desc'] = "如今这里是推选天下武林总盟主之处，各路英雄如能技压群雄，比武夺魁，便能问鼎盟主宝座，成为统领中原武林的领袖。高台上摆放着汉白玉宝座，盟主便在此坐堂议事。台上高高立着一竿旗，上书：替天行道 四个大字。 盟主左右各侍立着两位白衣武士，两边都放着一长排虎皮交椅，时常有武林前辈高手前来参见盟主。",
    ['exits'] = { { "down", "northeast", "northwest", "southeast", "southwest" } },
    ['links'] = {
      ['down'] = 1071,
      ['northeast'] = 1080,
      ['northwest'] = 1077,
      ['southeast'] = 1078,
      ['southwest'] = 1075
    },
    ['name'] = "封禅台",
    ['npcs'] = { "白衣武士", "weishi" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1075,
    ['desc'] = "这里是封禅台西南角的青龙坛。整个青龙坛是个方形的广场，正中地面上镶嵌着一条巨龙，似乎全由青铜铸成，张牙舞爪，呼之欲出。青龙上无数鳞片闪闪发光，据说每一片都从战死沙场的将士盔甲上获得。千百冤魂缠绕龙身，以无边厌气镇压此坛。",
    ['esc'] = 1074,
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1074,
      ['west'] = 1076
    },
    ['name'] = "青龙坛",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1076,
    ['links'] = {
      ['northeast'] = 1077,
      ['southeast'] = 1075
    },
    ['name'] = "正气厅",
    ['npcs'] = { "faeshizhe", "红衣武士", "weishi" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1077,
    ['desc'] = "这里是封禅台西北角的朱雀坛。整个朱雀坛是个方形的广场，四周角上各立着一竿血红的大旗。旗帜上绣着朱雀的标志，因其得名自火鸟，坛中还燃烧着一堆熊熊烈火，与迎风而舞的大旗相辉映。",
    ['esc'] = 1074,
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 1074,
      ['west'] = 1076
    },
    ['name'] = "朱雀坛",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1078,
    ['desc'] = "这里是封禅台西南角的白虎坛。整个白虎坛是个方形的广场，正中地面上站着一头白虎，似乎由整块汉白玉雕成，吊睛巨额，威风凛凛。白虎的牙齿与利爪都戴上了钢套，一望而知乃是极为锋利之物。",
    ['esc'] = 1074,
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 1079,
      ['northwest'] = 1074
    },
    ['name'] = "白虎坛",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1079,
    ['desc'] = "这里是封禅台左边的侠义厅，武林盟赏善使者平时不下山时，通常都是在这里办理武林公案。上首正中放着把太师椅，赏善使者就坐在上面开堂审理。左右各侍立着几位红衣武士，看上去威风凛凛，自有一股庄严气象。",
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 1080,
      ['southwest'] = 1078
    },
    ['name'] = "侠义厅",
    ['npcs'] = { "shangshanshizhe", "红衣武士", "weishi" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1080,
    ['desc'] = "这里是封禅台东北角的玄武坛。整个玄武坛是个方形的广场，东南，西北端各镇守着一头巨大的石狮，高达丈余，数人难以合抱。据传石狮座底各有“皇天”“后土”二字，乃人君替天行道，执掌天下的大印。",
    ['esc'] = 1074,
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1079,
      ['southwest'] = 1074
    },
    ['name'] = "玄武坛",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1081,
    ['links'] = {
      ['eastup'] = 1082,
      ['westup'] = 1071
    },
    ['name'] = "日观峰",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1082,
    ['links'] = {
      ['east'] = 1083,
      ['westdown'] = 1081
    },
    ['name'] = "探海石",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1083,
    ['links'] = {
      ['west'] = 1082
    },
    ['name'] = "东天门",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1084,
    ['links'] = {
      ['eastdown'] = 1088,
      ['eastup'] = 1085,
      ['westdown'] = 1070
    },
    ['name'] = "天街",
    ['npcs'] = { "挑夫", "tiaofu", "小贩", "xiaofan" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1085,
    ['links'] = {
      ['east'] = 1086,
      ['westdown'] = 1084
    },
    ['name'] = "围屏山",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1086,
    ['esc'] = 1085,
    ['links'] = {
      ['eastdown'] = 1087,
      ['west'] = 1085
    },
    ['name'] = "碧霞祠",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1087,
    ['links'] = {
      ['westup'] = 1085
    },
    ['name'] = "宝藏岭",
    ['npcs'] = { "进香客", "jingxiangke" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1088,
    ['desc'] = "莲花峰其实是由五座山峰攒簇而成，状如莲花，因以为名。东面有危崖万仞，叫五花崖。登上莲花峰后，可看到在盘道中的游人如小蚁般往来穿梭，故此莲花峰又叫望人峰。往上走便是莲花峰的峰顶。",
    ['exits'] = { { "northup", "westup" } },
    ['links'] = {
      ['northup'] = 1089,
      ['westup'] = 1084
    },
    ['name'] = "莲花峰",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1089,
    ['links'] = {
      ['look'] = 3086,
      ['southdown'] = 1088
    },
    ['name'] = "试心石",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 1090,
    ['desc'] = "这里是一遍流沙。抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边，一不留神踏入，就石牛入海，消失得无影无踪了，蒙古语称为爱力生。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['sand2980'] = 2980
    },
    ['name'] = "爱力生",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1091,
    ['esc'] = 2046,
    ['links'] = {
      ['east'] = 2046,
      ['north'] = 1460,
      ['southwest'] = 1092,
      ['yell boat;enter'] = 2207
    },
    ['name'] = "太湖",
    ['npcs'] = { "陆冠英", "luguanying" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1092,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。",
    ['exits'] = { { "north", "northeast", "southeast" } },
    ['links'] = {
      ['north'] = 1093,
      ['northeast'] = 1091,
      ['southeast'] = 1276
    },
    ['name'] = "山路",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1093,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1101,
      ['south'] = 1092,
      ['west'] = 1094
    },
    ['name'] = "树林",
    ['npcs'] = { "麻雀", "maque" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1094,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 1093,
      ['northwest'] = 1095
    },
    ['name'] = "树林",
    ['npcs'] = { "吕正平", "luzhengping", "范一飞", "fanyifei" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1095,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "northwest", "southeast", "west" } },
    ['links'] = {
      ['northwest'] = 1096,
      ['southeast'] = 1094,
      ['west'] = 1300
    },
    ['name'] = "树林",
    ['npcs'] = { "风良", "fengliang", "高三娘子", "gaosan" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1096,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "north", "southeast", "west" } },
    ['links'] = {
      ['north'] = 1099,
      ['southeast'] = 1095,
      ['west'] = 1097
    },
    ['name'] = "树林",
    ['npcs'] = { "李斧头", "lifutou" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1097,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "east", "northeast", "west" } },
    ['links'] = {
      ['east'] = 1096,
      ['northeast'] = 1099,
      ['west'] = 1098
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1098,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。西面是扬州城的南门。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1097,
      ['west'] = 1123
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1099,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。",
    ['exits'] = { { "north", "south", "southwest" } },
    ['links'] = {
      ['north'] = 1100,
      ['south'] = 1096,
      ['southwest'] = 1097
    },
    ['name'] = "草地",
    ['npcs'] = { "乌鸦", "wuya" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1100,
    ['desc'] = "这里是一片绿茵茵的草地，像是一方绿色的毯子铺在地上。草丛中开着一些不知名的小花，有红的、黄的，还有紫的。花瓣上、草叶上的露珠闪着晶莹的光。北面是扬州城的东门。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1115,
      ['south'] = 1099
    },
    ['name'] = "草地",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1101,
    ['desc'] = "这里便是威镇江南的长乐帮总舵所在。那长乐帮在江湖上声势非同小可，近年来更是日渐兴旺。两扇红漆大门上钉着狰狞的虎头，几个满脸横肉的帮众站在两侧。门上有一个大匾(bian)，两盏气死风灯来回摇摆。旁边有一座碑(bei) ，上面刻着一些文字。",
    ['esc'] = 1093,
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['kill qiu shanfeng;enter'] = 1102,
      ['south'] = 1093
    },
    ['name'] = "大门",
    ['npcs'] = { "邱山风", "qiushanfeng" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1102,
    ['desc'] = "大厅中一股肃杀威严之气。厅堂极为宽大，能容下数十人之众。只见四周桌上点着明晃晃的巨烛，正中空着一张虎皮交椅。不时有帮众经过这里，都是屏息静气地低头走过。。",
    ['exits'] = { { "north", "out" } },
    ['links'] = {
      ['north'] = 1103,
      ['out'] = 1101
    },
    ['name'] = "大厅",
    ['npcs'] = { "贝海石", "beihaishi" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1103,
    ['desc'] = "宽敞的走廊人来人往，再向内便是总舵的内宅了。西面是间干杂活的柴房，向东有个小小的亭子。一些日常守卫的帮众警惕地注视着每个人。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1112,
      ['north'] = 1105,
      ['south'] = 1102,
      ['west'] = 1104
    },
    ['name'] = "走廊",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1104,
    ['desc'] = "一间简单的柴房，普通的帮众可以在这里干点杂活。劈好的木柴凌乱地堆在墙角，旁边是砍柴刀（chaidao）和笤帚（tiaozhou）。门后还有个水缸，却已经空了。时而也有帮众过来打个盹。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1103
    },
    ['name'] = "柴房",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1105,
    ['desc'] = "这里往来的人少了些，西面不断传来阵阵吵闹之声，有时还夹杂着怒骂和尖叫。空中弥漫着烟酒的气味。地上显得甚是肮脏，抛弃着一些油腻的残羹剩菜。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1111,
      ['north'] = 1107,
      ['south'] = 1103,
      ['west'] = 1106
    },
    ['name'] = "走廊",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1106,
    ['desc'] = "这是帮众们酗酒赌钱的的小屋，正中的方桌上杯盘狼籍，有人醉倒在一旁，不醒人事。隔扇后面另有一张赌桌，几个帮众正在吆五喝六地赌钱。屋内烛光摇曳，似乎没有人注意你进来。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1105
    },
    ['name'] = "小屋",
    ['npcs'] = { "帮众", "changlebangzhong" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1107,
    ['desc'] = "这是帮主及总管商讨机密大事的所在，正中是一张太师椅，门上吊着半旧的红绸软帘。墙上附庸风雅地挂着几张山水字画，一望可知均是俗手之作。窗前几盆菊花倒是十分繁茂。向东有个厨房。向西是睡房，你隐隐约约听见打鼾声从房里传出来。",
    ['esc'] = 1105,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1110,
      ['kill situ heng;north'] = 1109,
      ['south'] = 1105,
      ['west'] = 1108
    },
    ['name'] = "小厅",
    ['npcs'] = { "司徒横", "situheng" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1108,
    ['desc'] = "这里是长乐帮的睡房，屋里灯光黑暗，几张略旧的木床靠在屋内的墙角。因为最近刺客盛行，门口有几个人把守。好让帮中弟兄能安然入睡，不必害怕行刺。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1107
    },
    ['name'] = "睡房",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1109,
    ['desc'] = "室内陈设甚是奢华，极大的床边有张朱漆书桌，桌旁两张椅子，上铺锦垫。床前罗帐低垂，隐约看见床上似乎无人。窗前的香炉中青烟袅袅，你只觉置身于一个香喷喷，软绵绵的神仙洞府。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1107
    },
    ['name'] = "卧室",
    ['npcs'] = { "侍剑", "shijian" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1110,
    ['desc'] = "这里是长乐帮的厨房。位于卧室之外的一间大房。房角里有一只小炭炉。也不知道在炖著什么东西，波波波的直响。桌子上放著一些煮好的食物，香味扑鼻。如果不够，还可以命令(serve)下人准备。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1107
    },
    ['name'] = "厨房",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1111,
    ['desc'] = "这个花园是典型的江南风格，精巧细致。园中花卉虽没有什么名贵品种，也是争奇斗妍。正中一条石子铺就的小路，上面遍布青苔，甚是湿滑。向东是一条甬道。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1113,
      ['south'] = 1112,
      ['west'] = 1105
    },
    ['name'] = "花园",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1112,
    ['links'] = {
      ['north'] = 1111,
      ['west'] = 1103
    },
    ['name'] = "八角亭",
    ['npcs'] = { "丁当", "dingdang" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1113,
    ['desc'] = "长长的甬道通向一个石室，旁边壁上每隔不远便有一盏油灯，头上是高高的拱顶，显得有些阴森可怖。几名帮众在这里把守，闲杂人等不能随意前进。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['kill changle bangzhong;east'] = 1114,
      ['west'] = 1111
    },
    ['name'] = "甬道",
    ['npcs'] = { "帮众", "changlebangzhong" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1114,
    ['desc'] = "昏暗的石屋没有窗户，乃是长乐帮私设的刑堂及囚室。周围摆放着几件刑具，墙上有些新旧不一的血痕，令人不寒而栗。室内甚是潮湿，头顶不时滴下水珠。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1113
    },
    ['name'] = "石室",
    ['npcs'] = { "展飞", "zhanfei" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1115,
    ['desc'] = "这是东城门，城门正上方刻着“东门”两个楷书大字。城墙上贴着几张官府告示(gaoshi)。官兵们警惕地注视着过往行人，好不威严。这里车水马龙，到处都是行人。虽然这里是城门口，但是小贩们也来到这里，不远处，有卖水的、卖苹果的、橘子香瓜、零食小点，真是要什么有什么。一条笔直的青石板大道向东西两边延伸。东边是郊外，北面有一片茂盛的青竹林。",
    ['esc'] = 1025,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1056,
      ['north'] = 1122,
      ['south'] = 1100,
      ['west'] = 1025
    },
    ['name'] = "东门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1116,
    ['desc'] = "这是一间破破烂烂的土地庙，庙里破败不堪，土地神像推在一旁，梁上地下也布满了灰尘。一看就知道已经很久没有人来清理过了。正中放着个大香案，上面零乱地扔着几根吃剩下来的鸡骨头。也许正是因为隐蔽的原因吧，据说丐帮江南分舵就被设在此处。香案黑洞洞的，下边好像有个大洞。",
    ['esc'] = 1117,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1117,
      ['south'] = 1122
    },
    ['name'] = "土地庙",
    ['npcs'] = { "鲁有脚", "luyoujiao", "彭有敬", "pengyoujing" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1117,
    ['desc'] = "这是一条竹林小道，笔直的朝东面延伸。两旁尽是遮天蔽日的茂密的竹林，南边隐隐有一座小破庙。",
    ['esc'] = 1116,
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['kill jian zhanglao;east'] = 1118,
      ['south'] = 1116
    },
    ['name'] = "竹林小道",
    ['npcs'] = { "简长老", "jianzhanglao" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1118,
    ['desc'] = "这是一条竹林小道，两旁尽是遮天蔽日的茂密的竹林。",
    ['esc'] = 1121,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['items'] = { "黄竹棒", "huangzhubang", "竹棒", "zhubang" },
    ['links'] = {
      ['east'] = 1121,
      ['north'] = 1119,
      ['west'] = 1117
    },
    ['name'] = "竹林小道",
    ['npcs'] = { "黄竹棒", "huangzhubang", "竹棒", "zhubang" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1119,
    ['desc'] = "这是一条竹林小道，两旁尽是遮天蔽日的茂密的竹林。扑鼻而来是一阵狗肉香味。有两个小叫化正在一块大石边这里烤肉。看来这里是丐帮弟子为扬州城内的帮中长老们烧菜做饭的地方。",
    ['exits'] = { { "south", "southeast", "west" } },
    ['items'] = { "扬州炒饭", "firedrice", "烤鸡腿", "jitui", "红烧狗肉", "gourou", "红烧鸡翅膀", "chickenwing" },
    ['links'] = {
      ['south'] = 1118,
      ['southeast'] = 1121,
      ['west'] = 1117
    },
    ['name'] = "竹林小道",
    ['npcs'] = { "小叫化", "beggar" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1120,
    ['links'] = {
      ['northwest'] = 2609
    },
    ['name'] = "太乙武馆",
    ['npcs'] = { "凌虚子", "lingxuzi" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 1121,
    ['links'] = {
      ['northwest'] = 1119,
      ['west'] = 1118
    },
    ['name'] = "林间小屋",
    ['npcs'] = { "洪七公", "hongqigong" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1122,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2970,
      ['north'] = 1122,
      ['south'] = 1115,
      ['west'] = 1122
    },
    ['name'] = "青竹林",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1123,
    ['desc'] = "这是南门。城墙被当成了广告牌，贴满了花花绿绿各行各业的广告，官府的告示(gaoshi)因此不太显眼。官兵们被近处的欢声笑语所吸引，似乎不是很认真在执勤。一条笔直的青石板大道向南北两边延伸。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1098,
      ['north'] = 993,
      ['south'] = 1124,
      ['west'] = 1041
    },
    ['name'] = "南门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1124,
    ['desc'] = "你走在一条青石大道上，人来人往非常繁忙，不时地有人骑着马匆匆而过。大道两旁有一些小货摊，似乎是一处集市。南边就是江南一带有名的太湖，西面是崇山峻岭，北边通向扬州城。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1123,
      ['south'] = 1298
    },
    ['name'] = "青石大道",
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 1125,
    ['desc'] = "大道两边遍植青松，满目苍翠，掩盖皓雪。被称为“九里雪松”。东边是洪春桥，西边便到了灵隐寺，南边一直向前可达浙南和闽北。",
    ['exits'] = { { "east", "northwest", "southup", "west" } },
    ['links'] = {
      ['east'] = 1262,
      ['northwest'] = 1297,
      ['southup'] = 1147,
      ['west'] = 1126
    },
    ['name'] = "大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1126,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个都喜气洋洋。西南边是灵隐寺和飞来峰。往南是上天竺。",
    ['exits'] = { { "east", "southup", "west" } },
    ['links'] = {
      ['east'] = 1125,
      ['southup'] = 1137,
      ['west'] = 1127
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1127,
    ['desc'] = "大道上挤满了来灵隐寺上香和上飞来峰的游客。北边过了小溪就是灵隐寺了。南边是上飞来峰的路。",
    ['exits'] = { { "east", "south", "westup" } },
    ['links'] = {
      ['east'] = 1126,
      ['south'] = 1132,
      ['westup'] = 1128
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1128,
    ['links'] = {
      ['eastdown'] = 1127,
      ['enter'] = 1129
    },
    ['name'] = "灵隐寺",
    ['npcs'] = { "知客僧", "zhikeseng" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1129,
    ['desc'] = "走进大殿，只见正面坐着袒胸露腹的弭勒佛，两旁是四大天王，後面是神态威严的韦驮菩萨。天王殿後面便是大雄宝殿。",
    ['exits'] = { { "north", "out" } },
    ['links'] = {
      ['north'] = 1130,
      ['out'] = 1128
    },
    ['name'] = "天王殿",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1130,
    ['desc'] = "天王殿後是另一座高达三十几米的大殿。匾上写着“大雄宝殿”。殿前有两座八角九层石塔。往南又进了天王殿。",
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['enter'] = 1131,
      ['south'] = 1129
    },
    ['name'] = "大雄宝殿",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1131,
    ['desc'] = "殿内正中一尊如来佛像，两旁塑有二十尊诸天的佛像，大殿後壁有五十三参海岛像，岛上有姿态各异的大小佛像一百五十个。灵隐寺时常延请外寺高僧前来讲经说佛。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1130
    },
    ['name'] = "大雄宝殿",
    ['npcs'] = { "枯木禅师", "kumuchanshi" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1132,
    ['links'] = {
      ['eastup'] = 1135,
      ['north'] = 1127,
      ['westup'] = 1133
    },
    ['name'] = "飞来峰",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1133,
    ['links'] = {
      ['eastdown'] = 1132,
      ['northwest'] = 1134
    },
    ['name'] = "龙泓洞",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1134,
    ['links'] = {
      ['southeast'] = 1133
    },
    ['name'] = "射旭洞",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1135,
    ['links'] = {
      ['eastup'] = 1136,
      ['westdown'] = 1132
    },
    ['name'] = "清林洞",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1136,
    ['links'] = {
      ['westdown'] = 1135
    },
    ['name'] = "翠微亭",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1137,
    ['desc'] = "一条被人走出来的山路，弯弯曲曲地向上延伸。走在山路上，只见两旁峰峦秀丽，景色怡人。不时有进香客擦肩而过。南上便到了下天竺。北下就是大道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 1126,
      ['southup'] = 1138
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1138,
    ['links'] = {
      ['northdown'] = 1137,
      ['southup'] = 1139
    },
    ['name'] = "法镜寺",
    ['npcs'] = { "进香客", "jinxiangke", "小沙弥", "xiaoshami" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1139,
    ['desc'] = "走在这条不是很宽的山路上，只见两旁峰峦秀丽，景色怡人。一条小溪在路边潺潺流过，溪畔有一农家。山村小景，使人有退隐江湖之意。南上便到了中天竺。北下就是下天竺。",
    ['esc'] = 1138,
    ['exits'] = { { "northdown", "southup" }, { "northdown", "southup", "gate" } },
    ['links'] = {
      ['northdown'] = 1138,
      ['southup'] = 1140
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1140,
    ['links'] = {
      ['northdown'] = 1139,
      ['southup'] = 1141
    },
    ['name'] = "法净寺",
    ['npcs'] = { "进香客", "jinxiangke", "小沙弥", "xiaoshami" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1141,
    ['desc'] = "小溪横过山路，跨溪有一座小石桥。溪边农家小孩在嬉戏玩乐。南上便到了上天竺。北下就是中天竺。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 1140,
      ['southup'] = 1142
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1142,
    ['links'] = {
      ['eastdown'] = 1143,
      ['northdown'] = 1141
    },
    ['name'] = "法喜寺",
    ['npcs'] = { "老和尚", "sengren", "进香客", "jinxiangke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1143,
    ['desc'] = "走在这弯弯的小路上，看着沿途山峰云影，松竹青葱，岩石斑驳。不禁感到胸怀舒畅。西上便到了上天竺。东下就到了龙井。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 1144,
      ['westup'] = 1142
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1144,
    ['desc'] = "走在小路上，只见漫山遍野都是绿油油的茶蓬。农家少女们在欢笑声中采茶。山路延伸向东西两边，北边就是龙井，东北边有一条土路。",
    ['exits'] = { { "east", "north", "northeast", "south", "westup" } },
    ['links'] = {
      ['east'] = 1150,
      ['north'] = 1148,
      ['northeast'] = 1145,
      ['south'] = 1295,
      ['westup'] = 1143
    },
    ['name'] = "山路",
    ['npcs'] = { "采茶女", "girl" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1145,
    ['desc'] = "路旁一条小溪。溪水哗哗地流着，不时有鱼儿(fish)跃出水面。溪旁几各男孩正低着头专心在钓鱼。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1146,
      ['southwest'] = 1144
    },
    ['name'] = "土路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1146,
    ['links'] = {
      ['northup'] = 1147,
      ['southwest'] = 1145
    },
    ['name'] = "茅家埠",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1147,
    ['links'] = {
      ['northdown'] = 1125,
      ['southdown'] = 1146
    },
    ['name'] = "黄泥岭",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1148,
    ['links'] = {
      ['east'] = 1149,
      ['south'] = 1144
    },
    ['name'] = "龙井",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1149,
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1148
    },
    ['name'] = "茶室",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1150,
    ['links'] = {
      ['eastdown'] = 1151,
      ['west'] = 1144
    },
    ['name'] = "烟霞洞",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1151,
    ['links'] = {
      ['eastdown'] = 1152,
      ['westup'] = 1150
    },
    ['name'] = "水乐洞",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1152,
    ['links'] = {
      ['eastdown'] = 1153,
      ['westup'] = 1151
    },
    ['name'] = "满觉陇",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1153,
    ['links'] = {
      ['east'] = 1154,
      ['westup'] = 1152
    },
    ['name'] = "石屋洞",
    ['npcs'] = { "花蛛", "huazhu", "蝎子", "scorpion" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1154,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道伸向东北和南两边，往北是另一条大道。",
    ['exits'] = { { "northeast", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 1162,
      ['southwest'] = 1155,
      ['west'] = 1153
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1155,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道伸向东北和南两边，往北是另一条大道。",
    ['exits'] = { { "northeast", "south", "west" } },
    ['links'] = {
      ['northeast'] = 1154,
      ['south'] = 1156,
      ['west'] = 1153
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1156,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道伸向南北两边，往西是虎跑泉，往东是一条山路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1160,
      ['north'] = 1155,
      ['south'] = 1158,
      ['west'] = 1157
    },
    ['name'] = "青石大道",
    ['npcs'] = { "挑夫", "tiaofu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1157,
    ['links'] = {
      ['east'] = 1156
    },
    ['name'] = "虎跑泉",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1158,
    ['links'] = {
      ['east'] = 1277,
      ['north'] = 1156,
      ['westup'] = 1159
    },
    ['name'] = "钱塘江畔",
    ['npcs'] = { "剑客", "jianke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1159,
    ['links'] = {
      ['eastdown'] = 1158
    },
    ['name'] = "六和塔",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1160,
    ['links'] = {
      ['eastup'] = 1161,
      ['west'] = 1156
    },
    ['name'] = "玉皇山",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1161,
    ['desc'] = "山路崎岖，曲折蜿延。四周林木苍翠，修竹茂密。山路旁有一山洞，据说洞里有时会传出虎哮声，故名老虎洞。西边是下山的路，往东下山便到了山底。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 1263,
      ['westdown'] = 1160
    },
    ['name'] = "山路",
    ['npcs'] = { "麻雀", "maque" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1162,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道伸向东和西南两边，往北是另一条大道。",
    ['exits'] = { { "east", "north", "southwest" } },
    ['links'] = {
      ['east'] = 1184,
      ['north'] = 1163,
      ['southwest'] = 1154
    },
    ['name'] = "青石大道",
    ['npcs'] = { "刀客", "daoke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1163,
    ['desc'] = "一条宽敞的大道上却游人稀少。原来这里沿路住着的都是达官贵人。本来风景秀丽之处，却显的一片萧瑟。路的西边是一座庄园，大道向南北延伸。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1165,
      ['south'] = 1162,
      ['west'] = 1164
    },
    ['name'] = "沿湖大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1164,
    ['links'] = {
      ['east'] = 1163
    },
    ['name'] = "刘庄",
    ['npcs'] = { "管家", "guanjia", "家丁", "jiading" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1165,
    ['desc'] = "路的东边是一座小山。山上郁郁葱葱，种满了树。山上本是一处观赏西湖的好地方，但却被丁财主占为私有。大路向东北和南延伸。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 1166,
      ['south'] = 1163
    },
    ['name'] = "大路",
    ['npcs'] = { "挑夫", "tiaofu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1166,
    ['desc'] = "一条宽敞的大道上却游人稀少。原来这里沿路住着的都是达官贵人。本来风景秀丽之处，却显的一片萧瑟。大道向西南和北延伸。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 1167,
      ['southwest'] = 1165
    },
    ['name'] = "沿湖大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1167,
    ['desc'] = "一条宽敞的大道上却游人稀少。原来这里沿路住着的都是达官贵人。本来风景秀丽之处，却显的一片萧瑟。路的西边是一座庄园，大道向南北延伸。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1169,
      ['south'] = 1166,
      ['west'] = 1168
    },
    ['name'] = "沿湖大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1168,
    ['links'] = {
      ['east'] = 1167
    },
    ['name'] = "郭庄",
    ['npcs'] = { "大狼狗", "wolfdog" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1169,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。往西是去玉泉寺的路。大道则延伸向东边和西南边。",
    ['exits'] = { { "east", "south", "southwest", "westup" } },
    ['links'] = {
      ['east'] = 1173,
      ['south'] = 1167,
      ['southwest'] = 1172,
      ['westup'] = 1170
    },
    ['name'] = "青石大道",
    ['npcs'] = { "挑夫", "tiaofu", "刀客", "daoke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1170,
    ['links'] = {
      ['eastdown'] = 1169,
      ['west'] = 1171
    },
    ['name'] = "玉泉",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1171,
    ['links'] = {
      ['east'] = 1170
    },
    ['name'] = "玉泉书院",
    ['npcs'] = { "顾炎武", "guyanwu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1172,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。往西是洪春桥。大道则延伸向东北边。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1169,
      ['west'] = 1262
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1173,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道延伸向东西两边。南边则通往苏堤。北边是岳王庙。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1202,
      ['north'] = 1260,
      ['south'] = 1174,
      ['west'] = 1169
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1174,
    ['desc'] = "苏堤是诗人苏东坡在主持浚深西湖时用湖泥和草筑成的。苏东坡曾有诗记述此事；“我在钱塘拓湖渌，大堤士女争昌丰。六桥横绝天汉上，北山始与南屏通。忽惊二十五万丈，老葑席卷苍烟空。”往北便是大道，南边是跨虹桥。跨虹桥乃苏堤六桥由北至南的第一座。桥一边是岳湖，桥的另一边是西湖。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1173,
      ['south'] = 1175
    },
    ['name'] = "苏堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1175,
    ['desc'] = "苏堤上，游客们有的林荫大道上漫步吟诗，高谈阔论；有的随机就石，临水而坐；有的伶立湖边，静享湖景。北边是跨虹桥，南面是东浦桥，西面是去曲园风荷。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1174,
      ['south'] = 1178,
      ['west'] = 1176
    },
    ['name'] = "苏堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1176,
    ['desc'] = "跨过小拱桥，迎面有一亭院，旁边立着石碑，上题“曲院风荷。”往东是回苏堤。",
    ['exits'] = { { "east", "enter" } },
    ['links'] = {
      ['east'] = 1175,
      ['enter'] = 1177
    },
    ['name'] = "曲院风荷",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1177,
    ['desc'] = "走进亭院，只见临湖一座小榭。柱上有一对联(duilian)。 依榭观湖，只见荷花满湖，茭荷深处，香远益清。杨万里曾有题咏“毕竟西湖六月中，风光不与四时同。接天莲叶无穷碧，映日荷花别样红”。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1176
    },
    ['name'] = "曲院风荷",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1178,
    ['desc'] = "寒冬，瑞雪霏霏中，不少游人踏雪观景。从堤上极目远眺，只见四周玉树琼林。北边是东浦桥，南面是压堤桥。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1175,
      ['south'] = 1179
    },
    ['name'] = "苏堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1179,
    ['desc'] = "春晓，漫步林荫道上，烟柳笼纱，雀鸟欢鸣，一片生机。苏堤春晓被列为西湖十景之首，果然名不虚传。北边是压堤桥，南面是望山桥。东面一片梅林，林后似乎有座院落，但看不真切。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1178,
      ['south'] = 1180
    },
    ['name'] = "苏堤",
    ['npcs'] = { "麻雀", "maque", "家丁", "jiading", "乌鸦", "wuya" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1180,
    ['desc'] = "每当盛夏，游客到此纷纷寻荫小息，堤上绿树交柯，鸣蝉噪鼓。北边是望山桥，南面锁澜桥。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1179,
      ['south'] = 1181
    },
    ['name'] = "苏堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1181,
    ['desc'] = "秋月之夜，月下观湖，满湖银波粼粼，阵阵微风，风中桂子飘香，令人为之心醉。堤边泊着小舟是送游客去三潭映月的。往西边是去花港，东面可见三潭映月遥立湖中，北边是锁澜桥，南面映波桥。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1180,
      ['south'] = 1183,
      ['west'] = 1182
    },
    ['name'] = "苏堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1182,
    ['links'] = {
      ['east'] = 1181
    },
    ['name'] = "花港观鱼",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1183,
    ['desc'] = "苏堤是诗人苏东坡在主持浚深西湖时用湖泥和草筑成的。苏东坡曾有诗记述此事；“我在钱塘拓湖渌，大堤士女争昌丰。六桥横绝天汉上，北山始与南屏通。忽惊二十五万丈，老葑席卷苍烟空。”往南便是大道，北边是映波桥。映波桥乃苏堤六桥由至北南的第一座。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1181,
      ['south'] = 1184
    },
    ['name'] = "苏堤",
    ['npcs'] = { "书生", "shusheng" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1184,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道伸向东西两边，往北是苏堤。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1185,
      ['north'] = 1183,
      ['west'] = 1162
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1185,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。北边可上雷峰，南边是净慈寺。",
    ['exits'] = { { "east", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 1189,
      ['northup'] = 1188,
      ['south'] = 1186,
      ['west'] = 1184
    },
    ['name'] = "青石大道",
    ['npcs'] = { "刀客", "daoke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1186,
    ['desc'] = "净慈寺，原名慧日永明院，又叫兴教寺。净慈寺面向西湖，後拥苍然挺秀的南屏山。往北就回到大道上。",
    ['exits'] = { { "enter", "north" } },
    ['links'] = {
      ['enter'] = 1187,
      ['north'] = 1185
    },
    ['name'] = "净慈寺",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1187,
    ['desc'] = "净慈寺有前，中，後三殿，以中间的大雄宝殿最为壮观。大雄宝殿，外观两层，黄色琉璃瓦屋顶，特别显的精美宏伟。寺廊的钟声在苍烟暮霭中回荡，抑扬动听，这就是西湖十景之一“南屏晚钟”的来历。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1186
    },
    ['name'] = "净慈寺",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1188,
    ['links'] = {
      ['southdown'] = 1185
    },
    ['name'] = "夕照山",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1189,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。东北和西边各是一条大道。西南边是上玉皇山的山路。",
    ['exits'] = { { "northeast", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 1192,
      ['southwest'] = 1190,
      ['west'] = 1185
    },
    ['name'] = "青石大道",
    ['npcs'] = { "趟子手", "tangzishou" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1190,
    ['links'] = {
      ['northeast'] = 1189,
      ['westup'] = 1191
    },
    ['name'] = "玉皇山脚",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1191,
    ['desc'] = "山路崎岖，曲折蜿延。四周林木苍翠，修竹茂密。山路旁是涵碧亭，在这里极目远眺，群山环湖尽收眼底。西边是上山的路，往东便是下山的路。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 1190,
      ['westup'] = 1263
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1192,
    ['desc'] = "沿湖大道旁店铺林立，长街古朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。西边有一花园，游人进进出出，十分热闹。东边是名医胡庆余开的药铺。",
    ['exits'] = { { "east", "northeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 1259,
      ['northeast'] = 1196,
      ['southwest'] = 1189,
      ['west'] = 1193
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1193,
    ['links'] = {
      ['east'] = 1192,
      ['west'] = 1194
    },
    ['name'] = "清波门",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1194,
    ['links'] = {
      ['east'] = 1193,
      ['northeast'] = 1195
    },
    ['name'] = "聚景园",
    ['npcs'] = { "剑客", "jianke" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1195,
    ['links'] = {
      ['southwest'] = 1194
    },
    ['name'] = "柳浪桥",
    ['npcs'] = { "麻雀", "maque", "乌鸦", "wuya" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1196,
    ['desc'] = "沿湖大道旁店铺林立，长街古朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。街东边有一家客店。",
    ['exits'] = { { "east", "north", "southwest" } },
    ['links'] = {
      ['east'] = 1257,
      ['north'] = 1197,
      ['southwest'] = 1192
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1197,
    ['desc'] = "沿湖大道旁店铺林立，长街古朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。街东边的一家店铺里传来叮叮当当的打铁声。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1256,
      ['north'] = 1198,
      ['south'] = 1196
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1198,
    ['desc'] = "沿湖大道旁店铺林立，长街古朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。街的东边是一座酒楼。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1255,
      ['north'] = 1199,
      ['south'] = 1197
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1199,
    ['desc'] = "沿湖大道旁店铺林立，长街古朴，屋舍鳞次栉比，道上人来车往，一片太平热闹景象。街的东边是一座镖局。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1247,
      ['north'] = 1200,
      ['south'] = 1198
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1200,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道延伸向西边。断桥在大道的西南边。南边则是另一条大道。东北面有一条小路，虽然不宽，也算平整。",
    ['exits'] = { { "northeast", "south", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 1214,
      ['south'] = 1199,
      ['southwest'] = 1209,
      ['west'] = 1201
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1201,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道延伸向东边和西南边。朝北走便是上宝石山。",
    ['exits'] = { { "east", "northup", "west" } },
    ['links'] = {
      ['east'] = 1200,
      ['northup'] = 1212,
      ['west'] = 1202
    },
    ['name'] = "青石大道",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1202,
    ['desc'] = "大道上游人，或步行，或乘轿，或骑马。个个喜气洋洋的来游西湖。大道延伸向西边和东北边。朝北走便是上北山。南边则通往西冷桥。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1201,
      ['north'] = 1210,
      ['south'] = 1203,
      ['west'] = 1173
    },
    ['name'] = "青石大道",
    ['npcs'] = { "趟子手", "tangzishou" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1203,
    ['links'] = {
      ['north'] = 1202,
      ['southeast'] = 1204
    },
    ['name'] = "西冷桥",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1204,
    ['links'] = {
      ['east'] = 1207,
      ['northeast'] = 1206,
      ['northwest'] = 1203,
      ['southup'] = 1205
    },
    ['name'] = "孤山",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1205,
    ['links'] = {
      ['northdown'] = 1204
    },
    ['name'] = "孤山平台",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1206,
    ['links'] = {
      ['southeast'] = 1207,
      ['southwest'] = 1204
    },
    ['name'] = "放鹤亭",
    ['npcs'] = { "吴量", "wuliang" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1207,
    ['links'] = {
      ['northeast'] = 1208,
      ['northwest'] = 1206,
      ['west'] = 1204
    },
    ['name'] = "平湖秋月",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1208,
    ['links'] = {
      ['east'] = 1209,
      ['southwest'] = 1207
    },
    ['name'] = "白堤",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1209,
    ['links'] = {
      ['northeast'] = 1200,
      ['west'] = 1208
    },
    ['name'] = "断桥",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1210,
    ['desc'] = "山上林木茂密，就是炎夏这里还是清凉依旧。朝北走便到了黄龙洞。南边则是下山的路。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1211,
      ['south'] = 1202
    },
    ['name'] = "山路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1211,
    ['links'] = {
      ['south'] = 1210
    },
    ['name'] = "黄龙洞",
    ['npcs'] = { "毒蛇", "snake" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1212,
    ['links'] = {
      ['northup'] = 1213,
      ['southdown'] = 1201
    },
    ['name'] = "宝石山",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1213,
    ['links'] = {
      ['southdown'] = 1212
    },
    ['name'] = "保淑塔",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1214,
    ['desc'] = "这是西湖边上的一条小路，西南面可以望见西湖，路边种着很多的柳树，柳枝随风轻轻摇摆。路上的行人已经不多了，偶尔有些劲装大汗匆匆走过。东面是一条青石路，不知道通向哪里。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1215,
      ['southwest'] = 1200
    },
    ['name'] = "小路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1215,
    ['desc'] = "你的眼前出现一条长长的青石路，两旁是郁郁葱葱的树林，不时传来几声鸟叫，叫人顿时心情舒畅。青石表面已被磨的甚是光滑，看来年代颇久。西面是一条小路，通往西湖，往北就可以看见天鹰教的大门了。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1216,
      ['west'] = 1214
    },
    ['name'] = "青石路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1216,
    ['links'] = {
      ['kill shou wei;north'] = 1217,
      ['south'] = 1215
    },
    ['name'] = "天鹰教大门",
    ['npcs'] = { "殷无禄", "yinwulu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1217,
    ['desc'] = "你的眼前出现一条长长的青石路，直通往广场。两旁是郁郁葱葱的树林，不时传来几声鸟叫，叫人顿时心情舒畅。青石表面已被磨的甚是光滑，看来年代颇久。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1218,
      ['south'] = 1216
    },
    ['name'] = "青石路",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1218,
    ['desc'] = "这里是一个由一块块石板铺成的广场，广场上立着几根旗杆，一面面天鹰旗随风飘扬。四周是石头砌成的栏杆。广场上人来人往，天鹰教大的聚会都在这里举行。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1244,
      ['north'] = 1222,
      ['south'] = 1217,
      ['west'] = 1219
    },
    ['name'] = "广场",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1219,
    ['desc'] = "这里是一个练武场，场上排着一些木桩(muzhuang)和木人(muren)。几名弟子在不停的击打练习。还有些弟子蹲着马步，跟师傅练着武功。每个月这里都要举行一次比武，以检查教众的武功进度。",
    ['esc'] = 1218,
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1218,
      ['north'] = 1221,
      ['south'] = 1220
    },
    ['name'] = "练武场",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1220,
    ['desc'] = "这里是天鹰教的兵器房，四周放这几个兵器架，上面是天鹰教各弟子平时练武用的兵器。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1219
    },
    ['name'] = "兵器房",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1221,
    ['links'] = {
      ['south'] = 1219
    },
    ['name'] = "饭厅",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1222,
    ['desc'] = "这是一座宏伟的大殿，平时天鹰教首领们就在这里发号施令。殿上竖着几根龙柱，两行椅子整齐的摆在两边。正对殿门的墙上挂着一幅巨图，图上画着一只雄鹰，两边还有一幅对联(duilian)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1237,
      ['north'] = 1242,
      ['south'] = 1218,
      ['west'] = 1223
    },
    ['name'] = "大殿",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1223,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的东边是一座大殿。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1222,
      ['north'] = 1227,
      ['west'] = 1224
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1224,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的北边通往青龙坛，南边是玄武坛。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1223,
      ['north'] = 1226,
      ['south'] = 1225
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1225,
    ['desc'] = "这里是天鹰教五坛之一的玄武坛。大厅正面高悬一块牌匾，上书两个烫金大字“玄武”，由教主亲提。厅里摆着一面屏风，屏风上画着一幅武士图，甚是威风。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1224
    },
    ['name'] = "玄武坛",
    ['npcs'] = { "白龟寿", "baiguishou" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1226,
    ['desc'] = "这里是天鹰教五坛之一的青龙坛。大厅正面高悬一块牌匾，上书两个烫金大字“青龙”，由教主亲提。厅里摆着一面屏风，屏风上画着一幅青龙图，甚是威风。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1224
    },
    ['name'] = "青龙坛",
    ['npcs'] = { "程坛主", "chengtanzhu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1227,
    ['desc'] = "你正走在一条长廊之上, 长廊蜿蜒曲折, 两旁是如画景象. 不时看见教众忙忙碌碌地走过。长廊北边通往天鹰教三堂，南边是五坛。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1228,
      ['south'] = 1223
    },
    ['name'] = "长廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1228,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的西边可达紫微堂，东边是天微堂。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1230,
      ['south'] = 1227,
      ['west'] = 1229
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1229,
    ['links'] = {
      ['east'] = 1228
    },
    ['name'] = "紫微堂",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1230,
    ['links'] = {
      ['east'] = 1235,
      ['north'] = 1231,
      ['west'] = 1228
    },
    ['name'] = "天微堂",
    ['npcs'] = { "殷野王", "yinyewang" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1231,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的南边可达天微堂，北边是教主大厅。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1232,
      ['south'] = 1230
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1232,
    ['links'] = {
      ['east'] = 1234,
      ['south'] = 1231,
      ['west'] = 1233
    },
    ['name'] = "教主大厅",
    ['npcs'] = { "殷天正", "yintianzheng" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1233,
    ['desc'] = "这是教主休息的地方。一张床摆在东首，床上珠罗纱的帐子。西首一张几上供着一盆兰花，架子上停着一只白鹦鹉。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1232
    },
    ['name'] = "厢房",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1234,
    ['desc'] = "这是天鹰教的书房，靠墙摆放着一溜书架，上面整齐地排列着各种书籍。屋子正中是一张墨色小几，几上的香炉冒出缕缕轻烟，几前有个蒲团可供你盘坐而读，除此之外别无他物。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1232
    },
    ['name'] = "书房",
    ['npcs'] = { "殷无福", "yinwufu", "殷无寿", "yinwushou" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1235,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的西边可达天微堂，东边是天市堂。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1241,
      ['south'] = 1236,
      ['west'] = 1230
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1236,
    ['desc'] = "你正走在一条长廊之上, 长廊蜿蜒曲折, 两旁是如画景象. 不时看见教众忙忙碌碌地走过。长廊北边通往天鹰教三堂，南边是五坛。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1235,
      ['south'] = 1237
    },
    ['name'] = "长廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1237,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的西边是一座大殿。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1238,
      ['north'] = 1236,
      ['west'] = 1222
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1238,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的北边是白虎坛，南边是朱雀坛。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1240,
      ['south'] = 1239,
      ['west'] = 1237
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1239,
    ['desc'] = "这里是天鹰教五坛之一的朱雀坛。大厅正面高悬一块牌匾，上书两个烫金大字“朱雀”，由教主亲提。厅里摆着一面屏风，屏风上画着一幅朱雀图，甚是威风。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1238
    },
    ['name'] = "朱雀坛",
    ['npcs'] = { "常金鹏", "changjinpeng" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1240,
    ['desc'] = "这里是天鹰教五坛之一的白虎坛。大厅正面高悬一块牌匾，上书两个烫金大字“白虎”，由教主亲提。厅里摆着一面屏风，屏风上画着一幅白虎图，甚是威风。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1238
    },
    ['name'] = "白虎坛",
    ['npcs'] = { "朴清", "piaoqing" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1241,
    ['links'] = {
      ['west'] = 1235
    },
    ['name'] = "天市堂",
    ['npcs'] = { "李天恒", "litianheng" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1242,
    ['desc'] = "这是一条非常精美的走廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。走廊的南边是一座大殿，北边通往神蛇坛。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1243,
      ['south'] = 1222
    },
    ['name'] = "走廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1243,
    ['links'] = {
      ['south'] = 1242
    },
    ['name'] = "神蛇坛",
    ['npcs'] = { "封坛主", "fengtanzhu" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1244,
    ['desc'] = "这是一个静悄悄的院子。院子里种着几棵大槐树，把热辣辣的阳光遮住。树上不时的传来几声鸟叫，令人甚感舒适。院子的东面和南面有几间大的睡房。",
    ['esc'] = 1218,
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1246,
      ['south'] = 1245,
      ['west'] = 1218
    },
    ['name'] = "院子",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1245,
    ['desc'] = "这里是天鹰教女弟子睡觉的地方，一进门就闻到一阵悠悠的香气。墙壁上挂着一幅工笔仕女图，西首一张几上供着一盆兰花。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1244
    },
    ['name'] = "女厢房",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1246,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。房里别无他物，只有中间放着一张收拾得舒舒服服的大床，看着就让人想睡觉。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1244
    },
    ['name'] = "男厢房",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1247,
    ['links'] = {
      ['kill du dajin;enter'] = 1248,
      ['west'] = 1199
    },
    ['name'] = "龙门镖局",
    ['npcs'] = { "都大锦", "dudajin" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1248,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "east", "north", "out", "south" } },
    ['links'] = {
      ['east'] = 1253,
      ['north'] = 1251,
      ['out'] = 1247,
      ['south'] = 1249
    },
    ['name'] = "小院",
    ['npcs'] = { "蒙面人", "mengmianren" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1249,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1248,
      ['south'] = 1250
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1250,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1249
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1251,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1252,
      ['south'] = 1248
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1252,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1251
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1253,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1254,
      ['west'] = 1248
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1254,
    ['desc'] = "这里是镖局的后院，用来寄放客户的镖货。平时空着便是众镖头和趟子手休闲的去处，也是练功的场所。最近总镖头从少林寺俜请了几名高僧来指点镖局子上下好几百人的武功，这儿便显得热闹万分，时常通宵达旦。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1253
    },
    ['name'] = "小院",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1255,
    ['links'] = {
      ['west'] = 1198
    },
    ['name'] = "楼外楼",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1256,
    ['desc'] = "这是一家不小的打铁铺，店里摆了几座火炉，一位铁匠正在火炉旁满头大汗地打造东西。一位老者坐在边上。火炉边放着不少打好了的铁器。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1197
    },
    ['name'] = "铁匠铺",
    ['npcs'] = { "铁匠", "tiejiang", "欧冶子", "ouyezi" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1257,
    ['esc'] = 1196,
    ['links'] = {
      ['kill xiao er;up'] = 1258,
      ['west'] = 1196
    },
    ['name'] = "天外天客店",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1258,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 1257,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 1257
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1259,
    ['links'] = {
      ['west'] = 1192
    },
    ['name'] = "胡庆余堂",
    ['npcs'] = { "药店伙计", "yaodianhuoji" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1260,
    ['links'] = {
      ['north'] = 1261,
      ['south'] = 1173
    },
    ['name'] = "岳廊",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1261,
    ['links'] = {
      ['south'] = 1260
    },
    ['name'] = "岳坟",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1262,
    ['links'] = {
      ['east'] = 1172,
      ['west'] = 1125
    },
    ['name'] = "洪春桥",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1263,
    ['links'] = {
      ['eastdown'] = 1191,
      ['westdown'] = 1161
    },
    ['name'] = "玉皇山顶",
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1264,
    ['links'] = {
      ['east'] = 1265,
      ['southwest'] = 1277
    },
    ['name'] = "海堤",
    ['npcs'] = { "塘工", "tanggong" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1265,
    ['links'] = {
      ['northeast'] = 1266,
      ['west'] = 1264
    },
    ['name'] = "盐田",
    ['npcs'] = { "海沙派盐枭", "yanxiao" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1266,
    ['links'] = {
      ['north'] = 1267,
      ['southwest'] = 1265
    },
    ['name'] = "海神庙",
    ['npcs'] = { "天鹰教众", "tianyingjiaozhong" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1267,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 1268,
      ['south'] = 1266
    },
    ['name'] = "田地",
    ['npcs'] = { "斑鸠", "banjiu" },
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1268,
    ['esc'] = 1270,
    ['links'] = {
      ['east'] = 1275,
      ['north'] = 1270,
      ['southeast'] = 1269,
      ['southwest'] = 1267
    },
    ['name'] = "嘉兴南门",
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1269,
    ['desc'] = "这是一家路边的小茶亭，赶山路的人常在此处歇歇脚。亭子里有几张桌子和几支条凳。周围是一片树林。",
    ['exits'] = { { "northwest" }, { "northwest", "enter" } },
    ['links'] = {
      ['northwest'] = 1268
    },
    ['name'] = "茶亭",
    ['npcs'] = { "向问天", "xiangwentian" },
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1270,
    ['links'] = {
      ['east'] = 1271,
      ['south'] = 1268,
      ['west'] = 1276
    },
    ['name'] = "嘉兴城",
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1271,
    ['desc'] = "这里是嘉兴南湖。节近中秋，荷叶渐残，莲肉饱实。一阵轻柔婉转的歌声，飘在烟水蒙蒙的湖面上。湖边一个道姑在一排柳树下悄立已久。湖边有几个农人在打水。",
    ['esc'] = 1270,
    ['exits'] = { { "south", "southeast", "west" } },
    ['links'] = {
      ['south'] = 1275,
      ['southeast'] = 1272,
      ['west'] = 1270
    },
    ['name'] = "嘉兴南湖",
    ['npcs'] = { "洪凌波", "honglingbo", "李莫愁", "limochou" },
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1272,
    ['desc'] = "这里是烟波浩淼的南湖。湖上几只画舫在游荡，船上的游客和青楼女子在嘻笑。湖水很深，没有船是渡不过去的。但不知是谁在湖底钉了一些木桩。桩顶潜在水面之下一两寸的地方。即使是不懂轻功的人走上去也像是水上漂的样子。",
    ['exits'] = { { "east", "northwest", "south" }, { "gate", "east", "northwest", "south" } },
    ['links'] = {
      ['east'] = 1274,
      ['northwest'] = 1271,
      ['south'] = 1273
    },
    ['name'] = "嘉兴南湖",
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1273,
    ['links'] = {
      ['north'] = 1272
    },
    ['name'] = "烟雨楼",
    ['npcs'] = { "柯镇恶", "kezhene", "海老公", "hailaogong", "小桂子", "xiaoguizi", "店小二", "xiaoer" },
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1274,
    ['links'] = {
      ['west'] = 1272,
      ['yell chuan;enter'] = 3032
    },
    ['name'] = "舟山",
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1275,
    ['links'] = {
      ['north'] = 1271,
      ['west'] = 1268
    },
    ['name'] = "铁枪庙",
    ['npcs'] = { "乌鸦", "wuya" },
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1276,
    ['desc'] = "你走在一条山路上。时值春日，路旁的山坡上开满了金黄色的油菜花。东面是江南名城嘉兴。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 1270,
      ['northwest'] = 1092
    },
    ['name'] = "山路",
    ['zone'] = "嘉兴"
  },
{
    ['room_id'] = 1277,
    ['links'] = {
      ['east'] = 1278,
      ['northeast'] = 1264,
      ['west'] = 1158
    },
    ['name'] = "牛家村",
    ['npcs'] = { "郭啸天", "guoxiaotian", "杨铁心", "yangtiexin" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1278,
    ['links'] = {
      ['west'] = 1277
    },
    ['name'] = "酒店",
    ['npcs'] = { "曲三", "qusan" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 1279,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾。凉风习习。",
    ['exits'] = { { "north", "southup" } },
    ['links'] = {
      ['north'] = 1295,
      ['southup'] = 1280
    },
    ['name'] = "山路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1280,
    ['links'] = {
      ['northdown'] = 1279,
      ['southdown'] = 1294,
      ['westup'] = 1281
    },
    ['name'] = "清源洞",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1281,
    ['links'] = {
      ['eastdown'] = 1280,
      ['westdown'] = 1282
    },
    ['name'] = "南台岩",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1282,
    ['links'] = {
      ['eastup'] = 1281,
      ['southdown'] = 1283
    },
    ['name'] = "老君岩",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1283,
    ['links'] = {
      ['northup'] = 1282,
      ['southeast'] = 1284
    },
    ['name'] = "千手岩",
    ['npcs'] = { "赵狗儿", "zhaogouer" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1284,
    ['links'] = {
      ['northwest'] = 1283,
      ['southeast'] = 1285
    },
    ['name'] = "弥陀岩",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1285,
    ['links'] = {
      ['eastdown'] = 1286,
      ['northwest'] = 1284
    },
    ['name'] = "练胆石",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1286,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾。凉风习习。",
    ['exits'] = { { "northup", "southdown", "westup" } },
    ['links'] = {
      ['northup'] = 1294,
      ['southdown'] = 1287,
      ['westup'] = 1285
    },
    ['name'] = "山路",
    ['npcs'] = { "野狗", "dog" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1287,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾。凉风习习。",
    ['exits'] = { { "northup", "southup" } },
    ['links'] = {
      ['northup'] = 1286,
      ['southup'] = 1288
    },
    ['name'] = "山路",
    ['npcs'] = { "麻雀", "maque", "斑鸠", "banjiu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1288,
    ['links'] = {
      ['northdown'] = 1287,
      ['southup'] = 1289
    },
    ['name'] = "瑞象岩",
    ['npcs'] = { "小猴子", "monkey" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1289,
    ['links'] = {
      ['northdown'] = 1288,
      ['southdown'] = 1290
    },
    ['name'] = "望州亭",
    ['npcs'] = { "贾人达", "jiarenda" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1290,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾。凉风习习。",
    ['exits'] = { { "northup", "southup" } },
    ['links'] = {
      ['northup'] = 1289,
      ['southup'] = 1291
    },
    ['name'] = "山路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1291,
    ['links'] = {
      ['northdown'] = 1290,
      ['southdown'] = 1292
    },
    ['name'] = "赐恩岩",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1292,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾。凉风习习。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1291,
      ['southdown'] = 1293
    },
    ['name'] = "山路",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1293,
    ['desc'] = "这是清源山区的碎石小径，曲折蜿蜒，两旁林木茂盛，遮天蔽日。满径落叶，柔软稀松。虫鸟啾啾，凉风习习。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 1292,
      ['south'] = 1296
    },
    ['name'] = "山路",
    ['npcs'] = { "斑鸠", "banjiu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1294,
    ['links'] = {
      ['northup'] = 1280,
      ['southdown'] = 1286
    },
    ['name'] = "虎乳泉",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1295,
    ['links'] = {
      ['north'] = 1144,
      ['northwest'] = 2483,
      ['south'] = 1279
    },
    ['name'] = "武夷山路",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1296,
    ['links'] = {
      ['north'] = 1293,
      ['south'] = 22
    },
    ['name'] = "威远楼",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 1297,
    ['links'] = {
      ['north'] = 1298,
      ['southeast'] = 1125
    },
    ['name'] = "南浔镇",
    ['npcs'] = { "庄允城", "zhuangyuncheng" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1298,
    ['links'] = {
      ['north'] = 1124,
      ['south'] = 1297,
      ['southeast'] = 1299
    },
    ['name'] = "宜兴",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1299,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，很有次序的排成一个个井字，田里有一些正在耕作的农人，过路人贪近路也可以从田间井字分割的小径穿过。",
    ['exits'] = { { "west", "northwest" }, { "east", "northwest" }, { "south", "northwest" }, { "north", "northwest" }, { "northwest" } },
    ['links'] = {
      ['go1301'] = 1301,
      ['northwest'] = 1298
    },
    ['name'] = "田地",
    ['tags'] = {},
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1300,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1095,
      ['southwest'] = 1302
    },
    ['name'] = "树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1301,
    ['desc'] = "这是一块田地。四周的田地整齐的排成一个个井字，在这里放眼望去，满眼尽是绿地，中间几条笔直的小土垅交错在一起，使人难辨东西。即已过来就顺着眼前的小土垅向前走吧。",
    ['exits'] = { { "south", "north" }, { "south", "west" }, { "south", "east" }, { "north", "east" }, { "north", "west" }, { "west", "east" }, { "north" }, { "south" }, { "east" }, { "west" } },
    ['links'] = {
      ['go1299'] = 1299,
      ['go1302'] = 1302
    },
    ['name'] = "田地",
    ['tags'] = {},
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1302,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，很有次序的排成一个个井字，田里有一些正在耕作的农人，过路人贪近路也可以从田间井字分割的小径穿过。",
    ['exits'] = { { "west", "northeast" }, { "north", "northeast" }, { "south", "northeast" }, { "east", "northeast" }, { "northeast" } },
    ['links'] = {
      ['go1301'] = 1301,
      ['northeast'] = 1300
    },
    ['name'] = "田地",
    ['npcs'] = { "斑鸠", "banjiu" },
    ['tags'] = {},
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1303,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，河床宽阔。黄色的河水在静静地向东流去，使人忘记它发洪水时的狂威。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1305,
      ['southwest'] = 1304
    },
    ['name'] = "黄河岸边",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1304,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，河床宽阔。黄色的河水在静静地向东流去，使人忘记它发洪水时的狂威。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1303,
      ['southwest'] = 1321
    },
    ['name'] = "黄河岸边",
    ['npcs'] = { "祖千秋", "zuqianqiu" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1305,
    ['links'] = {
      ['southwest'] = 1303
    },
    ['name'] = "黄河入海口",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1306,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1313,
      ['west'] = 1307
    },
    ['name'] = "田地",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1307,
    ['desc'] = "这里林木渐渐稀疏，不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1306,
      ['south'] = 1322,
      ['west'] = 1308
    },
    ['name'] = "田地",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1308,
    ['desc'] = "这里林木渐渐稀疏，不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1307,
      ['southwest'] = 1309
    },
    ['name'] = "田地",
    ['npcs'] = { "斑鸠", "banjiu" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1309,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "northeast", "southeast", "west" } },
    ['links'] = {
      ['northeast'] = 1308,
      ['pa shang'] = 3085,
      ['southeast'] = 1311,
      ['west'] = 1310
    },
    ['name'] = "树林",
    ['npcs'] = { "母狼", "mulang" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1310,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。西面一条大河(river)大浪涛天。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1309
    },
    ['name'] = "树林",
    ['npcs'] = { "盖一鸣", "gaiyiming", "花剑影", "huajianying", "常长风", "changchangfeng", "逍遥子", "xiaoyaozi" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1311,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "east", "northwest", "south" } },
    ['links'] = {
      ['east'] = 1322,
      ['northwest'] = 1309,
      ['south'] = 1312
    },
    ['name'] = "树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1312,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1323,
      ['north'] = 1311
    },
    ['name'] = "树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1313,
    ['desc'] = "这里是一片农田。不远处有一些村庄，炊烟袅袅升起。村庄周围是一块块的田地，田里有一些正在耕作的农人。村里不时传出一声声的犬吠。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 1314,
      ['southwest'] = 1306
    },
    ['name'] = "田地",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1314,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，已经泥沙浑浊了。黄色的河水在河床里翻滚着，咆哮着，卷起一个个巨大的漩涡。西边有个寨子。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1318,
      ['north'] = 1423,
      ['south'] = 1313,
      ['west'] = 1315
    },
    ['name'] = "黄河岸边",
    ['npcs'] = { "侯通海", "houtonghai" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1315,
    ['links'] = {
      ['east'] = 1314,
      ['west'] = 1316
    },
    ['name'] = "黄河帮寨门",
    ['npcs'] = { "沈青刚", "shenqinggang", "马青雄", "maqingxiong" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1316,
    ['desc'] = "广场占地甚大，布置严谨。往西过去可达黄河帮的「侠义厅」。周围则是些房舍，供帮众居住。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1315,
      ['west'] = 1317
    },
    ['name'] = "广场",
    ['npcs'] = { "吴青烈", "wuqinglie", "钱青健", "qianqingjian" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1317,
    ['desc'] = "这是黄河帮议事的大厅，厅上挂着「侠义厅」三字匾额。厅里靠北朝南放着一张虎皮交椅，两边摆设着几副红木桌椅，非常有气派。墙上附庸风雅地挂了几幅丹青书法。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1316
    },
    ['name'] = "侠义厅",
    ['npcs'] = { "沙通天", "shatongtian", "梁子翁", "liangziweng", "彭连虎", "penglianhu" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1318,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，已经泥沙浑浊了。黄色的河水在河床里翻滚着，咆哮着，卷起一个个巨大的漩涡。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1319,
      ['west'] = 1314
    },
    ['name'] = "黄河岸边",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1319,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，已经泥沙浑浊了。黄色的河水在河床里翻滚着，咆哮着，卷起一个个巨大的漩涡。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1320,
      ['west'] = 1318
    },
    ['name'] = "黄河岸边",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1320,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，已经泥沙浑浊了。黄色的河水在河床里翻滚着，咆哮着，卷起一个个巨大的漩涡。黄河在这里由於受到东面泰山的阻挡，转而向北。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1321,
      ['west'] = 1319
    },
    ['name'] = "黄河岸边",
    ['npcs'] = { "游迅", "youxun" },
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1321,
    ['desc'] = "这里是黄河岸边。黄河流淌到这里，河床宽阔。黄色的河水在静静地向东流去，使人忘记它发洪水时的狂威。",
    ['exits'] = { { "east", "northeast", "southwest" } },
    ['links'] = {
      ['east'] = 1060,
      ['northeast'] = 1304,
      ['southwest'] = 1320
    },
    ['name'] = "黄河岸边",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1322,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1307,
      ['south'] = 1323,
      ['west'] = 1311
    },
    ['name'] = "树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1323,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1322,
      ['south'] = 1032,
      ['west'] = 1312
    },
    ['name'] = "树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1324,
    ['desc'] = "这里是风沙弥漫的丝绸之路，一片荒凉景象。可是那有几人合抱之粗的古老胡杨，仍然笑迎风沙，挺立在荒原上，为行人指引方向。东边一座红色的高山，山下有路向东可至嘉峪关，西面则通往西域。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1361,
      ['west'] = 1325
    },
    ['name'] = "丝绸之路",
    ['npcs'] = { "毒蜘蛛", "duzhizhu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1325,
    ['desc'] = "这是一条中原和西域之间的商道。一个个沙包展现在你的眼前，每一个沙包上都长有一丛枝叶茂繁的红柳，看上去宛若一个个苍翠的小岛，星罗棋布於荒原之上。南面连绵的祁连山脉在阳光的照射下好像是一条玉带。东边是中原，西面则通往西域。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 1324,
      ['northwest'] = 1326
    },
    ['name'] = "丝绸之路",
    ['npcs'] = { "毒蜘蛛", "duzhizhu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1326,
    ['desc'] = "这条中原和西域的通道，在沙包遍地、红柳丛生的大沙漠上，弯弯曲曲地向前延伸。朝远处眺望，但见无边无际的茫茫沙海上，被旋风卷起的沙柱，时而蓦地腾空而起，如狂奔野马，顶天立地，呼啸而来。一会儿又似袅袅炊烟渐渐远行，徐徐散去。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 1325,
      ['west'] = 1327
    },
    ['name'] = "丝绸之路",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1327,
    ['desc'] = "西面便是「平沙万里绝人烟」的大沙漠。一条条沙梁，蜿蜒起伏，犹如黄龙偃卧；一座座高大的沙丘，比肩而立，环卫着瀚海迷宫。西北则是一片连绵的山脉，丝绸之路从那里向前延续，通向焉耆、龟兹。唐时的玄奘和边塞诗人岑参，都从这里越山西去。东面就是通向中原的路。路边有一块石碑(shibei)。",
    ['esc'] = 1326,
    ['exits'] = { { "east", "northwest", "west" } },
    ['links'] = {
      ['east'] = 1326,
      ['northwest'] = 1328,
      ['west'] = 1827
    },
    ['name'] = "丝绸之路",
    ['npcs'] = { "婢女", "binu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1328,
    ['esc'] = 1327,
    ['links'] = {
      ['north'] = 1330,
      ['southeast'] = 1327,
      ['southwest'] = 1979,
      ['west'] = 1329
    },
    ['name'] = "天山脚下",
    ['npcs'] = { "哈萨克", "hazakh" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1329,
    ['desc'] = "这里是沙漠中的一处绿洲，从此西上就可以到达星宿海。此处看起来气象平和，实际上星宿弟子常常在此坐地分赃，来此不得不防。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 1328,
      ['westup'] = 1458
    },
    ['name'] = "绿洲",
    ['npcs'] = { "星宿派钹手", "boshou" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1330,
    ['links'] = {
      ['north'] = 1331,
      ['south'] = 1328
    },
    ['name'] = "伊犁城门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1331,
    ['links'] = {
      ['north'] = 1333,
      ['south'] = 1330,
      ['west'] = 1332
    },
    ['name'] = "伊犁",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1332,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1331
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "大青马", "daqingma", "三河马", "sanhema", "马夫", "mafu", "骆驼", "camel", "小毛驴", "donkey" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1333,
    ['desc'] = "伊犁河谷，气候温和，雨水充沛，物产丰饶。大街小巷上，商　林立，百货云屯，市肆繁华。人来人往，十分热闹。西边是巴扎集市，北边人声鼎沸，好像在举行什麽比赛。东面有家院落，院门口有棵大树。",
    ['exits'] = { { "east", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 1336,
      ['northwest'] = 1335,
      ['south'] = 1331,
      ['west'] = 1334
    },
    ['name'] = "城中心",
    ['npcs'] = { "江湖术士", "shushi", "维吾尔族妇女", "shushi" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1334,
    ['links'] = {
      ['east'] = 1333
    },
    ['name'] = "巴扎",
    ['npcs'] = { "买卖提", "maimaiti" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1335,
    ['links'] = {
      ['southeast'] = 1333
    },
    ['name'] = "赛马场",
    ['npcs'] = { "李文秀", "liwenxiu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1336,
    ['links'] = {
      ['kill hu laoye;east'] = 1337,
      ['west'] = 1333
    },
    ['name'] = "巴依家院",
    ['npcs'] = { "胡老爷", "hulaoye", "小孩", "kid" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1337,
    ['links'] = {
      ['west'] = 1336
    },
    ['name'] = "巴依家客厅",
    ['npcs'] = { "阿凡提", "afanti" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1338,
    ['desc'] = "这里是祁连山脉的开始，地势复杂。山中多为人迹罕至之处，矿藏颇丰，且山中有众多野生动物，是巡猎、访宝的好去处。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1339,
      ['south'] = 1401
    },
    ['name'] = "不狼坡",
    ['npcs'] = { "母狼", "mulang" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1339,
    ['desc'] = "山势越来越凶险，遍是齐腰杂草，连山狼也不便行动，唯见山野兔和几只苍鹰翱翔於空。往西北四十余里，可遥见一岭，蜿蜒连绵数百里，满眼翠绿，名大通岭。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 1340,
      ['south'] = 1338
    },
    ['name'] = "不狼坡",
    ['npcs'] = { "野兔", "yetu" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1340,
    ['links'] = {
      ['northeast'] = 1359,
      ['southeast'] = 1339,
      ['westup'] = 1341
    },
    ['name'] = "大通岭",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1341,
    ['links'] = {
      ['eastdown'] = 1340,
      ['northup'] = 1358,
      ['northwest'] = 1342
    },
    ['name'] = "鸟居台",
    ['npcs'] = { "麻雀", "maque", "乌鸦", "wuya", "麻雀", "maque" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1342,
    ['links'] = {
      ['east'] = 1358,
      ['southeast'] = 1341,
      ['west'] = 1343
    },
    ['name'] = "祁连山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1343,
    ['items'] = { "铁石", "ironstone" },
    ['links'] = {
      ['east'] = 1342,
      ['northwest'] = 1357,
      ['west'] = 1344
    },
    ['name'] = "铁石山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1344,
    ['links'] = {
      ['east'] = 1343,
      ['northeast'] = 1357,
      ['westup'] = 1345
    },
    ['name'] = "紫柏坡",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1345,
    ['links'] = {
      ['eastdown'] = 1344,
      ['move stone;enter'] = 1966,
      ['westdown'] = 1346
    },
    ['name'] = "齐天峰",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1346,
    ['links'] = {
      ['eastup'] = 1345,
      ['northdown'] = 1354,
      ['west'] = 1347
    },
    ['name'] = "螳螂岭",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1347,
    ['links'] = {
      ['east'] = 1346,
      ['northeast'] = 1354,
      ['southwest'] = 1348,
      ['west'] = 1361
    },
    ['name'] = "嘉峪关",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1348,
    ['desc'] = "你走在一条荒僻的碎石沙路上，东北面有一座雄伟的关隘，西南通向酒泉。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1347,
      ['southwest'] = 1349
    },
    ['name'] = "碎石沙路",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1349,
    ['desc'] = "你走在一条荒僻的碎石沙路上，东北面有一座雄伟的关隘，西南通向酒泉。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1348,
      ['southwest'] = 1350
    },
    ['name'] = "碎石沙路",
    ['npcs'] = { "毒蜘蛛", "duzhizhu" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1350,
    ['links'] = {
      ['northeast'] = 1349,
      ['southwest'] = 1351
    },
    ['name'] = "酒泉",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1351,
    ['links'] = {
      ['northeast'] = 1350,
      ['southwest'] = 1353,
      ['west'] = 1352
    },
    ['name'] = "楼兰废墟",
    ['npcs'] = { "沙虫", "shachong" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1352,
    ['links'] = {
      ['east'] = 1351
    },
    ['name'] = "月儿泉",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1353,
    ['links'] = {
      ['northeast'] = 1351
    },
    ['name'] = "疏勒河东岸",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1354,
    ['links'] = {
      ['north'] = 1355,
      ['southup'] = 1346,
      ['southwest'] = 1347
    },
    ['name'] = "玉门",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1355,
    ['links'] = {
      ['south'] = 1354,
      ['west'] = 1356
    },
    ['name'] = "哈拉湖",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1356,
    ['links'] = {
      ['east'] = 1355,
      ['south'] = 1361
    },
    ['name'] = "玉门关",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1357,
    ['links'] = {
      ['southeast'] = 1343,
      ['southwest'] = 1344
    },
    ['name'] = "哀牢山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1358,
    ['links'] = {
      ['northdown'] = 2834,
      ['southdown'] = 1341,
      ['west'] = 1342
    },
    ['name'] = "马鬃山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1359,
    ['links'] = {
      ['east'] = 2980,
      ['north'] = 1360,
      ['southwest'] = 1340
    },
    ['name'] = "朱提山",
    ['npcs'] = { "蝮蛇", "snake" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1360,
    ['links'] = {
      ['north'] = 2991,
      ['south'] = 1359
    },
    ['name'] = "永昌",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1361,
    ['links'] = {
      ['east'] = 1347,
      ['north'] = 1356,
      ['west'] = 1324
    },
    ['name'] = "丹山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1362,
    ['links'] = {
      ['north'] = 1363,
      ['south'] = 3026
    },
    ['name'] = "靖远",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1363,
    ['links'] = {
      ['north'] = 1364,
      ['south'] = 1362
    },
    ['name'] = "红山峡",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1364,
    ['desc'] = "这里是石门，是西夏的采石场，当地没有别的物产，只有遍地的白玉石，西夏王宫里的玉石地板就是用这里出产的白玉石铺成的。时常有大批的苦力被官府征到这儿来，没日没夜的开采白玉石矿，许多人倒下后就没有再站起来。北面有一座寺庙。",
    ['exits'] = { { "north", "northwest", "south" } },
    ['links'] = {
      ['north'] = 1400,
      ['northwest'] = 1365,
      ['south'] = 1363
    },
    ['name'] = "石门",
    ['npcs'] = { "西夏兵", "xixiabing", "采石人", "caishiren" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1365,
    ['links'] = {
      ['southeast'] = 1364,
      ['southwest'] = 1366,
      ['yell boat;enter'] = 2018
    },
    ['name'] = "古长城",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1366,
    ['links'] = {
      ['northeast'] = 1365,
      ['southwest'] = 1367
    },
    ['name'] = "营盘水",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1367,
    ['links'] = {
      ['northeast'] = 1366,
      ['southwest'] = 1368
    },
    ['name'] = "冰草湾",
    ['npcs'] = { "毒蜘蛛", "duzhizhu", "毒蛇", "snake" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1368,
    ['links'] = {
      ['northeast'] = 1367,
      ['southwest'] = 1369
    },
    ['name'] = "石峡子",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1369,
    ['links'] = {
      ['northeast'] = 1368,
      ['south'] = 1370
    },
    ['name'] = "土门子",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1370,
    ['links'] = {
      ['north'] = 1369,
      ['southeast'] = 1371
    },
    ['name'] = "武威",
    ['npcs'] = { "西夏兵", "xixiabing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1371,
    ['links'] = {
      ['northwest'] = 1370,
      ['south'] = 1372
    },
    ['name'] = "乌鞘岭",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1372,
    ['links'] = {
      ['north'] = 1371,
      ['southwest'] = 1373
    },
    ['name'] = "打柴沟",
    ['npcs'] = { "樵夫", "qiaofu" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1373,
    ['links'] = {
      ['east'] = 1399,
      ['north'] = 1398,
      ['northeast'] = 1372,
      ['south'] = 1388,
      ['west'] = 1374
    },
    ['name'] = "古浪",
    ['npcs'] = { "刀客", "daoke" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1374,
    ['links'] = {
      ['east'] = 1373,
      ['southwest'] = 1375
    },
    ['name'] = "萧家桥",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1375,
    ['links'] = {
      ['northeast'] = 1374,
      ['south'] = 1376
    },
    ['name'] = "兰州北门",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1376,
    ['links'] = {
      ['east'] = 1387,
      ['north'] = 1375,
      ['northeast'] = 1386,
      ['south'] = 1385,
      ['west'] = 1377
    },
    ['name'] = "兰州",
    ['npcs'] = { "小喇嘛", "xiaolama", "道童", "daotong", "书生", "shusheng" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1377,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。南面有一家小杂货铺。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1376,
      ['north'] = 1384,
      ['south'] = 1383,
      ['west'] = 1378
    },
    ['name'] = "西大街",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1378,
    ['links'] = {
      ['east'] = 1377,
      ['west'] = 1379
    },
    ['name'] = "兰州西门",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1379,
    ['desc'] = "你走在一条青石官道上，人来人往非常繁忙，不时地有人骑着马匆匆而过。大道两旁有一些小货摊，似乎是一处集市。西面通向新城。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1378,
      ['west'] = 1380
    },
    ['name'] = "青石官道",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1380,
    ['desc'] = "你走在一条青石官道上，人来人往非常繁忙，不时地有人骑着马匆匆而过。大道两旁有一些小货摊，似乎是一处集市。西面通向新城。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1379,
      ['west'] = 1381
    },
    ['name'] = "青石官道",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1381,
    ['links'] = {
      ['east'] = 1380,
      ['north'] = 1382
    },
    ['name'] = "新城",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1382,
    ['desc'] = "你走在一条青石官道上，来往行人逐渐稀少，北行二十余里，便是博南山区了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1401,
      ['south'] = 1381
    },
    ['name'] = "青石官道",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1383,
    ['desc'] = "这是一家小小的杂货铺，大箱小箱堆满了一地，都是一些日常用品。摊上立着一块招牌(zhaopai)。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1377
    },
    ['name'] = "杂货铺",
    ['npcs'] = { "小贩", "xiaofan" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1384,
    ['links'] = {
      ['south'] = 1377
    },
    ['name'] = "羊肉馆",
    ['npcs'] = { "男孩", "boy" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1385,
    ['links'] = {
      ['north'] = 1376,
      ['south'] = 1459,
      ['southeast'] = 2539
    },
    ['name'] = "兰州南门",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1386,
    ['links'] = {
      ['southwest'] = 1376
    },
    ['name'] = "神鹰镖局",
    ['npcs'] = { "镇西北", "zhenxibei" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1387,
    ['links'] = {
      ['west'] = 1376
    },
    ['name'] = "铁面当铺",
    ['npcs'] = { "老朝奉", "laochaofeng" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1388,
    ['links'] = {
      ['east'] = 1393,
      ['north'] = 1373,
      ['southup'] = 1392,
      ['west'] = 1389
    },
    ['name'] = "永登",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1389,
    ['desc'] = "这是一家当地居民开的鸡毛小店，楼下卖些卤菜和劣酒，楼上则是客房。这是在进祈连山区前的唯一休息之处，贩夫走卒，采药客等皆在此休憩，不时还可看见一两个寻仙访道之辈。墙上有一块牌子(paizi)，西面是一间马厩。",
    ['esc'] = 1388,
    ['exits'] = { { "east", "up", "west" } },
    ['links'] = {
      ['east'] = 1388,
      ['kill xiao er;up'] = 1391,
      ['west'] = 1390
    },
    ['name'] = "客店",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1390,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1389
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "马夫", "mafu", "骆驼", "camel", "小毛驴", "donkey", "红马", "hongma", "蒙古马", "mengguma" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1391,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 1389,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 1389
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1392,
    ['links'] = {
      ['eastdown'] = 1402,
      ['northdown'] = 1388,
      ['westdown'] = 2557
    },
    ['name'] = "六盘山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1393,
    ['desc'] = "葛水过了古浪，和源于酒泉西北的洪水河于新城合流。到了这里，河水的去势逐渐加强，挟带着千万吨的高原泥沙，势不可挡地向西南奔去。由于此处水流湍急，这里的鱼大多肉厚脂丰。名扬天下的黄河大鲤鱼即产于此。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1394,
      ['west'] = 1388
    },
    ['name'] = "黄河",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1394,
    ['desc'] = "黄河出了青海，经甘肃之后，向东受到黄土高原的阻挡，转而向东北流去。在流经黄土高原的过程中泥沙含量猛增，水色澄黄，就被称为黄河。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1395,
      ['west'] = 1393
    },
    ['name'] = "黄河",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1395,
    ['links'] = {
      ['northeast'] = 1396,
      ['southwest'] = 1394
    },
    ['name'] = "黄土高原",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1396,
    ['links'] = {
      ['east'] = 1397,
      ['southwest'] = 1395,
      ['west'] = 1403
    },
    ['name'] = "河套",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1397,
    ['desc'] = "黄河沿蒙古高原南边向东流淌，遇太行山脉的阻拦，便转头南下，形成晋陕的分界。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1423,
      ['west'] = 1396
    },
    ['name'] = "黄河",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1398,
    ['desc'] = "一间简陋的私塾，四壁皆空，屋子中摆满了学生从自己家里抬来的方桌、长凳。一张书案放在屋子的一头，案上摆着几本翻开了的〖三字经〗、〖百家姓〗和一把戒尺。至圣先师孔老夫子的石刻拓片侧身像贴在书案的後面。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1373
    },
    ['name'] = "学馆",
    ['npcs'] = { "老秀才", "laoxiucai" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1399,
    ['links'] = {
      ['west'] = 1373
    },
    ['name'] = "皮货药材店",
    ['npcs'] = { "伙计", "huoji" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1400,
    ['links'] = {
      ['south'] = 1364
    },
    ['name'] = "五佛寺",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1401,
    ['links'] = {
      ['north'] = 1338,
      ['south'] = 1382
    },
    ['name'] = "博南山",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1402,
    ['links'] = {
      ['east'] = 827,
      ['westup'] = 1392
    },
    ['name'] = "西村口",
    ['zone'] = "华山村"
  },
{
    ['room_id'] = 1403,
    ['links'] = {
      ['east'] = 1396,
      ['north'] = 2600
    },
    ['name'] = "青城",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1404,
    ['desc'] = "你眼前是一座悬崖，这悬崖高达数十丈，高耸接云，有些地方直如墙壁一般陡峭，悬崖四面都是险岩怪石，无可攀援 (climb)。几只巨大的黑雕盘旋在空中。此段小路两边都是杂草，看来走的人不多，四周的景色都越来越萧条，看来已经快到沙漠了。往东南有一条小路，往西通往沙漠。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['climb up'] = 2935,
      ['southeast'] = 1405,
      ['west'] = 3023
    },
    ['name'] = "悬崖",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1405,
    ['desc'] = "此段小路两边都是杂草，看来走的人不多，四周的景色都越来越萧条，看来已经快到沙漠了，西北方向可以看到一座陡峭的山峰。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 1404,
      ['southeast'] = 1406
    },
    ['name'] = "小路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1406,
    ['desc'] = "此段小路两边都是杂草，看来走的人不多，四周的景色都越来越萧条，看来已经快到沙漠了。往南通往终南山，往西北通往大西北。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 1405,
      ['south'] = 1407
    },
    ['name'] = "小路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1407,
    ['desc'] = "此段山路两边都是杂草，看来走的人不多，往南通往终南山，往北通往大西北。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1406,
      ['south'] = 1408
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1408,
    ['desc'] = "此段山路两边都是杂草，看来走的人不多，往南通往终南山，往北通往大西北。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1407,
      ['south'] = 1409
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1409,
    ['desc'] = "此段山路两边都是杂草，看来走的人不多，南上通往终南山山峰，往北通往大西北。",
    ['exits'] = { { "north", "southup" } },
    ['links'] = {
      ['north'] = 1408,
      ['southup'] = 1410
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1410,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。往北向下通往山脚，东上通往峰顶。",
    ['exits'] = { { "eastup", "northdown" } },
    ['links'] = {
      ['eastup'] = 1411,
      ['northdown'] = 1409
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1411,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。往西向下通往山脚，东上通往峰顶。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 1412,
      ['westdown'] = 1410
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1412,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。往西向下通往山脚，东上通往峰顶。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 1413,
      ['westdown'] = 1411
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1413,
    ['links'] = {
      ['enter'] = 1421,
      ['southdown'] = 1414,
      ['westdown'] = 1412
    },
    ['name'] = "冰洞口",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1414,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。往南向下通往湖滨，北上通往峰顶。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1413,
      ['southdown'] = 1415
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1415,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。往南向下通往湖滨，北上通往峰顶。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1414,
      ['southdown'] = 1416
    },
    ['name'] = "山路",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1416,
    ['links'] = {
      ['eastdown'] = 1418,
      ['enter'] = 1417,
      ['northup'] = 1415
    },
    ['name'] = "风洞口",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1417,
    ['links'] = {
      ['out'] = 1416
    },
    ['name'] = "风洞",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1418,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。有时峭壁边必须面贴山璧，侧身而过。尤其当山凤吹来时，更需特别小心，不然一失足，就要掉进万丈深渊了。往东通往湖滨，，西上通往山峰。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 1419,
      ['westup'] = 1416
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1419,
    ['desc'] = "此段山路是沿着峭壁而开凿出来的，特别崎岖难行。有时峭壁边必须面贴山璧，侧身而过。尤其当山凤吹来时，更需特别小心，不然一失足，就要掉进万丈深渊了。往东通往湖滨，，西上通往山峰。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 1420,
      ['westup'] = 1418
    },
    ['name'] = "山道",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1420,
    ['links'] = {
      ['westup'] = 1419
    },
    ['name'] = "太乙池湖滨",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1421,
    ['links'] = {
      ['out'] = 1413
    },
    ['name'] = "冰洞",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1422,
    ['desc'] = "崖顶是个巨大的平台，积满了皑皑白雪。正中立着一块石碑，上面似乎刻着一首词(ci)。站在崖顶往四周望去，但见平烟茫茫，一望无尽的沙漠消失在天边，说不尽的潇潇之意，几只巨大的黑雕在空中来回盘旋。",
    ['exits'] = { {} },
    ['links'] = {
      ['climb down'] = 3244
    },
    ['name'] = "崖顶",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 1423,
    ['links'] = {
      ['north'] = 1397,
      ['south'] = 1314
    },
    ['name'] = "渭汾流域",
    ['zone'] = "黄河边"
  },
{
    ['room_id'] = 1424,
    ['desc'] = "你走在一条在山壁上人工开凿出来崎岖的小路上，这里，寒风凛冽，西面是望不见底的深涧。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1425,
      ['southdown'] = 1431
    },
    ['name'] = "小路",
    ['npcs'] = { "秃鹰", "eagle" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1425,
    ['desc'] = "山势在这里渐渐变得平缓，你已经可以听见西边山涧底的水声。东面有一个山洞。",
    ['exits'] = { { "enter", "north", "south" } },
    ['links'] = {
      ['enter'] = 1430,
      ['north'] = 1426,
      ['south'] = 1424
    },
    ['name'] = "小路",
    ['npcs'] = { "出尘子", "chuchenzi" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1426,
    ['links'] = {
      ['south'] = 1425,
      ['westdown'] = 1427
    },
    ['name'] = "山间平地",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1427,
    ['links'] = {
      ['eastup'] = 1426,
      ['northdown'] = 1428
    },
    ['name'] = "山间荒地",
    ['npcs'] = { "蜈蚣", "wugong" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1428,
    ['links'] = {
      ['northwest'] = 1429,
      ['southup'] = 1427
    },
    ['name'] = "山谷深处",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1429,
    ['desc'] = "黑黝黝的山洞里，有一股腥臭味。等眼睛适应了这里的弱光后，才发现地上有许多白惨惨的骨骇(skeleton)，令人胆寒。这时你听到山洞深处传来嘶嘶沙沙的声音，好象有什么东西在向你悄悄移来。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 1428
    },
    ['name'] = "山洞",
    ['npcs'] = { "巨蟒", "jumang" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1430,
    ['links'] = {
      ['out'] = 1425
    },
    ['name'] = "星宿派储藏室",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1431,
    ['desc'] = "这里是天山东麓，山风从山上吹来，你冷得瑟瑟发抖。路边是一片草原。西面一条深涧(valley)挡住了上山的路。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 1432,
      ['jump valley'] = 2196,
      ['northup'] = 1424
    },
    ['name'] = "天山山路",
    ['npcs'] = { "阿紫", "azi" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1432,
    ['desc'] = "这是托克逊与库米什之间的一个峡谷。干沟就是干枯的河床，除难得在大雨之後出现山洪，霎时涌来，霎时消失而外，平时涓滴皆无。现时沟底尽是板结的土块，正适合行人通过。",
    ['exits'] = { { "westup", "northup", "east" }, { "westup", "northup", "north" }, { "westup", "northup", "west" }, { "westup", "northup", "south" } },
    ['links'] = {
      ['go1433'] = 1433,
      ['northup'] = 1444,
      ['westup'] = 1431
    },
    ['name'] = "干沟",
    ['tags'] = {},
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1433,
    ['desc'] = "这是托克逊与库米什之间的一个峡谷。干沟就是干枯的河床，除难得在大雨之後出现山洪，霎时涌来，霎时消失而外，平时涓滴皆无。沟里俱是板结的土块，虽可以行走但却不大容易辨清方位，即已过来就顺着眼前的依稀可辨的土路向前走吧。",
    ['exits'] = { { "south", "east" }, { "south", "west" }, { "south", "north" }, { "east", "west" }, { "east", "north" }, { "west", "north" }, { "east" }, { "north" }, { "south" }, { "west" } },
    ['links'] = {
      ['go1432'] = 1432,
      ['go1434'] = 1434
    },
    ['name'] = "干沟",
    ['tags'] = {},
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1434,
    ['desc'] = "这是托克逊与库米什之间的一个峡谷，又叫做干沟。干沟之名并非虚传，除难得在大雨之後出现山洪，霎时涌来，霎时消失而外，平时涓滴皆无。沟里气温更是酷热难熬，但是却连一棵可乘凉的小树也没有。除非轻骑劲旅，趁早晚天凉，尽快通过，一般行旅通常是走别的通道。",
    ['exits'] = { { "east", "eastdown" }, { "north", "eastdown" }, { "south", "eastdown" }, { "west", "eastdown" }, { "eastdown" } },
    ['links'] = {
      ['eastdown'] = 1458,
      ['go1433'] = 1433
    },
    ['name'] = "银山道",
    ['tags'] = {},
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1435,
    ['desc'] = "这里是星宿海边。说是海，其实是片湖泊和沼泽，地形十分险恶。芦苇、红柳和一些低矮的灌木散布其间，此外便是泥沼、干沙和白花花的盐硷，海滩中的石头和败草枝叶上，都挂著厚厚的白霜。东边岸上，却有一栋木造大屋，屋顶上的白烟霭霭而上。",
    ['esc'] = 1436,
    ['exits'] = { { "east", "north", "southup" } },
    ['links'] = {
      ['east'] = 1443,
      ['north'] = 1436,
      ['southup'] = 1444
    },
    ['name'] = "星宿海",
    ['npcs'] = { "天狼子", "tianlangzi", "星宿派钹手", "boshou", "星宿派号手", "haoshou", "星宿派鼓手", "gushou" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1436,
    ['desc'] = "这里是星宿海边。说是海，其实是片湖泊和沼泽，地形十分险恶。这里左右两厢通向星宿海的深处，北边是星宿派总舵——日月洞   。洞口的墙由於风沙的剥蚀凸凹不平，墙根前堆积了很厚的流沙，一些芦苇和红柳条支支楞楞地露出头来。边上立着一个牌子(paizi)。",
    ['exits'] = { { "north", "northeast", "northwest", "south" } },
    ['links'] = {
      ['north'] = 1442,
      ['northeast'] = 1441,
      ['northwest'] = 1437,
      ['south'] = 1435
    },
    ['name'] = "星宿海",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1437,
    ['desc'] = "这里是星宿海边。说是海，其实是片湖泊和沼泽，地形十分险恶。这里通向星宿海的深处。西面有一条新铺的石头路。",
    ['exits'] = { { "northeast", "southeast", "west" } },
    ['links'] = {
      ['northeast'] = 1440,
      ['southeast'] = 1436,
      ['west'] = 1438
    },
    ['name'] = "星宿海",
    ['npcs'] = { "星宿派号手", "haoshou" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1438,
    ['desc'] = "这是星宿海边有人用石头铺成的一条小道，周围弥漫着沼泽的瘴气和一种说不出来的香味。路边有个石洞。",
    ['esc'] = 1437,
    ['exits'] = { { "east", "enter" } },
    ['links'] = {
      ['east'] = 1437,
      ['kill caihua zi;enter'] = 1439
    },
    ['name'] = "石道",
    ['npcs'] = { "采花子", "caihuazi" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1439,
    ['links'] = {
      ['out'] = 1438
    },
    ['name'] = "逍遥洞",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1440,
    ['desc'] = "这里是星宿海的尽头。因为附近有野羊出没，所以星宿派弟子常常在此烤羊肉串吃。当打不到野羊时，他们就抢山下牧人的羊。",
    ['exits'] = { { "north", "southeast", "southwest" } },
    ['links'] = {
      ['north'] = 2595,
      ['southeast'] = 1441,
      ['southwest'] = 1437
    },
    ['name'] = "星宿海",
    ['npcs'] = { "毒蜘蛛", "duzhizhu", "蜈蚣", "wugong", "星宿派钹手", "boshou", "羊肉串", "yangrouchuan" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1441,
    ['desc'] = "这里是星宿海边。说是海，其实是片湖泊和沼泽，地形十分险恶。这里通向星宿海的深处。",
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 1440,
      ['southwest'] = 1436
    },
    ['name'] = "星宿海",
    ['npcs'] = { "星宿派鼓手", "gushou" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1442,
    ['links'] = {
      ['south'] = 1436
    },
    ['name'] = "日月洞",
    ['npcs'] = { "丁春秋", "dingchunqiu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1443,
    ['desc'] = "厨房四周摆有几张桌子和椅子，几个新进弟子正忙著准备伙食。饭菜的香气，令人垂涎欲滴，还是赶快找个位子坐下吃饭喝茶 (serve)吧。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1435
    },
    ['name'] = "厨房",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1444,
    ['desc'] = "北侧干枯的河床中，有芦苇、红柳和一些低矮的小灌木，还有一汪不动的死水。此外便是干沙、泥沼。河滩中的石头和多年败草的枝叶上，挂着一层白霜，好象寒冬腊月草木上结的淞花。天低野阔，了然无物。",
    ['exits'] = { { "northdown", "southdown", "west" } },
    ['links'] = {
      ['kill shihou zi;northdown'] = 1435,
      ['kill shihou zi;west'] = 1445,
      ['southdown'] = 1432
    },
    ['name'] = "银山道",
    ['npcs'] = { "狮吼子", "shihouzi", "星宿派钹手", "boshou", "星宿派号手", "haoshou", "星宿派鼓手", "gushou" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1445,
    ['desc'] = "这是一间简陋的小木屋，屋里臭烘烘地，让人觉得十分不舒服。在昏暗的光线下，你看见屋里有一个石头做成的棺材(coffin)。不知道放在这里干吗。突然一阵风从东面吹来，你不自禁的打了个冷颤,只觉得石棺是越看越鬼异。还是敢快离开此地吧。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1444,
      ['tang coffin'] = 2589
    },
    ['name'] = "小木屋",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1446,
    ['desc'] = "这里是穿越天山的主要隘口。小路幽深曲折，山势陡峭，山泉汇聚成溪，有时跌落为瀑布。一路上山青水秀，景色宜人。从阿拉沟上溯三十里，村庄毗连，阡陌纵横。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1447,
      ['southdown'] = 1458
    },
    ['name'] = "阿拉沟",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1447,
    ['desc'] = "山沟渐窄，飞流奔泻，水声不绝，夹岸柳榆丛生，间或还有小块农田菜畦，郁郁青青，绵延一百多里。阿拉沟水虽然已成了涓涓小溪，但却更加清澈干冽。一个个穿着彩色绸裙、手提葫芦、陶罐的锡伯少女，在清清的涝坝边汲水，水中倒映着她们婀娜的身影。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 1448,
      ['south'] = 1446
    },
    ['name'] = "阿拉沟",
    ['npcs'] = { "锡伯少女", "girl" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1448,
    ['links'] = {
      ['eastup'] = 1449,
      ['southdown'] = 1447
    },
    ['name'] = "高山湖泊",
    ['npcs'] = { "毒蜘蛛", "duzhizhu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1449,
    ['desc'] = "这里是天山最高峰——托木尔峰东侧。这条冰川古道，南起阿克苏克兹布拉克山口，北抵伊犁哈萨，曾是汉通乌孙、大宛的主要商路，也是联结南、北疆的一条捷径。",
    ['exits'] = { { "northup", "westdown" } },
    ['links'] = {
      ['northup'] = 1450,
      ['westdown'] = 1448
    },
    ['name'] = "冰川古道",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1450,
    ['desc'] = "冰冷刺骨的大风卷着飞沙走石，从北面的冰川古道方向滚滚而来，呼呼之声，令人心悸。山道边上的大石(stone)，上面隐隐刻有得几行字。",
    ['exits'] = { { "eastup", "southdown", "westup" } },
    ['links'] = {
      ['eastup'] = 1457,
      ['southdown'] = 1449,
      ['westup'] = 1451
    },
    ['name'] = "冰川古道",
    ['npcs'] = { "余婆婆", "yupopo" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1451,
    ['desc'] = "神秘的千年古道，终年积雪，云雾缭绕，杳无人烟，素以荒凉、艰险而闻名於世，是古丝道上极难逾越的天险。不过时而有西域马的长嘶、骆驼队的铃声由远而来，那是赶着满载丝绸、茶叶的马匹骆驼的商队。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 1450,
      ['northup'] = 1452
    },
    ['name'] = "冰川古道",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1452,
    ['links'] = {
      ['north'] = 1456,
      ['southdown'] = 1451,
      ['west'] = 1453
    },
    ['name'] = "二台",
    ['npcs'] = { "雪桑", "xuesang" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1453,
    ['links'] = {
      ['east'] = 1452,
      ['northup'] = 1454
    },
    ['name'] = "果子沟",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1454,
    ['desc'] = "灵山上白雪皑皑，冰川纵横，铺银盖玉。大大小小的冰面湖、冰洞，广为分布。高悬在冰峰峡谷里的天池，恰似一面巨大的银镜，溢彩流光，闪烁耀眼。迷人的山色湖光，山风习习，空气清凉如水。山前的峭壁(cliff)上刻有几行字迹，入石三分。",
    ['exits'] = { { "southdown", "westup" } },
    ['links'] = {
      ['climb cliff'] = 3102,
      ['southdown'] = 1453,
      ['westup'] = 1455
    },
    ['name'] = "天池",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1455,
    ['links'] = {
      ['eastdown'] = 1454,
      ['northup'] = 2157
    },
    ['name'] = "山峦",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1456,
    ['links'] = {
      ['south'] = 1452
    },
    ['name'] = "仙人洞",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1457,
    ['desc'] = "你向右一拐来到一处平地，前面稀稀的长着些青草，随风而动，显的无限凄凉，右边已经到了路的尽头，是一处悬崖(cliff)，似乎并不非常的险。",
    ['exits'] = { { "westdown" } },
    ['links'] = {
      ['westdown'] = 1450
    },
    ['name'] = "悬崖",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1458,
    ['links'] = {
      ['eastdown'] = 1329,
      ['northup'] = 1446,
      ['westup'] = 1434
    },
    ['name'] = "山口",
    ['npcs'] = { "乌老大", "wulaoda" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1459,
    ['desc'] = "西北平原上的大草原，较之蒙古草原毫不逊色。绿油油的牧草直连天边。西北的蓝天绿地，比起东北的黑山白水来，别有一番风趣。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1385,
      ['west'] = 939
    },
    ['name'] = "大草原",
    ['npcs'] = { "牧羊人", "muyangren" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1460,
    ['desc'] = "这是一个在江南水乡极常见的码头，由粗糙的大青条石搭成。北面似乎有一个极大的庄院。",
    ['esc'] = 1471,
    ['exits'] = { { "south", "north", "east" }, { "south", "north", "east", "enter" } },
    ['links'] = {
      ['east'] = 1471,
      ['north'] = 1461,
      ['south'] = 1091,
      ['yell boat;enter'] = 2207
    },
    ['name'] = "码头",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1461,
    ['desc'] = "面前是一座庄院，门楼不甚高大，青砖绿瓦，灰色底的匾上写着『归云庄』三个大黑字。牌匾较为陈旧，边角处的漆皮已剥落，露出暗黄色的木质。看来挂在那已不下二十个春秋了。",
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['kill jia ding;enter'] = 1462,
      ['south'] = 1460
    },
    ['name'] = "大门",
    ['npcs'] = { "家丁", "jiading" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1462,
    ['desc'] = "这里是归云庄的前院，相当宽敞。左右靠墙各建有几间低矮的平房，像是家人的住处。正前方几棵树木，湖中清风吹来，落叶萧萧而下。树木再往后是一间大厅。",
    ['exits'] = { { "north", "out" } },
    ['links'] = {
      ['north'] = 1463,
      ['out'] = 1461
    },
    ['name'] = "前院",
    ['npcs'] = { "家丁", "jiading" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1463,
    ['desc'] = "这是归云庄的正厅，由于修建年代久远，看起来已颇为陈旧，但打扫得十分干净，光线也较为充足，完全没有陈年旧宅的阴晦之气。四壁挂着一些古人书画精品，皆为上乘之作，显得主人眼光不凡，胸中大有丘壑。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1470,
      ['north'] = 1464,
      ['south'] = 1462
    },
    ['name'] = "大厅",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1464,
    ['desc'] = "这是一间四方型的厅亭，没有牌匾，正面两方木柱，柱上挂了幅缺了半阙的『诗词』(poem)。厅内摆设了几张桌椅。一个丫环正在抹拭桌面。",
    ['esc'] = 1463,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['kill xiao lan;east'] = 1469,
      ['kill xiao lan;west'] = 1465,
      ['north'] = 1466,
      ['south'] = 1463
    },
    ['name'] = "花厅",
    ['npcs'] = { "小兰", "xiaolan" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1465,
    ['desc'] = "这里是归云庄女弟子的休息室，摆着几张木床。床旁都有一支高脚架子，用来挂衣物。屋角一张几凳，放了一盆兰花，散着淡淡幽香。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1464
    },
    ['name'] = "女厢房",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1466,
    ['desc'] = "这是一处典型的江南园林，规模虽不大，构造得却颇为精致，想必当年建园之人很费了一番心力。园中花气袭人，莺啼燕舞，柳条随风，绿波荡漾，只待得片刻便令人如沐春风，流连忘返。",
    ['esc'] = 1468,
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1468,
      ['north'] = 1467,
      ['south'] = 1464
    },
    ['name'] = "花园",
    ['npcs'] = { "小菊", "xiaoju" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1467,
    ['desc'] = "这里是归云庄的厨房，一个乡下妇人正在灶边忙来忙去，看来她就是这里的厨娘了。如果肚子饿了，就赶快找厨娘要(serve)些吃的吧。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1466
    },
    ['name'] = "厨房",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1468,
    ['desc'] = "这里是归云庄陆少庄主的练功房。由于陆少庄主乃少林旁支仙霞派出身，所以房中布置尽是为习练外门硬功之用，竖立着不少木桩和草靶。西边角上还有两个大沙坑，天花板上吊着一支大沙袋。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1466
    },
    ['name'] = "练功房",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1469,
    ['desc'] = "这里是归云庄男弟子的休息室，摆着几张木床。床旁都有一支高脚架子，用来挂衣物。西首一扇小窗。外面是花园。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1464
    },
    ['name'] = "男厢房",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1470,
    ['desc'] = "这是陆庄主的书房，琳琅满目，全是诗书典籍，几上桌上摆着许多铜器玉器，看来尽是古物，壁上挂着一幅水墨画，画的是个中年书生在月明之夜中庭伫立，手按剑柄，仰天长吁，神情寂寞，左上角题着一首『词』(poem)。门楣上歪歪斜斜嵌着一个铁八卦，看起来和房间不太相衬。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1463
    },
    ['name'] = "书房",
    ['npcs'] = { "陆乘风", "luchengfeng", "黄药师", "huangyaoshi", "书童", "shutong" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1471,
    ['desc'] = "这是太湖中一个水洲，青石砌的码头上停泊了一些小船。只见前面楼阁纡连，偌大一座庄院，便是太湖归云庄。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1460
    },
    ['name'] = "码头",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 1472,
    ['links'] = {
      ['east'] = 1483,
      ['northeast'] = 1480,
      ['south'] = 1479,
      ['west'] = 1473
    },
    ['name'] = "东城",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1473,
    ['desc'] = "这里是城中一片开阔的广场，乃是来往客商交易毛皮，药材以及其它杂物的集市。由于附近方圆百里仅有这么一个集市，因此这里的人最多，货物也最全。不同的服饰，不同的语言都可以在这里看到，听到。杂乱的人群中传出各种吆喝，叫卖的声音。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1472,
      ['north'] = 1476,
      ['south'] = 1474
    },
    ['name'] = "集市",
    ['npcs'] = { "皮货商", "pihuoshang" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1474,
    ['links'] = {
      ['north'] = 1473,
      ['south'] = 1707,
      ['west'] = 1475
    },
    ['name'] = "南城",
    ['npcs'] = { "滕一雷", "tengyilei" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1475,
    ['links'] = {
      ['east'] = 1474
    },
    ['name'] = "香肉馆",
    ['npcs'] = { "酒馆老板", "laoban" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1476,
    ['links'] = {
      ['south'] = 1473,
      ['west'] = 1477
    },
    ['name'] = "北城",
    ['npcs'] = { "落第秀才", "xiucai" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1477,
    ['desc'] = "这是一个僻静幽深的小巷，四周寂静无声，一个人影也没有。长长的石板路上落了一层厚厚的积雪，踩在脚下发出“咯吱”的响声。小巷的尽头有一座土屋。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1476,
      ['southwest'] = 1478
    },
    ['name'] = "小巷",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1478,
    ['desc'] = "这是一座用黄土垒成的小屋，屋内打扫的很干净。四周的墙壁上挂满了各种棍子，钎子，开山斧，小锯子等工具，看来似乎是采参所用的工具。屋内西面的火炕上坐着一位上了年纪的老人，正在吸着旱烟袋。",
    ['exits'] = { { "northeast" } },
    ['links'] = {
      ['northeast'] = 1477
    },
    ['name'] = "小土屋",
    ['npcs'] = { "赫尔苏", "heersu" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1479,
    ['links'] = {
      ['north'] = 1472
    },
    ['name'] = "土窑馆",
    ['npcs'] = { "焦文期", "jiaowenqi" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1480,
    ['desc'] = "这是城东的一条荒路，路旁杂乱的长着齐膝的荒草，远近荒无一人。两旁干枯的老树上落满了成群的乌鸦，凄凉的鸣叫声在荒野上远远传去，一派凄凉的景象。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1481,
      ['southwest'] = 1472
    },
    ['name'] = "荒路",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1481,
    ['desc'] = "这是城东的一条荒路，路旁杂乱的长着齐膝的荒草，远近荒无一人。两旁干枯的老树上落满了成群的乌鸦，凄凉的鸣叫声在荒野上远远传去，一派凄凉的景象。",
    ['esc'] = 1480,
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1482,
      ['southwest'] = 1480
    },
    ['name'] = "荒路",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1482,
    ['links'] = {
      ['out'] = 1481
    },
    ['name'] = "山神庙",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1483,
    ['desc'] = "这里是一片白茫茫的雪地，一眼望不到边际。四周一个人影也没有，厚厚的积雪踩起来发出咯吱的响声，大地上留下一串孤独的脚印。寒冷的北风呼啸而过，吹得脸生痛。暗淡的太阳低悬在天边，显得那么苍白。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1484,
      ['west'] = 1472
    },
    ['name'] = "雪地",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1484,
    ['desc'] = "这里是一片白茫茫的雪地，一眼望不到边际。四周一个人影也没有，厚厚的积雪踩起来发出咯吱的响声，大地上留下一串孤独的脚印。寒冷的北风呼啸而过，吹得脸生痛。暗淡的太阳低悬在天边，显得那么苍白。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1485,
      ['southwest'] = 1483
    },
    ['name'] = "雪地",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1485,
    ['desc'] = "这里是一片白茫茫的雪地，一眼望不到边际。四周一个人影也没有，厚厚的积雪踩起来发出咯吱的响声，大地上留下一串孤独的脚印。寒冷的北风呼啸而过，吹得脸生痛。暗淡的太阳低悬在天边，显得那么苍白。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1508,
      ['west'] = 1484
    },
    ['name'] = "雪地",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1486,
    ['links'] = {
      ['east'] = 1487,
      ['northwest'] = 1507
    },
    ['name'] = "二门坎子",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1487,
    ['links'] = {
      ['southeast'] = 1488,
      ['west'] = 1486
    },
    ['name'] = "满天星",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1488,
    ['links'] = {
      ['east'] = 1489,
      ['northwest'] = 1487
    },
    ['name'] = "谷草垛",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1489,
    ['links'] = {
      ['east'] = 1490,
      ['north'] = 2920,
      ['west'] = 1488
    },
    ['name'] = "白河",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1490,
    ['desc'] = "这是一片茂密的松林，杂乱的生长在倾斜的山坡上。每棵松树都有三四抱粗细，高达十几丈。树冠枝多叶密，将天空完全遮住，因此林内显得有些昏暗。树木之间长着很多灌木杂草，使行走很艰难，据说人参就生长在这些杂草之中。",
    ['exits'] = { { "eastup", "west" } },
    ['links'] = {
      ['eastup'] = 1491,
      ['west'] = 1489
    },
    ['name'] = "密林",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1491,
    ['desc'] = "这是一片茂密的松林，杂乱的生长在倾斜的山坡上。每棵松树都有三四抱粗细，高达十几丈。树冠枝多叶密，将天空完全遮住，因此林内显得有些昏暗。树木之间长着很多灌木杂草，使行走很艰难，据说人参就生长在这些杂草之中。",
    ['exits'] = { { "southup", "westdown" } },
    ['links'] = {
      ['southup'] = 1492,
      ['westdown'] = 1490
    },
    ['name'] = "密林",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1492,
    ['desc'] = "这是一片茂密的松林，杂乱的生长在倾斜的山坡上。每棵松树都有三四抱粗细，高达十几丈。树冠枝多叶密，将天空完全遮住，因此林内显得有些昏暗。树木之间长着很多灌木杂草，使行走很艰难，据说人参就生长在这些杂草之中。",
    ['exits'] = { { "northdown", "southeast" } },
    ['links'] = {
      ['northdown'] = 1491,
      ['southeast'] = 1493
    },
    ['name'] = "密林",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1493,
    ['desc'] = "这是一片茂密的松林，杂乱的生长在倾斜的山坡上。每棵松树都有三四抱粗细，高达十几丈。树冠枝多叶密，将天空完全遮住，因此林内显得有些昏暗。树木之间长着很多灌木杂草，使行走很艰难，据说人参就生长在这些杂草之中。",
    ['exits'] = { { "eastup", "northwest" } },
    ['links'] = {
      ['eastup'] = 1494,
      ['northwest'] = 1492
    },
    ['name'] = "密林",
    ['npcs'] = { "东北虎", "dongbeihu" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1494,
    ['links'] = {
      ['eastdown'] = 1495,
      ['westdown'] = 1493
    },
    ['name'] = "黑风口",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1495,
    ['links'] = {
      ['southup'] = 1496,
      ['westup'] = 1494
    },
    ['name'] = "夹心子",
    ['npcs'] = { "黑熊", "heixiong" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1496,
    ['links'] = {
      ['northdown'] = 1495,
      ['southeast'] = 1497
    },
    ['name'] = "二龙斗",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1497,
    ['links'] = {
      ['northeast'] = 1498,
      ['northwest'] = 1496
    },
    ['name'] = "半拉瓢",
    ['npcs'] = { "狐狸", "Fox" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1498,
    ['links'] = {
      ['northup'] = 1499,
      ['southup'] = 2411,
      ['southwest'] = 1497
    },
    ['name'] = "长白瀑布",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1499,
    ['links'] = {
      ['eastup'] = 1500,
      ['southdown'] = 1498
    },
    ['name'] = "铁壁崖",
    ['npcs'] = { "赛总管", "saizongguan" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1500,
    ['links'] = {
      ['eastup'] = 1501,
      ['westdown'] = 1499
    },
    ['name'] = "鸡冠砬子",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1501,
    ['links'] = {
      ['southeast'] = 1502,
      ['westdown'] = 1500
    },
    ['name'] = "鹿鸣峰",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1502,
    ['links'] = {
      ['eastdown'] = 1505,
      ['northeast'] = 1506,
      ['northwest'] = 1501,
      ['southeast'] = 1503
    },
    ['name'] = "玉柱峰",
    ['npcs'] = { "田归农", "tianguinong" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1503,
    ['links'] = {
      ['northdown'] = 1505,
      ['northeast'] = 1504,
      ['northwest'] = 1502
    },
    ['name'] = "梯云峰",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1504,
    ['links'] = {
      ['northwest'] = 1506,
      ['southwest'] = 1503,
      ['westdown'] = 1505
    },
    ['name'] = "龙门峰",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1505,
    ['desc'] = "这里就是长白的圣湖—天池。它犹如初露水面的莲叶，呈椭圆形，南窄北宽。周围群峰环列，宛如皑皑雪峰怀抱中的一面翡翠碧玉镜。参客中传说这里乃是圣地，时而天气晴朗，风和日丽，景色异常秀丽。时而狂风呼啸，飞沙走石，犹如凶神恶煞一般。因此来到这里的参客，猎户都是毕恭毕敬，甚至不敢高声言语。",
    ['exits'] = { { "eastup", "northup", "southup", "westup" } },
    ['links'] = {
      ['eastup'] = 1504,
      ['northup'] = 1506,
      ['southup'] = 1503,
      ['westup'] = 1502
    },
    ['name'] = "天池",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1506,
    ['links'] = {
      ['southdown'] = 1505,
      ['southeast'] = 1504,
      ['southwest'] = 1502
    },
    ['name'] = "白云峰",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1507,
    ['esc'] = 1486,
    ['links'] = {
      ['southeast'] = 1486,
      ['west'] = 3036
    },
    ['name'] = "大门坎子",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1508,
    ['esc'] = 1485,
    ['links'] = {
      ['east'] = 3036,
      ['south'] = 1485
    },
    ['name'] = "船厂",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1509,
    ['desc'] = "石阶继续向上延伸，瀑布在脚下越来越小，水声也渐行远去。几位身着灰黄色僧衣的僧人擦肩而过，看他们下山的时候脚步沉稳，好象是个会家子。往上远眺，似乎可以看到石檐一角。",
    ['exits'] = { { "east", "southdown" } },
    ['links'] = {
      ['east'] = 1553,
      ['southdown'] = 1510
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1510,
    ['desc'] = "这里是瀑布上方一道窄窄的山梁，浑然天成。石梁上面人工凿出一格格阶梯。边上钉了几棵木桩，绕上粗长的麻绳作为扶手。瀑布在脚下奔腾而过，在不远的山脚下汇成一个深潭。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1509,
      ['southdown'] = 1511
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1511,
    ['desc'] = "一挂巨大的瀑布白龙出霄般横越山间，水气已浓得仿佛可以滴下水珠儿来。山峦间升起薄薄的青雾，凝聚不散。哗哗的水声震耳欲聋。石阶上满是水渍，走上去滑得可以让人打跌。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1510,
      ['southdown'] = 1512
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1512,
    ['desc'] = "水声越来越大，山间充满了浓浓的水气。石阶上，断裂的山隙中，都流出一道道细细的泉水，汇成一股澄碧的小溪，向山下蜿蜒流去。周围绿意荡漾，鸟语鹦声，如置身仙境。",
    ['exits'] = { { "westup", "northup", "eastdown" } },
    ['links'] = {
      ['eastdown'] = 1513,
      ['northup'] = 1511,
      ['westup'] = 2456
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1513,
    ['desc'] = "石阶到这里似乎变得宽阔了些。清新的山风扑面而来，令人精神顿为一爽。远处传来淙淙水声，渐行渐远。山壁上挂满了厚密的藤萝，随风轻轻摇弋。",
    ['exits'] = { { "southdown", "westup" } },
    ['links'] = {
      ['southdown'] = 1514,
      ['westup'] = 1512
    },
    ['name'] = "石阶",
    ['npcs'] = { "小孩", "xiaohai" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1514,
    ['desc'] = "长长的石阶往上依然看不到尽头。身边的山壁受着长年风雨的浸润，长出了薄薄的青苔。上面依稀有些刻凿的痕迹。有一行字特别清晰：“金刚伏邪魔，宝塔镇群妖”",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1513,
      ['southdown'] = 1515
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1515,
    ['desc'] = "这里是嵩山南麓的少室山山脚。一条长长的石阶如同巨龙般蜿蜒而上，直没云端。嵩山群峰壁立，翠色满山，令人俯仰间顿生渺小之意。边上有几个叫卖的小贩和挑夫，似乎在嚷嚷着争吵些什么。",
    ['exits'] = { { "east", "northup", "west" } },
    ['links'] = {
      ['east'] = 1523,
      ['northup'] = 1514,
      ['west'] = 1516
    },
    ['name'] = "石阶",
    ['npcs'] = { "挑夫", "tiaofu", "小贩", "xiaofan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1516,
    ['desc'] = "这里是少室山之阳的一座山坡。山坡上长满了艳红色不知名的野花。采蜜的蜂蝶们簇成一团团忙碌着。不时有几只好奇的小蜜蜂飞近来似乎对你这个不速之客感到极大的惊奇。",
    ['exits'] = { { "east", "northup" } },
    ['links'] = {
      ['east'] = 1515,
      ['northup'] = 1517
    },
    ['name'] = "山坡",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1517,
    ['links'] = {
      ['southdown'] = 1516,
      ['west'] = 1518
    },
    ['name'] = "田埂边",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1518,
    ['desc'] = "你站在最中间的土屋前。土屋似乎是用本地的山岭土夯筑的，结实而且耐水。屋顶是茅草铺的，角上露出几个被风吹开的破洞。左边的屋子好象是间猪舍，右边的土屋门边挂着几串晒干的辣椒。正中间土屋的门是开着的。",
    ['exits'] = { { "east", "north", "northeast", "northwest" } },
    ['links'] = {
      ['east'] = 1517,
      ['north'] = 1521,
      ['northeast'] = 1520,
      ['northwest'] = 1519
    },
    ['name'] = "小院",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1519,
    ['links'] = {
      ['southeast'] = 1518
    },
    ['name'] = "猪舍",
    ['npcs'] = { "小猪", "xiaozhu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1520,
    ['desc'] = "这里是一间厨房。厨房很大，可能也是因为兼作仓库的缘故。灶头砌在北首，一根大烟囱直通出屋顶。房子四壁被常年烟火熏得发黑，连房梁也是焦黑焦黑。墙角堆满了柴火，另一边放了些晒干的辣椒，稻谷等。东边的墙灰剥落了一块，露出犬牙交错的砖缝来(brick)。 屋角边有个大洞(dong)。",
    ['exits'] = { { "southwest" } },
    ['links'] = {
      ['southwest'] = 1518
    },
    ['name'] = "厨房",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1521,
    ['desc'] = "土屋中间挂着一张大竹席，将后边的那半间隔作了卧房。地上放了架木制的纺车，上面已经积满了灰尘，看来是好久没人用了。地面上的尘土上留有几行散乱的足迹，通向席后的卧房。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1522,
      ['south'] = 1518
    },
    ['name'] = "小土屋",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1522,
    ['desc'] = "卧房里只有一张竹制的矮床上面铺了半破烂的篾席。席子上的一角耷拉到地上。席腿边有一把断了的单刀。地上斑斑点点似乎是好多天前留下的血迹。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1521
    },
    ['name'] = "卧室",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1523,
    ['links'] = {
      ['northeast'] = 1532,
      ['northwest'] = 2382,
      ['south'] = 1524,
      ['west'] = 1515
    },
    ['name'] = "汝州城",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1524,
    ['desc'] = "你走在一条尘土飞扬的大驿道上。四周人来人往。挑担子的行商，赶着大车的马夫，上京赶考的书生，熙熙攘攘，非常热闹。不时还有两三骑快马从身边飞驰而过，扬起一路尘埃。道路两旁是整整齐齐的杨树林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1523,
      ['south'] = 1525
    },
    ['name'] = "大驿道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1525,
    ['links'] = {
      ['north'] = 1524,
      ['south'] = 1526
    },
    ['name'] = "南阳城郊",
    ['npcs'] = { "守城官兵", "guanbing", "小贩", "xiaofan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1526,
    ['links'] = {
      ['east'] = 1531,
      ['north'] = 1525,
      ['west'] = 1527,
      ['yell boat;enter'] = 1964
    },
    ['name'] = "汉水北岸",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1527,
    ['desc'] = "这里是汉水岸边，因为地势平坦开阔的缘故，这里的水流显得缓和了许多，所以这里的河水看上去清澈干净。南阳城的居民都在这里挑水喝，岸边还有几个农村妇女蹲着洗衣服。",
    ['exits'] = { { "east", "northup", "southwest" } },
    ['links'] = {
      ['east'] = 1526,
      ['northup'] = 1529,
      ['southwest'] = 1528
    },
    ['name'] = "汉水岸边",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1528,
    ['desc'] = "汉水两岸，杨柳万千，鸥鹭齐飞，唐代诗人杜牧赞【汉水】云：「溶溶漾漾白鸥飞，绿净春色好染衣。南区北来人自老，夕阳长送钓船归。」远眺可以看到汉水(river)对岸。",
    ['exits'] = { { "northeast" }, { "northeast", "enter" } },
    ['links'] = {
      ['northeast'] = 1527,
      ['yell boat;enter'] = 1965
    },
    ['name'] = "汉水畔",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1529,
    ['desc'] = "这里是少林僧人们为了挑水专门开凿出的一条小路，整个山路只能容一个人行走。寺里为了让这些武僧能够更好地练功就规定挑水的人必须平举双臂提桶而行。山路极陡，而且又湿又滑，一不小心就会摔个跟头。",
    ['esc'] = 1527,
    ['exits'] = { { "westup", "southdown" }, { "northwest", "southdown" }, { "up", "southdown" } },
    ['links'] = {
      ['go1530'] = 1530,
      ['southdown'] = 1527
    },
    ['name'] = "山路",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1530,
    ['desc'] = "山路崎岖难行，遍布的石头使你走起来大费周折。走到这里你已经觉得两臂酸麻快要支撑不住了，如果这时偷懒停下脚步的话，马上就会有戒律院的僧兵抓你去见戒律院首座的。",
    ['esc'] = 1516,
    ['exits'] = { { "northeast", "southdown" } },
    ['links'] = {
      ['northeast'] = 1516,
      ['southdown'] = 1527
    },
    ['name'] = "山路",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1531,
    ['desc'] = "在一排柳树后竟然是一个小码头。西面常常传来阵阵酒香。由于这里比较隐蔽，所以没有附近那么热闹。",
    ['exits'] = { { "west" }, { "west", "enter" } },
    ['links'] = {
      ['west'] = 1526,
      ['yell boat;enter'] = 3037
    },
    ['name'] = "汉水岸边",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1532,
    ['desc'] = "你走在一条青石大道上，人来人往非常繁忙，不时地有人骑着马匆匆而过。大道两旁有一些小货摊，似乎是一处集市。西南通向汝州城。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1533,
      ['southwest'] = 1523
    },
    ['name'] = "青石大道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1533,
    ['desc'] = "你走在一条青石大道上，四周静悄悄的。太阳正高挂在东方的天空中。东北面就是京师的南门了。",
    ['exits'] = { { "north", "northeast", "southwest" } },
    ['links'] = {
      ['north'] = 1547,
      ['northeast'] = 1534,
      ['southwest'] = 1532
    },
    ['name'] = "青石大道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1534,
    ['desc'] = "你走在一条青石大道上，四周静悄悄的。北方就是著名的山海关了，东面是大海之滨。",
    ['exits'] = { { "west", "north", "east", "southwest" } },
    ['links'] = {
      ['east'] = 1546,
      ['north'] = 1535,
      ['southwest'] = 1533,
      ['west'] = 2251
    },
    ['name'] = "青石大道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1535,
    ['links'] = {
      ['northwest'] = 1536,
      ['south'] = 1534
    },
    ['name'] = "老龙头",
    ['npcs'] = { "冯锡范", "fengxifan" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1536,
    ['links'] = {
      ['northeast'] = 1537,
      ['southeast'] = 1535
    },
    ['name'] = "山海关",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1537,
    ['desc'] = "这里是通往关外的官道，几米宽的大道，全部由黄土铺成，可并行三四辆马车而不显拥挤。这里是进出关口的必经之路，路上三俩成群的行人都是往来贩运皮货，药材的生意人。偶尔有身着官服的官员骑马飞驰而过。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1538,
      ['southwest'] = 1536
    },
    ['name'] = "官道",
    ['npcs'] = { "萧远山", "xiaoyuanshan" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1538,
    ['desc'] = "这里是通往关外的官道，几米宽的大道，全部由黄土铺成，可并行三四辆马车而不显拥挤。这里是进出关口的必经之路，路上三俩成群的行人都是往来贩运皮货，药材的生意人。偶尔有身着官服的官员骑马飞驰而过。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1539,
      ['southwest'] = 1537
    },
    ['name'] = "官道",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1539,
    ['desc'] = "这里是通往关外的官道，几米宽的大道，全部由黄土铺成，可并行三四辆马车而不显拥挤。这里是进出关口的必经之路，路上三俩成群的行人都是往来贩运皮货，药材的生意人。偶尔有身着官服的官员骑马飞驰而过。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 1540,
      ['southwest'] = 1538
    },
    ['name'] = "官道",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1540,
    ['links'] = {
      ['north'] = 1541,
      ['southwest'] = 1539
    },
    ['name'] = "宁远",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1541,
    ['desc'] = "你走在一条碎石铺成的大道上，道两旁种着笔直通天的白杨树，放眼向两侧望去，全是无边无际的田野，天边处仿佛有几座低矮的丘陵，为平坦的大地增加了几许柔和的曲线。路上行人渐渐稀少起来。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 1542,
      ['south'] = 1540
    },
    ['name'] = "大道",
    ['npcs'] = { "忽伦二虎", "erhu" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1542,
    ['desc'] = "你走在一条碎石铺成的大道上，道两旁种着笔直通天的白杨树，放眼向两侧望去，全是无边无际的田野，天边处仿佛有几座低矮的丘陵，为平坦的大地增加了几许柔和的曲线。路上行人渐渐稀少起来。天气也渐渐变凉了。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 1543,
      ['southwest'] = 1541
    },
    ['name'] = "大道",
    ['npcs'] = { "忽伦四虎", "sihu", "忽伦大虎", "dahu" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1543,
    ['desc'] = "你走在一条碎石铺成的大道上，道两旁种着笔直通天的白杨树，放眼向两侧望去，全是无边无际的田野，天边处仿佛有几座低矮的丘陵，为平坦的大地增加了几许柔和的曲线。路上渐渐的出现了一些积雪。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1544,
      ['south'] = 1542
    },
    ['name'] = "大道",
    ['npcs'] = { "忽伦三虎", "sanhu" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1544,
    ['desc'] = "你走在一条碎石铺成的大道上，道两旁种着笔直通天的白杨树，放眼向两侧望去，全是无边无际的田野，天边处仿佛有几座低矮的丘陵，为平坦的大地增加了几许柔和的曲线。呼啸而过的狂风冻得人直打哆嗦。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1545,
      ['south'] = 1543
    },
    ['name'] = "大道",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1545,
    ['desc'] = "你走在一条碎石铺成的大道上。四周的田野已经被积雪覆盖，放眼望去发现自己已经置身于无边无际的雪原中。狂风夹杂着雪花呼啸而过，冻得人浑身发抖。北面的天边似乎有一缕炊烟升起。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1707,
      ['south'] = 1544
    },
    ['name'] = "大道",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1546,
    ['links'] = {
      ['west'] = 1534,
      ['yell chuan'] = 3033
    },
    ['name'] = "塘沽口",
    ['npcs'] = { "渔夫", "yufu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1547,
    ['links'] = {
      ['north'] = 2484,
      ['south'] = 1533
    },
    ['name'] = "高粱地",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1548,
    ['desc'] = "这里看来是半山腰了。不远的前面有一座小石亭，几位游客在这里歇息。山路到这里变得十分平坦，东边的山壁上题满了名人即兴题下的诗句。远望山林间层峦迭嶂，满目滴翠。",
    ['esc'] = 1549,
    ['exits'] = { { "northup", "westdown" } },
    ['links'] = {
      ['northup'] = 1549,
      ['westdown'] = 1553
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1549,
    ['desc'] = "眼前遽然出现一大片松林。松林长得极密，石阶上铺满了厚厚的朽黄的松针。踩在脚下，发出察察的响声。一只小松鼠吱地在眼前闪过，消失在林海里。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1550,
      ['southdown'] = 1548
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1550,
    ['desc'] = "松树与松树似乎都挤在一块生长，阳光到这里变得格外黯淡只在地上留下斑驳的碎影。静听不远处格的一声，像是松枝断落的声音。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1551,
      ['southdown'] = 1549
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1551,
    ['desc'] = "松林渐渐开阔，面前出现了一条宽广的石板道，笔直通向前方。沿道稀稀落落地种着几棵柏树，却显得高大挺拔，蝤龙般的枝干向天空高高伸展着。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1552,
      ['southdown'] = 1550
    },
    ['name'] = "石阶",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1552,
    ['desc'] = "这里就是少林寺前的广场，整个广场由大块的青石铺成，极为平坦。但因年代久远，都有些破损了。丛丛小草从石板的缝隙中长了出来。广场周围都是密密的松树林，四角上各放了几块石碑，字迹都甚为模糊。正前方黄墙碧瓦，飞檐翘檩，正中一道二丈来宽，三丈来高的朱红杉木包铜大门(gate)。上方一块大匾，龙飞凤舞地书着『少林寺』三个大字。寺前三三两两的站着几个僧人。",
    ['exits'] = { { "south", "north", "east", "west" }, { "south", "east", "west" } },
    ['links'] = {
      ['east'] = 1793,
      ['knock gate;north'] = 1702,
      ['south'] = 1551,
      ['west'] = 1794
    },
    ['name'] = "广场",
    ['npcs'] = { "清法比丘", "qingfabiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1553,
    ['esc'] = 1509,
    ['links'] = {
      ['kill xu ming;kill xu tong;eastup'] = 1548,
      ['west'] = 1509
    },
    ['name'] = "少林寺",
    ['npcs'] = { "虚明", "xuming", "虚通", "xutong" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1554,
    ['links'] = {
      ['northeast'] = 1555,
      ['yell boat;enter'] = 2018
    },
    ['name'] = "宣和堡",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1555,
    ['links'] = {
      ['northeast'] = 1556,
      ['southwest'] = 1554
    },
    ['name'] = "鸣沙洲",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1556,
    ['links'] = {
      ['northeast'] = 1557,
      ['southwest'] = 1555
    },
    ['name'] = "青铜峡",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1557,
    ['links'] = {
      ['northeast'] = 1558,
      ['southwest'] = 1556
    },
    ['name'] = "小坝",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1558,
    ['links'] = {
      ['north'] = 1559,
      ['southwest'] = 1557
    },
    ['name'] = "黄羊滩",
    ['npcs'] = { "黄羊", "lamb" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1559,
    ['links'] = {
      ['north'] = 1560,
      ['south'] = 1558
    },
    ['name'] = "灵州南门",
    ['npcs'] = { "校尉", "xiaowei", "西夏兵", "xixiabing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1560,
    ['desc'] = "这里是灵州南大街，也是商业最繁华的地段，一眼望去只见街两旁店铺林立，五颜六色的店招和旗帜在阳光的照耀下分外鲜明，街上行人很是不少，西面是一家酒馆，东面是一家车马店。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1613,
      ['north'] = 1562,
      ['south'] = 1559,
      ['west'] = 1561
    },
    ['name'] = "南大街",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1561,
    ['links'] = {
      ['east'] = 1560
    },
    ['name'] = "酒馆",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1562,
    ['desc'] = "这里是西夏都城灵州的中心广场，也是四条大街的交汇处，北面是皇城，南面是商业繁华地段，西面是普通商人区和骠骑营，东面衙门和王公贵族们的府第。灵州是西域最大的物资集散地和商业中心，也是西域通往中原的必经之地。各色人等来来往往，马嘶人喊，热闹非凡，广场空地上卖艺的、要饭的、大腹便便的财主、提笼携鸟的王公贵戚到处都是，偶尔也有行色匆匆的江湖人士一晃而过。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1573,
      ['north'] = 1571,
      ['south'] = 1560,
      ['west'] = 1563
    },
    ['name'] = "城中心",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1563,
    ['desc'] = "这是灵州西大街，街道宽敞而干净，青砖砌的路面被雨水冲得光明如镜，街道两侧的瓦房高大而宏伟，双人合抱的杨树十步一株，整齐地排在两边。大街北面一对大红灯笼，悬挂在朱门两旁。这里就是一品堂总坛。大街南面有几家店铺，街道有点冷清。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1562,
      ['north'] = 1569,
      ['south'] = 1568,
      ['west'] = 1564
    },
    ['name'] = "西大街",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1564,
    ['links'] = {
      ['east'] = 1563,
      ['north'] = 1567,
      ['south'] = 1566,
      ['west'] = 1565
    },
    ['name'] = "骠骑营",
    ['npcs'] = { "西夏兵", "xixiabing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1565,
    ['desc'] = "这里是骠骑营的马厩，清一色的蒙古高头战马。西夏军中多是骑兵，所以行军作战来去如风，快若闪电，西夏铁骑的彪悍连大辽的骑兵都颇有不如。骠骑营的战马俱是精选，膘肥体壮，马夫们正给马槽里添黑豆和草料，一股马粪味和草料的混合味道飘了过来。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1564
    },
    ['name'] = "马厩",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1566,
    ['links'] = {
      ['north'] = 1564
    },
    ['name'] = "小校场",
    ['npcs'] = { "西夏兵", "xixiabing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1567,
    ['desc'] = "这里是骠骑营的营房，一排排木屋煞是齐整, 门口空地许多军士们围成个圈在喧闹，西夏军中崇尚勇力，佩服的是英雄，士兵个个都是彪形大汉。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1564
    },
    ['name'] = "营房",
    ['npcs'] = { "西夏兵", "xixiabing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1568,
    ['links'] = {
      ['north'] = 1563
    },
    ['name'] = "刀店",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1569,
    ['links'] = {
      ['kill wu shi;north'] = 1570,
      ['south'] = 1563
    },
    ['name'] = "一品堂大门",
    ['npcs'] = { "一品堂武士", "wushi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1570,
    ['links'] = {
      ['east'] = 1976,
      ['north'] = 1977,
      ['south'] = 1569,
      ['west'] = 1975
    },
    ['name'] = "一品堂大院",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1571,
    ['desc'] = "这是灵州北大街，干净、宽敞、安静。双人合抱的杨树十步一株，整齐的排在路的两边。西面和东面都是高高的围墙，南面通向城中心，北面就是西夏皇宫大门了。因为是皇城和城中心的唯一连接通道，便不容许在两边开店，显得特别清静。",
    ['exits'] = { { "south", "north" }, { "south", "north", "enter" } },
    ['links'] = {
      ['north'] = 1572,
      ['south'] = 1562
    },
    ['name'] = "北大街",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1572,
    ['links'] = {
      ['south'] = 1571
    },
    ['name'] = "皇宫大门",
    ['npcs'] = { "皇宫卫士", "weishi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1573,
    ['desc'] = "这是灵州东大街，同样的宽阔与干净，相比西大街的冷清要热闹多了，街上人来人往，熙熙攘攘，几个小孩正在胡同口玩耍，南面有不少人围在一起，北面是衙门，路边有条狗正在追一只猫。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1579,
      ['north'] = 1578,
      ['south'] = 1574,
      ['west'] = 1562
    },
    ['name'] = "东大街",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1574,
    ['links'] = {
      ['kill xiao wei;south'] = 1575,
      ['north'] = 1573
    },
    ['name'] = "大将军府",
    ['npcs'] = { "校尉", "xiaowei" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1575,
    ['desc'] = "这里是将军府的大院，当面一堵宽阔的白玉照壁，上书“忠心报国”四个大字，落款是当今西夏皇帝李元昊。一色的青砖铺地，有几个仆役正在院中洒扫，南面是内宅，西面是帐房，东面是个小院。",
    ['exits'] = { { "east", "enter", "north" } },
    ['links'] = {
      ['east'] = 1577,
      ['enter'] = 1576,
      ['north'] = 1574
    },
    ['name'] = "将军府大院",
    ['npcs'] = { "家丁", "jiading" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1576,
    ['links'] = {
      ['out'] = 1575
    },
    ['name'] = "小楼",
    ['npcs'] = { "小丫环", "xiaoyahuan" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1577,
    ['links'] = {
      ['west'] = 1575
    },
    ['name'] = "内宅院",
    ['npcs'] = { "小丫环", "xiaoyahuan" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1578,
    ['desc'] = "这是灵州府衙所在地，黑色大门平时紧紧闭着，门前四个身着皂服的衙役没精打采的拄着水火棍站着。边上有个大鼓。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1573
    },
    ['name'] = "衙门",
    ['npcs'] = { "衙役", "yayi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1579,
    ['links'] = {
      ['northeast'] = 1580,
      ['west'] = 1573
    },
    ['name'] = "灵州东门",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1580,
    ['desc'] = "落日林位于灵州的东北，在西夏王陵和灵州的中间，延绵百里，多长的是红松。",
    ['exits'] = { { "southwest", "north" }, { "southwest", "gate", "north" } },
    ['links'] = {
      ['north'] = 1581,
      ['southwest'] = 1579
    },
    ['name'] = "落日林",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1581,
    ['links'] = {
      ['north'] = 1591,
      ['northeast'] = 1582,
      ['south'] = 1580
    },
    ['name'] = "林中大路",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1582,
    ['desc'] = "这里是一片方圆百里的森林，林中古木参天，树荫蔽日，光线黯淡，落日林的伐木场就在这里，这里是树木大都树龄百年以上，数人合抱的大树比比皆是，一条不宽的土路蜿蜒通向前方。",
    ['exits'] = { { "southwest", "north" } },
    ['links'] = {
      ['north'] = 1583,
      ['southwest'] = 1581
    },
    ['name'] = "落日林",
    ['npcs'] = { "毒蛇", "snake" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1583,
    ['esc'] = 1582,
    ['links'] = {
      ['northeast'] = 1584,
      ['south'] = 1582
    },
    ['name'] = "林中土路",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1584,
    ['links'] = {
      ['enter'] = 1590,
      ['northwest'] = 1585,
      ['southwest'] = 1583
    },
    ['name'] = "林中空地",
    ['npcs'] = { "大狼狗", "wolfdog" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1585,
    ['links'] = {
      ['northdown'] = 1586,
      ['southeast'] = 1584
    },
    ['name'] = "清新泉",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1586,
    ['links'] = {
      ['north'] = 1587,
      ['southup'] = 1585
    },
    ['name'] = "西夏王陵",
    ['npcs'] = { "石人武士", "wushi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1587,
    ['links'] = {
      ['north'] = 1588,
      ['south'] = 1586
    },
    ['name'] = "赤陵",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1588,
    ['links'] = {
      ['north'] = 1589,
      ['south'] = 1587
    },
    ['name'] = "德陵",
    ['npcs'] = { "石人武士", "wushi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1589,
    ['links'] = {
      ['south'] = 1588
    },
    ['name'] = "恭陵",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1590,
    ['links'] = {
      ['out'] = 1584
    },
    ['name'] = "林中大屋",
    ['npcs'] = { "叶二娘", "yeerniang", "南海鳄神", "nanhaieshen" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1591,
    ['desc'] = "这是陡坡上的一条杂草丛生的羊肠小路，看起来平时没什么人迹，路边开着不知名的野花，两边的松树依然高大、挺拔。阳光透下来照的你身上是斑斑驳驳的影子。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1592,
      ['south'] = 1581
    },
    ['name'] = "林中小路",
    ['npcs'] = { "乌鸦", "wuya" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1592,
    ['desc'] = "这是陡坡上的一条杂草丛生的羊肠小路，看起来平时没什么人迹，路边开着不知名的野花，两边的松树依然高大、挺拔。阳光透下来照的你身上是斑斑驳驳的影子。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1612,
      ['south'] = 1591,
      ['west'] = 1593
    },
    ['name'] = "林中小路",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1593,
    ['desc'] = "这是陡坡上的一条杂草丛生的羊肠小路，看起来平时没什么人迹，路边开着不知名的野花，两边的松树依然高大、挺拔。阳光透下来照的你身上是斑斑驳驳的影子。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1592,
      ['west'] = 1594
    },
    ['name'] = "林中小路",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1594,
    ['esc'] = 1593,
    ['links'] = {
      ['east'] = 1593,
      ['kill wei shi;open door;west'] = 1595
    },
    ['name'] = "边门",
    ['npcs'] = { "皇宫卫士", "weishi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1595,
    ['desc'] = "这里是间不小的柴房，整齐的码着两人高的上好木柴，散发着木头特有的清香，宫里的柴火一向都是每月一次从城外的落日林运来。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 1594,
      ['south'] = 1596
    },
    ['name'] = "柴房",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1596,
    ['links'] = {
      ['north'] = 1595,
      ['south'] = 1611,
      ['west'] = 1597
    },
    ['name'] = "御膳房",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1597,
    ['desc'] = "这是连接前殿和后宫的回廊，两旁是朱红的廊柱，廊顶是飞檐琉璃瓦，地上铺着白玉石板。西面通向西偏殿，北面打了个弯向东折向后宫。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1596,
      ['north'] = 1604,
      ['south'] = 1602,
      ['west'] = 1598
    },
    ['name'] = "回廊",
    ['npcs'] = { "侍卫", "shiwei" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1598,
    ['links'] = {
      ['east'] = 1597,
      ['west'] = 1599
    },
    ['name'] = "西偏殿",
    ['npcs'] = { "内侍", "neishi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1599,
    ['desc'] = "这里是皇上的御书房，古色古香，居中一张特别大的书桌，东墙是排椅子，南窗前是一排博物架，摆了不少珍稀古玩，北墙挂幅着『猛虎下山』图。皇上平时就在这里批阅群臣的奏章和接见进谏的臣子。西夏虽然是偏域番国，但皇上却是雄才武略颇有大志，时用汉人高贤为官。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1598,
      ['north'] = 1600
    },
    ['name'] = "御书房",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1600,
    ['desc'] = "这里是皇上寝宫边的偏殿，是侍卫们值班时休息的地方, 同样也不大，但摆了好几张桌子，椅子却不多。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1599,
      ['west'] = 1601
    },
    ['name'] = "偏殿",
    ['npcs'] = { "侍卫", "shiwei" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1601,
    ['links'] = {
      ['east'] = 1600
    },
    ['name'] = "寝宫",
    ['npcs'] = { "李秋水", "liqiushui" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1602,
    ['links'] = {
      ['north'] = 1597,
      ['south'] = 1603
    },
    ['name'] = "议事殿",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1603,
    ['links'] = {
      ['north'] = 1602
    },
    ['name'] = "皇宫广场",
    ['npcs'] = { "侍卫", "shiwei" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1604,
    ['desc'] = "这是御花园外的回廊，两旁是朱红的廊柱，廊顶是飞檐琉璃瓦，地上铺着白玉石板。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1605,
      ['south'] = 1597
    },
    ['name'] = "回廊",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1605,
    ['desc'] = "这是皇宫里的御花园，花团锦簇，百草飘香，虽不比江南水乡般艳丽，却也别有一般风味。北面是占园中一半面积的翠心湖，西面有条小路通向一片紫竹林。",
    ['exits'] = { { "south", "east", "west" } },
    ['links'] = {
      ['east'] = 1609,
      ['south'] = 1604,
      ['west'] = 1606
    },
    ['name'] = "御花园",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1606,
    ['links'] = {
      ['east'] = 1605,
      ['west'] = 1607
    },
    ['name'] = "紫竹林",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1607,
    ['links'] = {
      ['east'] = 1606,
      ['enter'] = 1608
    },
    ['name'] = "竹林小屋",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1608,
    ['desc'] = "这是一间不大的竹屋，顶上还有好几个大大小小的破洞，借着透下的些许光亮。你发现里面空空荡荡，徒有四壁，屋顶和角落里挂着些积满尘土的蜘蛛网。地板也是紫竹制成，同样积满了灰尘。西北角显得特别暗。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1607
    },
    ['name'] = "小屋",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1609,
    ['desc'] = "这里是后宫边上的偏殿，虽然不大却很整齐，有几把椅子和一张桌子，是侍女们休息的地方。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1610,
      ['west'] = 1605
    },
    ['name'] = "偏殿",
    ['npcs'] = { "宫女", "gongnu" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1610,
    ['links'] = {
      ['west'] = 1609
    },
    ['name'] = "后宫",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1611,
    ['links'] = {
      ['north'] = 1596
    },
    ['name'] = "冰窟",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1612,
    ['links'] = {
      ['west'] = 1592
    },
    ['name'] = "八仙道观",
    ['npcs'] = { "老道士", "laodaoshi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1613,
    ['esc'] = 1560,
    ['links'] = {
      ['kill xiao er;up'] = 1614,
      ['west'] = 1560
    },
    ['name'] = "车马店",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1614,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['esc'] = 1613,
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 1613
    },
    ['name'] = "客店二楼",
    ['tags'] = {},
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1615,
    ['desc'] = "这里是禅房走廊。走廊南侧的房顶倚着南面的高墙，另一侧凌空架在几根细细的石柱上，倚在栏杆上，北望是一大片竹林，馨香满怀，竹影摇曳，诗意顿上心头，别有一番韵趣。",
    ['exits'] = { { "north", "southdown", "west" } },
    ['links'] = {
      ['north'] = 1663,
      ['southdown'] = 1616,
      ['west'] = 1694
    },
    ['name'] = "走廊",
    ['npcs'] = { "宝树", "baoshu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1616,
    ['links'] = {
      ['northup'] = 1615,
      ['south'] = 1617
    },
    ['name'] = "罗汉九堂",
    ['npcs'] = { "澄和", "chengheluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1617,
    ['links'] = {
      ['north'] = 1616,
      ['south'] = 1618
    },
    ['name'] = "罗汉八堂",
    ['npcs'] = { "澄灭", "chengmieluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1618,
    ['links'] = {
      ['north'] = 1617,
      ['south'] = 1619
    },
    ['name'] = "罗汉七堂",
    ['npcs'] = { "澄寂", "chengjiluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1619,
    ['links'] = {
      ['north'] = 1618,
      ['south'] = 1620
    },
    ['name'] = "罗汉六堂",
    ['npcs'] = { "澄行", "chengxingluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1620,
    ['links'] = {
      ['north'] = 1619,
      ['south'] = 1621,
      ['west'] = 1695
    },
    ['name'] = "罗汉五堂",
    ['npcs'] = { "澄坚", "chengjianluohan", "玄苦大师", "xuankudashi", "小沙弥", "xiaoshami" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1621,
    ['links'] = {
      ['north'] = 1620,
      ['south'] = 1622
    },
    ['name'] = "罗汉四堂",
    ['npcs'] = { "澄净", "chengjingluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1622,
    ['links'] = {
      ['north'] = 1621,
      ['south'] = 1623
    },
    ['name'] = "罗汉三堂",
    ['npcs'] = { "澄明", "chengmingluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1623,
    ['links'] = {
      ['north'] = 1622,
      ['south'] = 1624
    },
    ['name'] = "罗汉二堂",
    ['npcs'] = { "澄知", "chengzhiluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1624,
    ['links'] = {
      ['north'] = 1623,
      ['south'] = 1625
    },
    ['name'] = "罗汉一堂",
    ['npcs'] = { "澄观", "chengguanluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1625,
    ['desc'] = "这里是禅房走廊。房顶一侧支在南面的高墙上，另一侧则与北边罗汉堂的屋顶相连。彩梁画栋，连顶棚也用彩漆绘满了各种飞天的图形，每幅画似乎都在诉说一个娓娓动人的佛经故事。南边墙上题着一首诗(poem)。往北通往罗汉堂。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1624,
      ['west'] = 1626
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1626,
    ['desc'] = "这里是禅房走廊。房顶一侧支在南面的高墙上，另一侧则与北边和尚院的屋顶相连。彩梁画栋，连顶棚也用彩漆绘满了各种飞天的图形，每幅画似乎都在诉说一个娓娓动人的佛经故事。南边墙上挂着一幅对子(duizi)。北望可以观赏僧众们练武的场面。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1625,
      ['north'] = 1695,
      ['west'] = 1627
    },
    ['name'] = "走廊",
    ['npcs'] = { "道品禅师", "daopinchanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1627,
    ['desc'] = "后殿规模不大。两边都是水磨石壁，镂刻着十八罗汉的肖像及佛谒，正中有一口水井，水面净如明镜，纯若菩提，名曰佛心乃寺内有名的清水井。东西面各有个门洞，通向两侧长长的走廊。",
    ['exits'] = { { "east", "north", "southdown", "west" } },
    ['links'] = {
      ['east'] = 1626,
      ['north'] = 1698,
      ['southdown'] = 1667,
      ['west'] = 1628
    },
    ['name'] = "后殿",
    ['npcs'] = { "守寺僧兵", "sengbing", "慧如尊者", "huiruzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1628,
    ['desc'] = "这里是禅房走廊。房顶一侧支在南面的高墙上，另一侧凌空架在几根细细的石柱上。彩梁画栋，连顶棚也用彩漆绘满了各种飞天的图形，每幅画似乎都在诉说一个娓娓动人的佛经故事。南边墙上也画着一幅画(picture)。北望可以观赏僧众们练武的场面。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1627,
      ['north'] = 1696,
      ['west'] = 1629
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1629,
    ['desc'] = "这里是禅房走廊。房顶一侧支在南面的高墙上，另一侧则与北边般若堂的屋顶相连。彩梁画栋，连顶棚也用彩漆绘满了各种飞天的图形，每幅画似乎都在诉说一个娓娓动人的佛经故事。南边墙上题着一个字(writing)。往北通往般若堂。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1628,
      ['north'] = 1630
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1630,
    ['links'] = {
      ['north'] = 1631,
      ['south'] = 1629
    },
    ['name'] = "般若一堂",
    ['npcs'] = { "澄心", "chengxinluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1631,
    ['links'] = {
      ['north'] = 1632,
      ['south'] = 1630
    },
    ['name'] = "般若二堂",
    ['npcs'] = { "澄意", "chengyiluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1632,
    ['links'] = {
      ['north'] = 1633,
      ['south'] = 1631
    },
    ['name'] = "般若三堂",
    ['npcs'] = { "澄思", "chengsiluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1633,
    ['links'] = {
      ['north'] = 1634,
      ['south'] = 1632
    },
    ['name'] = "般若四堂",
    ['npcs'] = { "澄识", "chengshiluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1634,
    ['links'] = {
      ['east'] = 1696,
      ['north'] = 1635,
      ['south'] = 1633
    },
    ['name'] = "般若五堂",
    ['npcs'] = { "玄难大师", "xuannandashi", "澄志", "chengzhiluohan", "小沙弥", "xiaoshami" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1635,
    ['links'] = {
      ['north'] = 1636,
      ['south'] = 1634
    },
    ['name'] = "般若六堂",
    ['npcs'] = { "澄信", "chengxinluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1636,
    ['links'] = {
      ['north'] = 1637,
      ['south'] = 1635
    },
    ['name'] = "般若七堂",
    ['npcs'] = { "澄灵", "chenglingluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1637,
    ['links'] = {
      ['north'] = 1638,
      ['south'] = 1636
    },
    ['name'] = "般若八堂",
    ['npcs'] = { "澄欲", "chengyuluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1638,
    ['links'] = {
      ['northup'] = 1639,
      ['south'] = 1637
    },
    ['name'] = "般若九堂",
    ['npcs'] = { "澄尚", "chengshangluohan" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1639,
    ['desc'] = "这里是禅房走廊。走廊南侧的房顶倚着南面的高墙，另一侧凌空架在几根细细的石柱上，倚在栏杆上，北望是一大片竹林，馨香满怀，竹影摇曳，诗意顿上心头，别有一番韵趣。",
    ['exits'] = { { "east", "north", "southdown" } },
    ['links'] = {
      ['east'] = 1697,
      ['north'] = 1640,
      ['southdown'] = 1638
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1640,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1647,
      ['north'] = 1641,
      ['south'] = 1639
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1641,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1646,
      ['north'] = 1644,
      ['south'] = 1640,
      ['west'] = 1642
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1642,
    ['desc'] = "不愧为中原佛法的总源，少林寺此处藏经之富，天下罕有其匹。这里都是密密麻麻，高及顶棚的书架，书架间仅有容身一人通行的空隙。几排大书架中间，间隔地放着数丈长的书桌。目光及处，你看到桌上放了几本佛经。",
    ['exits'] = { { "east", "up" } },
    ['links'] = {
      ['east'] = 1641,
      ['up'] = 1643
    },
    ['name'] = "藏经阁一楼",
    ['npcs'] = { "道一禅师", "daoyichanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1643,
    ['desc'] = "千余年来少林寺执中原武林之牛耳，自达摩老祖以下，历代人材辈出。其中有不少高僧遗著留存，汇集至今，终成名震天下的少林七十二绝艺。少林精华，尽集于此。二楼四面开窗，确保通风。中间排列着五排大书架。四周则陈列矮几，以供阅读。几位老僧手执经卷，正在闭目凝思。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1642
    },
    ['name'] = "藏经阁二楼",
    ['npcs'] = { "慧真尊者", "huizhenzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1644,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 1645,
      ['south'] = 1641
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1645,
    ['links'] = {
      ['south'] = 1646,
      ['west'] = 1644
    },
    ['name'] = "和尚院六部",
    ['npcs'] = { "慧洁尊者", "huijiezunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1646,
    ['links'] = {
      ['north'] = 1645,
      ['south'] = 1647,
      ['west'] = 1641
    },
    ['name'] = "和尚院五部",
    ['npcs'] = { "慧名尊者", "huimingzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1647,
    ['links'] = {
      ['east'] = 1648,
      ['north'] = 1646,
      ['south'] = 1697,
      ['west'] = 1640
    },
    ['name'] = "和尚院四部",
    ['npcs'] = { "慧虚尊者", "huixuzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1648,
    ['desc'] = "这里是少林寺的练武场。由无数块巨大的花岗岩石板铺就。上千年的踩踏已使得这些石板如同镜子般平整光滑。练武场中间竖立着不少木人和草靶。西边角上还有两个大沙坑，十来个僧人正在练习武艺。东西两面各有一长溜僧房。",
    ['exits'] = { { "east", "north", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 1658,
      ['north'] = 1654,
      ['northup'] = 1652,
      ['south'] = 1649,
      ['west'] = 1647
    },
    ['name'] = "练武场",
    ['npcs'] = { "木人", "muren", "道成禅师", "daochengchanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1649,
    ['desc'] = "这里的地上整整齐齐的排放着数十个黄布蒲团，北首有一个红木讲坛，讲坛上放着个竹制的木鱼。东西边各放着一对美轮美奂的大花瓶，上插檀香数枝，香烟缭绕，氤氲芬芳，室内一片祥和之气。看来这里是方丈对僧众讲经说法的地方。",
    ['exits'] = { { "east", "north", "south", "up", "west" } },
    ['links'] = {
      ['east'] = 1694,
      ['north'] = 1648,
      ['south'] = 1698,
      ['up'] = 1650,
      ['west'] = 1697
    },
    ['name'] = "方丈楼",
    ['npcs'] = { "知客僧", "zhikeseng" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1650,
    ['desc'] = "这里是方丈待客的地方，靠墙左右两侧摆著一溜太师椅。北面墙上挂了一付对联。墙角一几，放著几个茶壶。有个茶壶壶身上题了“碧螺春”三个篆字，壶嘴热气腾腾，似乎是刚沏的新茶。往北是方丈室。",
    ['exits'] = { { "down", "north" } },
    ['links'] = {
      ['down'] = 1649,
      ['kill qingle biqiu;north'] = 1651
    },
    ['name'] = "茶室",
    ['npcs'] = { "清乐比丘", "qinglebiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1651,
    ['links'] = {
      ['south'] = 1650
    },
    ['name'] = "方丈室",
    ['npcs'] = { "玄慈大师", "xuancidashi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1652,
    ['links'] = {
      ['north'] = 1654,
      ['southdown'] = 1648,
      ['up'] = 1653
    },
    ['name'] = "达摩院",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1653,
    ['links'] = {
      ['down'] = 1652
    },
    ['name'] = "达摩院二楼",
    ['npcs'] = { "小沙弥", "xiaoshami", "玄悲大师", "xuanbeidashi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1654,
    ['desc'] = "这是千佛殿前的一个广场。往北上了台阶就是供奉西天诸佛的千佛殿。往西是供奉地藏王菩萨的地藏殿，往东是供奉白衣观音大士的白衣殿。这里每年都有不少香客聚集举办水陆大法会。",
    ['exits'] = { { "east", "northup", "south", "southup", "west" } },
    ['links'] = {
      ['east'] = 1657,
      ['northup'] = 1656,
      ['south'] = 1648,
      ['southup'] = 1652,
      ['west'] = 1655
    },
    ['name'] = "广场",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1655,
    ['desc'] = "这是地藏殿。供奉地藏王菩萨。地藏王主宰阴间，手下自然有不少鬼兵鬼卒，罗列帐前。菩萨眉横煞气，手断阴阳。令人一见之下，顿觉心惊胆战，惶恐不已。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1654
    },
    ['name'] = "地藏殿",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1656,
    ['links'] = {
      ['kill qingguan biqiu;open door;north'] = 1789,
      ['southdown'] = 1654
    },
    ['name'] = "千佛殿",
    ['npcs'] = { "清观比丘", "qingguanbiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1657,
    ['links'] = {
      ['west'] = 1654
    },
    ['name'] = "白衣殿",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1658,
    ['links'] = {
      ['east'] = 1663,
      ['north'] = 1659,
      ['south'] = 1694,
      ['west'] = 1648
    },
    ['name'] = "和尚院一部",
    ['npcs'] = { "慧合尊者", "huihezunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1659,
    ['links'] = {
      ['east'] = 1662,
      ['north'] = 1660,
      ['south'] = 1658
    },
    ['name'] = "和尚院二部",
    ['npcs'] = { "慧修尊者", "huixiuzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1660,
    ['links'] = {
      ['east'] = 1661,
      ['south'] = 1659
    },
    ['name'] = "和尚院三部",
    ['npcs'] = { "慧色尊者", "huisezunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1661,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1662,
      ['west'] = 1660
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1662,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "east", "north", "south", "west" }, { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1661,
      ['open door;east'] = 1664,
      ['south'] = 1663,
      ['west'] = 1659
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1663,
    ['desc'] = "这是一条卵石铺成的小道，曲曲折折地通向前方。两边是密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1662,
      ['south'] = 1615,
      ['west'] = 1658
    },
    ['name'] = "竹林小道",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1664,
    ['desc'] = "少林寺的武器库可称天下第一，十八般兵器，这里可谓应有尽有。四面一望，令你顿感眼花缭乱。墙上砌了一个个小格子，每个都插满了各种各样的兵器。墙角一个健壮的僧人正乒乒乓乓地在打造一根禅杖。另一位灰衣僧人正在墙角拂拭一把戒刀。看到你进来，他缓缓起身，向你迎了过来。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1665,
      ['west'] = 1662
    },
    ['name'] = "武器库",
    ['npcs'] = { "道尘禅师", "daochenchanshi", "打铁僧", "datieseng" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1665,
    ['links'] = {
      ['north'] = 1666,
      ['south'] = 1664
    },
    ['name'] = "防具库",
    ['npcs'] = { "道相禅师", "daoxiangchanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1666,
    ['links'] = {
      ['south'] = 1665
    },
    ['name'] = "药品库",
    ['npcs'] = { "道象禅师", "daoxiangchanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1667,
    ['links'] = {
      ['kill huikong zunzhe;northup'] = 1627,
      ['south'] = 1668
    },
    ['name'] = "精进场",
    ['npcs'] = { "守寺僧兵", "sengbing", "慧空尊者", "huikongzunzhe" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1668,
    ['links'] = {
      ['north'] = 1667,
      ['northup'] = 1693,
      ['south'] = 1673,
      ['west'] = 1669
    },
    ['name'] = "勤修场",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1669,
    ['desc'] = "这里便是少林全寺寺僧用斋的地方。斋厅极大，足可容纳上千人同时进餐。从东到西一排排摆满了长长的餐桌和长凳，几位小和尚正来回忙碌着布置素斋。桌上摆了几盆豆腐，花生，青菜以及素鸭等美味素食。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1668,
      ['north'] = 1670
    },
    ['name'] = "斋厅",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1670,
    ['desc'] = "这里便是少林全寺寺僧用斋的地方。斋厅极大，足可容纳上千人同时进膳。从东到西一排排摆满了长长的餐桌和长凳，几位小和尚正来回忙碌着布置素斋。桌上摆了几盆豆腐，花生，青菜以及素鸭等美味素食。北面是个厨房。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1671,
      ['south'] = 1669
    },
    ['name'] = "斋厅",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1671,
    ['desc'] = "炊烟缭绕，蒸汽腾腾，香味扑鼻而来。靠墙是一排数丈长的灶台，支着十来口大锅，最大的一口饭锅上方竟有人从梁上悬空而下，手持木棍在搅拌。除了烧饭的僧人外，几位火工头陀忙着劈柴运薪，灶下炉火熊熊。一位中年僧人正来回催促着。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1672,
      ['south'] = 1670
    },
    ['name'] = "厨房",
    ['npcs'] = { "烧饭僧", "shaofanseng" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1672,
    ['links'] = {
      ['south'] = 1671
    },
    ['name'] = "厨房后院",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1673,
    ['desc'] = "过了天王殿，又有三道平行的青石台阶引正前方的一个大广场。台阶上刻的是诸天众佛，五百罗汉以及三千伽蓝的坐像。上了平台，正中方也有个丈许高的大香炉，香炉前的香台上，红烛高烧，香烟飘绕，几位香客正对大殿虔诚叩拜。左右各通向一个小院，两座高塔高耸天际。正前方就是大雄宝殿。",
    ['exits'] = { { "east", "north", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 1687,
      ['north'] = 1668,
      ['northup'] = 1686,
      ['south'] = 1683,
      ['west'] = 1674
    },
    ['name'] = "广场",
    ['npcs'] = { "进香客", "jingxiangke", "清善比丘", "qingshanbiqiu", "守寺僧兵", "sengbing" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1674,
    ['links'] = {
      ['east'] = 1673,
      ['enter'] = 1675
    },
    ['name'] = "鼓楼小院",
    ['npcs'] = { "守寺僧兵", "sengbing" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1675,
    ['links'] = {
      ['enter'] = 1682,
      ['out'] = 1674,
      ['up'] = 1676
    },
    ['name'] = "鼓楼一层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1676,
    ['desc'] = "每个楼层上都铺设了结实的木楼板，八角形的墙身上则开了四扇大窗。从窗孔看，墙体也是极为厚实。从这里往外眺望，可以看到围绕塔周的小园以及北边的竹林，随风飘来阵阵竹叶的清香。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 1675,
      ['up'] = 1677
    },
    ['name'] = "鼓楼二层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1677,
    ['links'] = {
      ['down'] = 1676,
      ['up'] = 1678
    },
    ['name'] = "鼓楼三层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1678,
    ['links'] = {
      ['down'] = 1677,
      ['up'] = 1679
    },
    ['name'] = "鼓楼四层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1679,
    ['links'] = {
      ['down'] = 1678,
      ['up'] = 1680
    },
    ['name'] = "鼓楼五层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1680,
    ['links'] = {
      ['down'] = 1679,
      ['up'] = 1681
    },
    ['name'] = "鼓楼六层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1681,
    ['links'] = {
      ['down'] = 1680
    },
    ['name'] = "鼓楼七层",
    ['npcs'] = { "清闻比丘", "qingwenbiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1682,
    ['links'] = {
      ['out'] = 1675
    },
    ['name'] = "藏经室",
    ['npcs'] = { "清闻比丘", "qingwenbiqiu" },
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1683,
    ['desc'] = "这里是少林寺的中殿天王殿。殿内香烟燎绕，幔角叮咚。香火比前殿要旺盛的多。正前方供着个大肚子，似乎永远都笑咪咪的弥勒佛。四大天王分列两旁，分执“风调雨顺”。两侧香桌上摆满了四季果蔬，弥勒的身后站立的是韦驮。只见他金盔金甲，年轻英俊，威风凛凛，双手合十，金刚杵横放腕上。左右两边各有一间偏殿。",
    ['exits'] = { { "east", "north", "southdown", "west" } },
    ['links'] = {
      ['east'] = 1685,
      ['north'] = 1673,
      ['southdown'] = 1699,
      ['west'] = 1684
    },
    ['name'] = "天王殿",
    ['npcs'] = { "道果禅师", "daoguochanshi", "进香客", "jingxiangke" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1684,
    ['desc'] = "这里是西侧殿。房间四周悬挂着达摩祖师、观音大士的画像，以及一些寺内元老的字画。地下散乱地放着许多蒲团，木鱼等。看来此处是本派弟子打坐修行之所。几位中年和尚手持数珠，正在喃喃念经。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1683
    },
    ['name'] = "西侧殿",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1685,
    ['desc'] = "这里是东侧殿。房间四周悬挂着达摩祖师、观音大士的画像，以及一些寺内元老的字画。地下散乱地放着许多蒲团，木鱼等。看来此处是本派弟子打坐修行之所。几位中年和尚手持数珠，正在喃喃念经。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1683
    },
    ['name'] = "东侧殿",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1686,
    ['desc'] = "这里是少林寺的大雄宝殿。正中供奉着如来三宝，左右各是文殊、普贤菩萨。一群青衣小和尚们正在佛像前的地上诵经。缕缕香烟与梵唱交错在一起，仰视佛祖拈花浅笑的面容，令人顿时生起几分脱俗之感。身边经常有一队队僧人鱼贯而入，看他们手持戒刀，似乎是巡寺的僧人。",
    ['exits'] = { { "southdown" } },
    ['links'] = {
      ['southdown'] = 1673
    },
    ['name'] = "大雄宝殿",
    ['npcs'] = { "进香客", "jingxiangke", "道正禅师", "daozhengchanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1687,
    ['links'] = {
      ['enter'] = 1688,
      ['west'] = 1673
    },
    ['name'] = "钟楼小院",
    ['npcs'] = { "守寺僧兵", "sengbing" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1688,
    ['links'] = {
      ['out'] = 1687,
      ['up'] = 1689
    },
    ['name'] = "钟楼一层",
    ['npcs'] = { "扫地僧", "saodiseng" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1689,
    ['desc'] = "每个楼层上都铺设了结实的木楼板，八角形的墙身上则开了四扇大窗。从窗孔看，墙体也是极为厚实。从这里往外眺望，可以看到围绕塔周的小园以及北边的竹林，随风飘来阵阵竹叶的清香。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 1688,
      ['up'] = 1690
    },
    ['name'] = "钟楼二层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1690,
    ['links'] = {
      ['down'] = 1689,
      ['up'] = 1691
    },
    ['name'] = "钟楼三层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1691,
    ['links'] = {
      ['down'] = 1690,
      ['up'] = 1692
    },
    ['name'] = "钟楼四层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1692,
    ['links'] = {
      ['down'] = 1691,
      ['up'] = 1957
    },
    ['name'] = "钟楼五层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1693,
    ['desc'] = "整个大殿门户紧闭，密不透风。即便是在白昼，也犹如黑夜一般，每隔几步的墙上，点燃着几枝牛油巨烛。下方摆着一排排烙铁、水牛皮鞭、穿孔竹板及狼牙棒等刑具。四周站满了手持兵刃的执法僧兵。他们正用冷酷的眼神打量着你，令你不禁浑身哆嗦起来。",
    ['exits'] = { { "southdown" } },
    ['links'] = {
      ['southdown'] = 1668
    },
    ['name'] = "戒律院",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1694,
    ['desc'] = "这里是禅房走廊。走廊南侧的房顶倚着南面的高墙，另一侧则与北边和尚院的屋顶相连。南面墙上挂了一付对联：“灵根孕育源流出，心性修持大道生”。往北通向和尚院。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1615,
      ['north'] = 1658,
      ['south'] = 1695,
      ['west'] = 1649
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1695,
    ['desc'] = "这里是少林寺的练武场。由无数块巨大的花岗岩石板铺就。上千年的踩踏已使得这些石板如同镜子般平整光滑。练武场中间竖立着不少草靶。十来个僧人正在练习武艺。西面有一长溜僧房。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1620,
      ['north'] = 1694,
      ['south'] = 1626,
      ['west'] = 1698
    },
    ['name'] = "练武场",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1696,
    ['desc'] = "这里是少林寺的练武场。由无数块巨大的花岗岩石板铺就。上千年的踩踏已使得这些石板如同镜子般平整光滑。练武场中间竖立着不少木人。十来个僧人正在练习武艺。东面有一长溜僧房。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1698,
      ['north'] = 1697,
      ['south'] = 1628,
      ['west'] = 1634
    },
    ['name'] = "练武场",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1697,
    ['desc'] = "这里是禅房走廊。走廊南侧的房顶倚着南面的高墙，另一侧则与北边和尚院的屋顶相连。南面墙上挂了一付对联：“悟彻菩提真妙理，断魔归本合元神”。往北通向和尚院。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1649,
      ['north'] = 1647,
      ['south'] = 1696,
      ['west'] = 1639
    },
    ['name'] = "走廊",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1698,
    ['desc'] = "这里是少林寺的练武场。由无数块巨大的花岗岩石板铺就。上千年的踩踏已使得这些石板如同镜子般平整光滑。西边角上还有两个大沙坑，十来个僧人正在练习武艺。东西两面各有一练武场。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1695,
      ['north'] = 1649,
      ['south'] = 1627,
      ['west'] = 1696
    },
    ['name'] = "练武场",
    ['npcs'] = { "道觉禅师", "daojuechanshi" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1699,
    ['desc'] = "穿过山门殿，面前三道平行的青石台阶通向前方的一个高台。台阶上精工镂刻着麒麟，玄龟，松鹤等瑞兽，形态逼真动人。高台正中方着个二人高的青铜大香炉，前面摆着个香台，几位香客正在虔诚谟拜。再往前就是天王殿。",
    ['exits'] = { { "east", "northup", "south", "west" } },
    ['links'] = {
      ['east'] = 1701,
      ['northup'] = 1683,
      ['south'] = 1702,
      ['west'] = 1700
    },
    ['name'] = "台阶",
    ['npcs'] = { "进香客", "jingxiangke" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1700,
    ['links'] = {
      ['east'] = 1699
    },
    ['name'] = "西碑林",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1701,
    ['links'] = {
      ['west'] = 1699
    },
    ['name'] = "东碑林",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1702,
    ['esc'] = 1552,
    ['links'] = {
      ['east'] = 1704,
      ['north'] = 1699,
      ['open gate;south'] = 1552,
      ['west'] = 1703
    },
    ['name'] = "山门殿",
    ['npcs'] = { "进香客", "jingxiangke", "守寺僧兵", "sengbing" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1703,
    ['desc'] = "这里是西侧殿。房间四周悬挂着达摩祖师、观音大士的画像，以及一些寺内元老的字画。地下散乱地放着许多蒲团，木鱼等。看来此处是本派弟子打坐修行之所。几位年轻僧人正肃容入定，看来已颇得禅宗三昧。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1702
    },
    ['name'] = "西侧殿",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1704,
    ['desc'] = "这里是东侧殿。房间四周悬挂着达摩祖师、观音大士的画像，以及一些寺内元老的字画。地下散乱地放着许多蒲团，木鱼等。看来此处是本派弟子打坐修行之所。几位年轻僧人正肃容入定，看来已颇得禅宗三昧。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1702
    },
    ['name'] = "东侧殿",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1705,
    ['desc'] = "这里是斧头帮的议事厅，几只灯笼高高的挂着，厅上排了五张檀木椅子，似乎是给帮中职位较高的人物准备的。大堂侧面有一块红松木所制的方板，上面写了不少东西。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1706
    },
    ['name'] = "大堂",
    ['npcs'] = { "程金斧", "chengjinfu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1706,
    ['links'] = {
      ['north'] = 1705,
      ['out'] = 1016
    },
    ['name'] = "内院",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1707,
    ['desc'] = "这是一座年久失修的破木桥，由几根树干捆扎而成。下面的河水早已结成坚冰。这里本是赫图阿拉城的护城河，现已废弃不用了。河岸北面是用黄土堆成的城墙，很多处都已坍塌。由此向北就是赫图阿拉城了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1474,
      ['south'] = 1545
    },
    ['name'] = "木桥",
    ['npcs'] = { "玉真子", "yuzhenzi" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1708,
    ['links'] = {
      ['north'] = 1709,
      ['yell boat;enter'] = 3037
    },
    ['name'] = "九江岸边",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1709,
    ['links'] = {
      ['north'] = 1710,
      ['south'] = 1708
    },
    ['name'] = "瓜埠",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1710,
    ['links'] = {
      ['northup'] = 1712,
      ['south'] = 1709,
      ['west'] = 1711
    },
    ['name'] = "明光",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1711,
    ['links'] = {
      ['east'] = 1710
    },
    ['name'] = "凤阳",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1712,
    ['desc'] = "沿途山路崎岖，越来越是难走。四周阴阴沉沉的，怪的吓人。这里山风不绝，吹得你混身不自在。只见东边是个树林，南面是回到明光的小路。",
    ['exits'] = { { "eastup", "southdown" } },
    ['links'] = {
      ['eastup'] = 1713,
      ['southdown'] = 1710
    },
    ['name'] = "山路",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1713,
    ['links'] = {
      ['southdown'] = 1714,
      ['westdown'] = 1712
    },
    ['name'] = "女山树林",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1714,
    ['desc'] = "沿途山路崎岖，越来越是难走。四周阴阴沉沉的，怪的吓人。只见北边是个树林，东边传来阵阵叫喝声，掌搁声，哭喊声，及惨叫声，一定是元兵在欺压汉人百姓吧。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 1715,
      ['northup'] = 1713
    },
    ['name'] = "山路",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1715,
    ['links'] = {
      ['kill menggu junguan;southeast'] = 1716,
      ['westup'] = 1714
    },
    ['name'] = "三岔路口",
    ['npcs'] = { "汉人通译", "hanrentongyi", "元兵", "yuanbing", "蒙古军官", "menggujunguan" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1716,
    ['links'] = {
      ['east'] = 1717,
      ['northwest'] = 1715
    },
    ['name'] = "女山湖畔",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1717,
    ['links'] = {
      ['follow hudie'] = 2937,
      ['west'] = 1716
    },
    ['name'] = "山壁",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1718,
    ['desc'] = "一股腥臭之气扑面而来。你抬头一看，顿时毛骨悚然，一条碗口粗细的巨蟒倒悬在树干上，张开大口，正要向你扑来！",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 389
    },
    ['name'] = "树上",
    ['npcs'] = { "巨蟒,jumang" },
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 1719,
    ['desc'] = "这是一条由大青条石铺成的小路，虽不能说是一尘不染，但也整整洁洁，看来经常有人打扫。东北面有一个小土丘，西面是一块草地，东面有一座树林。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1747,
      ['north'] = 1746,
      ['south'] = 1758,
      ['west'] = 1720
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1720,
    ['desc'] = "这是一块极普通的草地，地上只有一些寻常随处可见的小石子和小树枝。东面有一条小径，西面是茂密的树林，北面则是一座松柏林，松柏林中一条小路蜿蜒向北，不知所终。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1719,
      ['north'] = 1725,
      ['west'] = 1721
    },
    ['name'] = "草地",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1721,
    ['links'] = {
      ['east'] = 1720,
      ['north'] = 1724,
      ['west'] = 1722
    },
    ['name'] = "树丛",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1722,
    ['desc'] = "这是一个不大的港湾，里面已大大小小的停泊着六七艘船。另有一艘大船船尾高耸，形象华美，船身漆得金碧辉煌，象是新打造好的，但却远远停在一旁，不知作什么用。这里有几个哑巴水手忙来忙去，都不愿理你。",
    ['exits'] = { { "north", "east" } },
    ['links'] = {
      ['east'] = 1721,
      ['north'] = 1723
    },
    ['name'] = "港湾",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1723,
    ['links'] = {
      ['south'] = 1722
    },
    ['name'] = "石阵入口",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1724,
    ['desc'] = "树丛之后是一块光秃秃的石壁，四周无花无树，与其他地方形成强烈反差。石壁上有一个岩洞，岩洞里黑黝黝的，看不清楚到底有什么，但似乎有人影晃动。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1721
    },
    ['name'] = "石洞",
    ['npcs'] = { "周伯通", "zhoubotong" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1725,
    ['desc'] = "这座松柏林每株树木之间错落有致，枝条交互掩映，抬头望去，松针柏叶密密重重，遮云蔽日，但林中却光线充足，纤毫毕现。真不知是天然生就，还是妙手偶得。林中一条小径斗折蛇行，指向北方。东北面似乎有一排竹林。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 1720,
      ['west'] = 1726
    },
    ['name'] = "松柏林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1726,
    ['desc'] = "这座松柏林每株树木之间错落有致，枝条交互掩映，抬头望去，松针柏叶密密重重，遮云蔽日，但林中却光线充足，纤毫毕现。真不知是天然生就，还是妙手偶得。林中一条小径斗折蛇行，指向北方。东北面似乎有一排竹林。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 1725,
      ['north'] = 1727
    },
    ['name'] = "松柏林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1727,
    ['desc'] = "这座松柏林每株树木之间错落有致，枝条交互掩映，抬头望去，松针柏叶密密重重，遮云蔽日，但林中却光线充足，纤毫毕现。真不知是天然生就，还是妙手偶得。林中一条小径斗折蛇行，指向北方。东北面似乎有一排竹林。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1728,
      ['south'] = 1726
    },
    ['name'] = "松柏林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1728,
    ['links'] = {
      ['northeast'] = 1729,
      ['south'] = 1727
    },
    ['name'] = "涵碧峰",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1729,
    ['links'] = {
      ['east'] = 1742,
      ['north'] = 1730,
      ['southwest'] = 1728
    },
    ['name'] = "碧波池",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1730,
    ['links'] = {
      ['ask sha gu about 玩;agree;enter'] = 1733,
      ['south'] = 1729,
      ['west'] = 1731
    },
    ['name'] = "精舍",
    ['npcs'] = { "傻姑", "shagu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1731,
    ['links'] = {
      ['east'] = 1730,
      ['west'] = 1732
    },
    ['name'] = "桃林",
    ['npcs'] = { "桃树", "taoshu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1732,
    ['links'] = {
      ['east'] = 1731,
      ['push left;push left;push left;push right;push right;push right;push front;enter'] = 1756
    },
    ['name'] = "香冢",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1733,
    ['links'] = {
      ['north'] = 1738,
      ['out'] = 1730,
      ['west'] = 1734
    },
    ['name'] = "水龙轩",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1734,
    ['desc'] = "这是一道长长的由翠绿青竹搭成的走廊，周围种满翠竹，凤尾森森，龙吟细细，令人精神为之一振。不知什麽地方飘来阵阵药香，似乎有一个药房，左面有一间厢房，右面是水龙轩，北面是桃花弟子休息室。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1733,
      ['north'] = 1737,
      ['south'] = 1736,
      ['west'] = 1735
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1735,
    ['links'] = {
      ['east'] = 1734
    },
    ['name'] = "黄药师居处",
    ['npcs'] = { "黄药师", "huangyaoshi" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1736,
    ['desc'] = "这里是黄药师储藏平日炼制药材的地方，桃花岛弟子也经常到这里来取用一些自己合用的药物。散发出阵阵沁人心肺花香的就是桃花岛名闻天下的九花玉露丸，气味刺鼻的则是解毒灵药田七鲨胆散，颜色猩红如血的是疗伤圣药无常丹。北面是一道长廊。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1734
    },
    ['name'] = "药房",
    ['npcs'] = { "武眠风", "wumianfeng" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1737,
    ['desc'] = "这是桃花岛弟子的休息室。几张木床整整齐齐的排列于屋角，茶几花瓶中插着几枝疏密相间的新开桃花，散发出阵阵花香。地下纤尘不染，看来是常常打扫。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1734
    },
    ['name'] = "休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1738,
    ['desc'] = "这是一道长长的由翠绿青竹搭成的走廊，周围种满翠竹，凤尾森森，龙吟细细，令人精神为之一振。前面不知什麽地方飘来一股香气，你不由得有点饿了，左右两面分别是桃花岛弟子的练功房，南面是水龙轩。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1741,
      ['north'] = 1740,
      ['south'] = 1733,
      ['west'] = 1739
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1739,
    ['desc'] = "这是一个小厅堂，摆设简单却高雅。厅堂西半部散放着几个蒲团，桃花弟子多在此互相研讨剑术。东半部地上则绘着伏羲六十四卦的方位卦象，大概是修习奇门遁甲所用。书架上有一些经书。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1738
    },
    ['name'] = "偏厅",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1740,
    ['desc'] = "这里常年有几个哑仆在烹调食物，等候传唤。对待这些下人大可不用客气，只管直接命令他们取(serve)食物就可以了。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1738
    },
    ['name'] = "厨房",
    ['npcs'] = { "哑仆", "yapu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1741,
    ['desc'] = "这是一个小厅堂，摆设简单却高雅。厅堂东半部散放着几个蒲团，桃花弟子多在此互相研讨剑术。西半部地上则绘着伏羲六十四卦的方位卦象，大概是修习奇门遁甲所用。书架上有一些经书。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1738
    },
    ['name'] = "偏厅",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1742,
    ['links'] = {
      ['fly ting'] = 3104,
      ['south'] = 1743,
      ['west'] = 1729
    },
    ['name'] = "听鱼石",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1743,
    ['desc'] = "竹林全是由绿色方竹构成，林内有座竹枝搭成的凉亭，亭上横额写着“积翠亭”三字。亭中竹几竹椅全是多年之物，用得润了，现出淡淡黄光。竹亭之侧并肩生着两棵大树，枝干虬盘，只怕已是数百年的古树。苍桦翠竹，清幽无比。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1742,
      ['west'] = 1744
    },
    ['name'] = "绿竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1744,
    ['desc'] = "竹林全是由绿色方竹构成，林内有座竹枝搭成的凉亭，亭上横额写着“积翠亭”三字。亭中竹几竹椅全是多年之物，用得润了，现出淡淡黄光。竹亭之侧并肩生着两棵大树，枝干虬盘，只怕已是数百年的古树。苍桦翠竹，清幽无比。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 1743,
      ['south'] = 1745
    },
    ['name'] = "绿竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1745,
    ['desc'] = "竹林全是由绿色方竹构成，林内有座竹枝搭成的凉亭，亭上横额写着“积翠亭”三字。亭中竹几竹椅全是多年之物，用得润了，现出淡淡黄光。竹亭之侧并肩生着两棵大树，枝干虬盘，只怕已是数百年的古树。苍桦翠竹，清幽无比。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1744,
      ['south'] = 1746
    },
    ['name'] = "绿竹林",
    ['npcs'] = { "哑仆", "yapu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1746,
    ['links'] = {
      ['north'] = 1745,
      ['south'] = 1719
    },
    ['name'] = "小土丘",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1747,
    ['desc'] = "这是一片普通树林，与岛上一入就迷失方向的桃林不大一样。林中一条小路横贯东西。东北面地势越来越高，似乎有座山峰；往东走树林愈现茂密，看来不太好走。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1748,
      ['west'] = 1719
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1748,
    ['desc'] = "这是一片普通树林，与岛上一入就迷失方向的桃林不大一样。林中一条小路横贯东西。东北面地势越来越高，似乎有座山峰；往东走树林愈现茂密，看来不太好走。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1749,
      ['west'] = 1747
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1749,
    ['links'] = {
      ['east'] = 1754,
      ['north'] = 1750,
      ['west'] = 1748
    },
    ['name'] = "刺藤树丛",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1750,
    ['desc'] = "这是一条平缓的山路，你慢慢向上行去，山路两旁种植着松柏桦之类的高大乔木，间杂以各种罕见药草，如灵芝、首乌之类。越往上行，山路越见陡峭，但幸好还不算太难走。",
    ['exits'] = { { "northup", "south" } },
    ['links'] = {
      ['northup'] = 1751,
      ['south'] = 1749
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1751,
    ['desc'] = "山路走到这里已非常陡峭，山路也东弯西曲，盘旋往复，好不怪异，每走几步都要费不少力气。抬头望去，上面已是峰顶。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 1752,
      ['southdown'] = 1750
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1752,
    ['links'] = {
      ['enter'] = 1753,
      ['southdown'] = 1751
    },
    ['name'] = "弹指峰",
    ['npcs'] = { "桃树", "taoshu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1753,
    ['links'] = {
      ['out'] = 1752
    },
    ['name'] = "清音洞",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1754,
    ['links'] = {
      ['northup'] = 1755,
      ['west'] = 1749
    },
    ['name'] = "海滨",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1755,
    ['links'] = {
      ['southdown'] = 1754
    },
    ['name'] = "观潮台",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1756,
    ['desc'] = "这是一条石砌的甬道，直通向黄药师夫人冯氏灵柩所在之处。甬道两侧每隔约莫五六步就有一盏盛满清油的绿玉灯静静燃烧。甬道中光线十分昏暗，但勉强也可见物。甬道尽头有一扇石门(men)，门边嵌着一块铁板(tieban)。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1732,
      ['press 谦'] = 1757
    },
    ['name'] = "地道",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1757,
    ['links'] = {
      ['out'] = 1756
    },
    ['name'] = "墓室",
    ['npcs'] = { "白玉棺", "coffin" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1758,
    ['desc'] = "这里就是名震江湖的桃花岛了。你放眼望去，除了海天交际处几点海鸥的影子若隐若现，四周见不到一个人影，不由得心里一阵发慌。北面是一片灿若云霞的桃林，繁花似锦，五色缤纷，但静悄悄的，似乎透着古怪。桃林前立了一块石碑(shibei)，上面似乎有些字迹，旁边有一块大石(stone)。",
    ['exits'] = { { "north" }, { "north", "enter" } },
    ['links'] = {
      ['north'] = 1759,
      ['yell chuan;enter'] = 3032
    },
    ['name'] = "海滩",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1759,
    ['links'] = {
      ['time'] = 1719
    },
    ['name'] = "桃花林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 1760,
    ['links'] = {
      ['north'] = 1761,
      ['yell chuan;enter'] = 3033
    },
    ['name'] = "岛屿",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1761,
    ['desc'] = "这是一条断断续续的碎石小路，两旁长满了大片的稻草(straw)。往西南边望去似乎有一个小山壁。南边可以通向海岸，东边则是一条山路。",
    ['exits'] = { { "east", "south", "southwest" } },
    ['links'] = {
      ['east'] = 1764,
      ['south'] = 1760,
      ['southwest'] = 1762
    },
    ['name'] = "小路",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1762,
    ['links'] = {
      ['enter'] = 1763,
      ['northeast'] = 1761
    },
    ['name'] = "山洞口",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1763,
    ['desc'] = "这是山间的一个小山洞，洞壁是光滑的天然花岗岩。山洞的四周有几条形状特别的钟乳石从上往下垂立着。沿着山壁走到山洞的深处，里面是异常幽暗的，令人伸手不见五指。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1762
    },
    ['name'] = "山洞",
    ['npcs'] = { "蜈蚣", "wugong" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1764,
    ['desc'] = "这里是岛屿近海处，四周树木葱翠，花开遍地。前面是一片山崖，西边似有一条小路通向海岸，东面能隐隐看见几座山峰。",
    ['exits'] = { { "east", "up", "west" } },
    ['links'] = {
      ['east'] = 1766,
      ['up'] = 1765,
      ['west'] = 1761
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1765,
    ['desc'] = "这里一块大山石凸起，形成一片悬崖，崖下面是大海，悬崖四周长满花草树木，崖边有些许青苔，远远望去，看见群山起伏，甚是雄壮。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1764
    },
    ['name'] = "山崖",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1766,
    ['desc'] = "这里是一条山路，四周群山耸立，两旁长满树木和花草，路旁有一块形状独特的巨岩(rock)。在不远处有一座山冈，远远似乎可以望见有炊烟。",
    ['exits'] = { { "northdown", "west" } },
    ['links'] = {
      ['northdown'] = 1767,
      ['west'] = 1764
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1767,
    ['desc'] = "这里的山势略微平坦，形成群山中的一片山岗，四周长满树木和花草。在西面不远处能看见一座民房，似乎有人居住。东边一条山路延伸而来，从这里往上走，能到达山岗之颠。",
    ['exits'] = { { "east", "southup", "up", "west" } },
    ['links'] = {
      ['east'] = 1780,
      ['southup'] = 1766,
      ['up'] = 1777,
      ['west'] = 1768
    },
    ['name'] = "山岗",
    ['npcs'] = { "绵羊", "sheep" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1768,
    ['desc'] = "这里是灵蛇岛的一处小池(pool)，池中鱼儿悠闲地游着，池底有几枚铜钱。往西边望去有一座朴素的小屋。东边却是一座山岗。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1767,
      ['west'] = 1769
    },
    ['name'] = "水池",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1769,
    ['desc'] = "这里是孤岛群山中的一座民房，石砌而成，上盖砖瓦，四周花草盛开，娇艳动人，似乎有人精心照料。房前有一院子，四周用篱笆围住，院中有些饲养的鸡鸭，顿时给整个孤岛带来勃勃生机。",
    ['exits'] = { { "east", "enter", "west" } },
    ['links'] = {
      ['east'] = 1768,
      ['enter'] = 1772,
      ['west'] = 1770
    },
    ['name'] = "前院",
    ['npcs'] = { "鸭子", "duck" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1770,
    ['desc'] = "这是一条弯弯曲曲小径，两旁长满了各式各样的杂草。从西面吹来了阵阵清凉的海风，隐约还可以听见海浪的声音。往斜坡的走下去，是通向灵蛇岛西岸的海滩。东边不远的地方可以看见一栋简朴的民房。",
    ['exits'] = { { "east", "westdown" } },
    ['links'] = {
      ['east'] = 1769,
      ['westdown'] = 1771
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1771,
    ['desc'] = "一片金黄色的沙滩。这里风平浪静，景色怡人。沙滩上有几个色泽亮丽光彩的小贝壳。东边似乎有条弯曲的小径往山坡走上去灵蛇岛的山上。",
    ['exits'] = { { "eastup" } },
    ['links'] = {
      ['eastup'] = 1770
    },
    ['name'] = "海滩",
    ['npcs'] = { "海龟", "turtle" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1772,
    ['desc'] = "大厅内布置素雅，简单但不失讲究，门口处有一屏风，上画花鸟山水。厅中间摆放一小木桌，桌旁设两张小木椅，桌上摆着一些古玩。厅左通卧室，厅右连厨房，好一个桃源居所。",
    ['exits'] = { { "east", "north", "out", "west" } },
    ['links'] = {
      ['east'] = 1776,
      ['north'] = 1774,
      ['out'] = 1769,
      ['west'] = 1773
    },
    ['name'] = "大厅",
    ['npcs'] = { "殷离", "yinli", "金花婆婆", "jinhuapopo" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1773,
    ['desc'] = "这是一间女子卧室，布置非常精致，四面墙上贴着画纸，两张小床摆在墙角，靠近窗户的地方放了一张梳妆台(dresser)，香木所制，台上有一面铜镜(mirror)。一阵清香扑鼻，滋味陶醉。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1772
    },
    ['name'] = "卧室",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1774,
    ['desc'] = "石子路旁有许多花草，一棵梅树(tree)孤立一旁。一丛丛花束点缀着蓝天。梅树下摆着一张小桌(table)，桌上摆了壶茶和一张棋盘(chess)，散落的棋子似乎诉说些什么。凉风吹过，却不甚寒冷。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1775,
      ['south'] = 1772
    },
    ['name'] = "花园",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1775,
    ['desc'] = "屋后一块小空地环境颇为清雅，周围种了一些高大的树木。枝头上传来悦耳的鸟啼声，地上还有许多飘零的落叶。南边隐隐传来的花香，那是一座花园。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1774
    },
    ['name'] = "后院",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1776,
    ['desc'] = "这件厨房甚小，只有厨灶(stove)和有一张小桌子(table)，上面除了摆放些厨具外别无它物。墙角边有一箩筐，里面装满了新鲜的水果和蔬菜。厨灶上正烧着锅子(pot)，一阵异香由锅内传来，不知道在烧着什么好东西。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1772
    },
    ['name'] = "厨房",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1777,
    ['links'] = {
      ['down'] = 1767,
      ['north'] = 1778
    },
    ['name'] = "山岗之巅",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1778,
    ['links'] = {
      ['enter'] = 1779,
      ['south'] = 1777
    },
    ['name'] = "山顶",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1779,
    ['desc'] = "这是一所简陋的茅屋，角落处只有一张床。夜晚时茅屋里面是黑沉沉的，并无灯火。茅屋的墙上挂着首情诗(poem)，还有一些些陈旧的工具(tools)，窗外可以看见山腰底下的海岸。北风刮起时，窗外传来一阵阵海浪撞击拍打岸石之声。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1778
    },
    ['name'] = "茅屋",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1780,
    ['desc'] = "这是一片茂密的树林，微弱的阳光从树缝中探出。草地上长了许多菇类植物及奇形怪状地杂草。北边隐隐约约传来流水声，西边是座山岗。",
    ['exits'] = { { "eastup", "northup", "west" } },
    ['links'] = {
      ['eastup'] = 1786,
      ['northup'] = 1781,
      ['west'] = 1767
    },
    ['name'] = "树林",
    ['npcs'] = { "野兔", "yetu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1781,
    ['links'] = {
      ['east'] = 1783,
      ['northwest'] = 1782,
      ['southdown'] = 1780
    },
    ['name'] = "小溪",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1782,
    ['desc'] = "这里是一片茂密的竹林，枝叶密密重重，阳光都被遮蔽了起来，竹林里的景色显得非常幽静。东南边有条小径，往前走去可以听见潺潺溪水声。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 1781
    },
    ['name'] = "竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1783,
    ['links'] = {
      ['eastdown'] = 1784,
      ['west'] = 1781
    },
    ['name'] = "瀑布",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1784,
    ['links'] = {
      ['eastdown'] = 1785,
      ['westup'] = 1783
    },
    ['name'] = "溪边",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1785,
    ['desc'] = "这里是灵蛇岛的东岸。由西向东流来的河水由此处灌入了大海(sea)。岸边的水声轰声震天，只见愤怒的海浪无情地拍打着岸边的大石(rock)。往西边去是一条小溪。",
    ['exits'] = { { "westup" } },
    ['links'] = {
      ['westup'] = 1784
    },
    ['name'] = "海岸",
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1786,
    ['desc'] = "这里是灵蛇岛高山上的密林，四处是茂密的树丛和参天的古树。幽暗的树底下，长了许多怪异的无名植物。密林里经常会有野兽出没。往西面斜坡走下去，是密林的出口。",
    ['exits'] = { { "westdown" } },
    ['links'] = {
      ['westdown'] = 1780
    },
    ['name'] = "密林",
    ['npcs'] = { "白花蛇", "snake" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海灵蛇岛"
  },
{
    ['room_id'] = 1787,
    ['links'] = {
      ['out'] = 1788
    },
    ['name'] = "蒙古包",
    ['npcs'] = { "蒙古兵", "menggubing", "金轮法王", "jinlunfawang" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1788,
    ['desc'] = "一望无际的大草原上，成群的牛羊。前面是一个大於一般蒙古包五六倍的庞然巨物，由十六根大柱子撑起来的大帐棚。",
    ['exits'] = { { "enter", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 3013,
      ['enter'] = 1787,
      ['south'] = 3013,
      ['west'] = 3013
    },
    ['name'] = "蒙古大草原",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1789,
    ['desc'] = "这是一片密密的竹林。这里人迹罕至，惟闻足底叩击路面，有僧敲木鱼声；微风吹拂竹叶，又如簌簌禅唱。令人尘心为之一涤，真是绝佳的禅修所在。",
    ['exits'] = { { "south", "southeast", "northeast", "northwest", "southwest" }, { "southeast", "northeast", "northwest", "southwest" } },
    ['links'] = {
      ['open door;south'] = 1656,
      ['southwest;southeast;north;south;west;east;west;east;east;south;west;north;northwest;north'] = 1790
    },
    ['name'] = "竹林",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1790,
    ['links'] = {
      ['out'] = 1789
    },
    ['name'] = "达摩洞",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1791,
    ['links'] = {
      ['out'] = 1792
    },
    ['name'] = "金刚伏魔圈",
    ['npcs'] = { "渡难", "dunan", "渡厄", "due", "渡劫", "dujie" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1792,
    ['esc'] = 3072,
    ['links'] = {
      ['enter'] = 1791,
      ['southdown'] = 3072
    },
    ['name'] = "青云坪",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1793,
    ['desc'] = "这里是少林寺前的广场，整个广场由大块的青石铺成，极为平坦。但因年代久远，都有些破损。丛丛小草从石板的缝隙中长了出来。广场周围都是密密的松树林，四角上各放了几块石碑，字迹都甚为模糊。边上立了块木牌(mupai)，寺前三三两两的站着几个僧人。",
    ['esc'] = 1552,
    ['exits'] = { { "east", "southdown", "west" } },
    ['links'] = {
      ['east'] = 1795,
      ['west'] = 1552
    },
    ['name'] = "广场",
    ['npcs'] = { "清无比丘", "qingwubiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1794,
    ['desc'] = "这里是少林寺前的广场，整个广场由大块的青石铺成，极为平坦。但因年代久远，都有些破损。丛丛小草从石板的缝隙中长了出来。广场周围都是密密的松树林，四角上各放了几块石碑，字迹都甚为模糊。边上立了块木牌(mupai)，寺前三三两两的站著几个僧人。",
    ['esc'] = 1552,
    ['exits'] = { { "east", "southdown", "west" } },
    ['links'] = {
      ['east'] = 1552
    },
    ['name'] = "广场",
    ['npcs'] = { "清为比丘", "qingweibiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1795,
    ['desc'] = "这是一片松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。",
    ['esc'] = 3065,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3074,
      ['north'] = 3074,
      ['south'] = 1551,
      ['west'] = 3065
    },
    ['name'] = "松树林",
    ['npcs'] = { "黄金", "gold" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1796,
    ['desc'] = "此处地势与大漠的其余地方截然不同，遍地黄沙中混着粗大石砾，丘壑处处，乱岩嶙嶙，十分的崎岖难行。一眼望去，山道竟有十数条之多，不知哪一条才是正路。",
    ['exits'] = { { "east", "northwest", "southwest", "west" } },
    ['links'] = {
      ['east'] = 2010,
      ['northwest'] = 3005,
      ['southwest'] = 3005,
      ['west'] = 3005
    },
    ['name'] = "乱石岔路",
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 1797,
    ['desc'] = "这是白驼山庄的前院。院墙白砖黑瓦，墙上刻着连绵不绝的蛇形曲纹，偌大的山庄透着一股诡谲的感觉。西边是白驼山庄的大厅，南北两边各有一条小径绕往重重屋宇之後，东边下山去就是山门。院中有一块白玉石雕成的的石碑。",
    ['exits'] = { { "eastdown", "north", "south", "west" } },
    ['links'] = {
      ['eastdown'] = 1811,
      ['north'] = 1809,
      ['south'] = 1806,
      ['west'] = 1798
    },
    ['name'] = "前院",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1798,
    ['desc'] = "这里是白驼山庄的大厅，器具陈设颇为考究，数名白衣女子手持红纱宫灯站在两旁，厅中一队白衣舞女奏乐起舞，姿态妖娆，以娱视听。南北各有一道拱门通往走廊，西边摆着一面屏风，上面绘着一祗雪白的骆驼，後面的回廊可至灵蛇阁。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1797,
      ['north'] = 1807,
      ['south'] = 1802,
      ['west'] = 1799
    },
    ['name'] = "大厅",
    ['npcs'] = { "白衣舞姬", "baiyiwuji", "baiyiwuji", "辛遗", "xinyi" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1799,
    ['desc'] = "一条白砖砌墙的长廊，一直往西边延伸过去。这里隐隐可以听到东边传来阵阵歌舞声，西边却是一片寂静。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1798,
      ['west'] = 1800
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1800,
    ['desc'] = "一条白砖砌墙的长廊，四下寂静无声，气氛有些可怕。西边尽头是一道黑沉沉的铁门，後面是庄主所居的灵蛇阁。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1799,
      ['west'] = 1801
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1801,
    ['exits'] = { { "east" }, { "east", "down" } },
    ['links'] = {
      ['east'] = 1800,
      ['kill ouyang feng;open door;down'] = 2041
    },
    ['name'] = "灵蛇阁",
    ['npcs'] = { "毒蛇", "snake", "欧阳锋", "ouyangfeng" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1802,
    ['desc'] = "一条白砖砌墙的长廊，北边的拱门通往大厅，西边一道木门，後头是白驼山庄众武师所住的房间。西南边另有一扇小门，那是家丁、婢女等下人们休息的所在。东南边的走廊飘来阵阵香味，是白驼山庄的厨房。",
    ['exits'] = { { "north", "southeast", "southwest", "west" } },
    ['links'] = {
      ['north'] = 1798,
      ['southeast'] = 1805,
      ['southwest'] = 1804,
      ['west'] = 1803
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1803,
    ['links'] = {
      ['east'] = 1802
    },
    ['name'] = "武师睡房",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1804,
    ['desc'] = "这是一间摆设简单的房间，白驼山庄中的家丁、婢女等下人都在这里休息。地上铺着十几张床铺，因为是自己睡觉的地方，所以家丁、婢女们也都打扫得挺干净。",
    ['exits'] = { { "northeast" } },
    ['links'] = {
      ['northeast'] = 1802
    },
    ['name'] = "休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1805,
    ['desc'] = "这是白驼山庄的厨房，里面有一个大灶和一口水缸，白驼山庄的武师、家丁、婢女们可以在这儿喝水(drink) 。厨房里几个婢女正在整治饭菜，祗要庄主、少主一有吩咐(serve)，便有美酒佳肴上桌。",
    ['exits'] = { { "northeast", "northwest" } },
    ['links'] = {
      ['northeast'] = 1806,
      ['northwest'] = 1802
    },
    ['name'] = "厨房",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1806,
    ['desc'] = "一条满地沙石的小径，北边通往山庄的前院，西南边有一间小屋，窗口飘来阵阵酒菜香气。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 1797,
      ['southwest'] = 1805
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1807,
    ['desc'] = "一条白砖砌墙的长廊，南边的拱门通往大厅，西北边是少主的卧房，门前垂着绣花软帘，楹柱雕饰华丽，里面不时传出少女的娇笑声。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 1808,
      ['south'] = 1798
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1808,
    ['links'] = {
      ['southeast'] = 1807
    },
    ['name'] = "少主睡房",
    ['npcs'] = { "侍姬", "shiji" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1809,
    ['desc'] = "一条幽深的小径，北面传出「嘶嘶」的声响。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1810,
      ['south'] = 1797
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1810,
    ['links'] = {
      ['south'] = 1809
    },
    ['name'] = "蛇舍",
    ['npcs'] = { "毒蛇", "snake" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1811,
    ['links'] = {
      ['east'] = 1816,
      ['kill jiading;westup'] = 1797,
      ['northwest'] = 1812
    },
    ['name'] = "白驼山山门",
    ['npcs'] = { "尹克西", "yinkexi" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1812,
    ['desc'] = "这是条偏僻的小径，蜿蜒地绕入白驼山，四周悄然无声。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north'] = 1813,
      ['southeast'] = 1811
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1813,
    ['desc'] = "这是条偏僻的小径，蜿蜒地绕入白驼山，四周悄然无声。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 1814,
      ['south'] = 1812
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1814,
    ['desc'] = "这是条偏僻的小径，蜿蜒地绕入白驼山，四周悄然无声。遥望北方，是一座深邃的山谷，气氛阴森，那就是白驼山的蛇谷。东边的岔路通往白驼山庄的蛇场。",
    ['exits'] = { { "east", "north", "southeast" } },
    ['links'] = {
      ['east'] = 1815,
      ['north'] = 2919,
      ['southeast'] = 1813
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1815,
    ['links'] = {
      ['west'] = 1814
    },
    ['name'] = "蛇场",
    ['npcs'] = { "蛇奴", "shenu" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1816,
    ['desc'] = "这里是胡杨林西面的一条小路。西面通往白驼山。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1817,
      ['west'] = 1811
    },
    ['name'] = "小路",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1817,
    ['desc'] = "道路两边疏疏落落地生长着一片胡杨木，往东越渐茂盛，西去路上渐渐荒凉，远远可见两座白沙堆积成的山丘。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1818,
      ['west'] = 1816
    },
    ['name'] = "胡杨林",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1818,
    ['desc'] = "道路两边生长着大片茂密的胡杨木(tree)，巍巍然顶天立地，构成一幅美景。大道在此分岔，东行逐渐接近沙漠，南边仍是一片胡杨林，西去隐隐可见两座白沙堆积成的山丘。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1825,
      ['south'] = 1819,
      ['west'] = 1817
    },
    ['name'] = "胡杨林",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1819,
    ['desc'] = "道路两边疏疏落落地生长着一片胡杨木，往北越渐茂盛，南方的就是西域大城疏勒。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1818,
      ['south'] = 1820
    },
    ['name'] = "胡杨林",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1820,
    ['links'] = {
      ['north'] = 1819,
      ['northeast'] = 1822,
      ['south'] = 1828,
      ['west'] = 1821
    },
    ['name'] = "疏勒",
    ['npcs'] = { "小克孜", "xiaokezi" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1821,
    ['links'] = {
      ['east'] = 1820
    },
    ['name'] = "艾提朵尔清真寺",
    ['npcs'] = { "穆斯林", "moslem" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1822,
    ['links'] = {
      ['east'] = 1824,
      ['southwest'] = 1820,
      ['west'] = 1823
    },
    ['name'] = "大巴扎",
    ['npcs'] = { "小克孜", "xiaokezi", "阿密特", "amite" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1823,
    ['links'] = {
      ['east'] = 1822
    },
    ['name'] = "巴扎西侧",
    ['npcs'] = { "再尔格尔", "zaierger" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1824,
    ['links'] = {
      ['west'] = 1822
    },
    ['name'] = "巴扎东侧",
    ['npcs'] = { "爱西翰", "aixihan" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1825,
    ['desc'] = "塔里木河岸及沙漠边缘地带，生长着大片茂密的胡杨木(tree)，巍巍然顶天立地，构成一幅美景。一条渺无人烟的道路笔直通往东西两侧。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1826,
      ['west'] = 1818
    },
    ['name'] = "胡杨林",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1826,
    ['desc'] = "塔里木河岸及沙漠边缘地带，生长着大片茂密的胡杨木(tree)，巍巍然顶天立地，构成一幅美景。一条渺无人烟的道路笔直通往东西两侧。",
    ['esc'] = 1825,
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2990,
      ['west'] = 1825
    },
    ['name'] = "胡杨林",
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 1827,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1827,
      ['go1327'] = 1327,
      ['north'] = 2990,
      ['south'] = 2989,
      ['west'] = 2988
    },
    ['name'] = "大沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1828,
    ['desc'] = "这是一大片青草平原，无边无际的延伸出去，与天相接，草地上几百只白羊在奔跑吃草。草原西端一座高山参天而起，耸入云霄，从山腰起全是皑皑白雪，山腰以下却生满苍翠树木。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2984,
      ['north'] = 1820,
      ['south'] = 1828,
      ['west'] = 2986
    },
    ['name'] = "大草原",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1829,
    ['desc'] = "这是一大片青草平原，无边无际的延伸出去，与天相接，草地上几百只白羊在奔跑吃草。草原西端一座高山参天而起，耸入云霄，从山腰起全是皑皑白雪，山腰以下却生满苍翠树木。东南边一片参天青松，茂密繁盛。",
    ['exits'] = { { "east", "north", "south", "southeast", "west" } },
    ['links'] = {
      ['east'] = 2984,
      ['north'] = 2986,
      ['south'] = 1828,
      ['southeast'] = 1830,
      ['west'] = 1828
    },
    ['name'] = "大草原",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1830,
    ['links'] = {
      ['east'] = 1831,
      ['northwest'] = 1829
    },
    ['name'] = "大湖",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1831,
    ['links'] = {
      ['east'] = 1832,
      ['west'] = 1830
    },
    ['name'] = "山麓小溪",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1832,
    ['desc'] = "这里青草较北边为多，是沙漠中的一处山麓绿洲，祗听得淙淙水声，一条小溪水清见底，溪水中无数小块碎冰互相撞击，发出清脆声音，叮叮咚咚，宛如仙乐。冰块闪耀之中，忽见夹杂有花瓣飘流，溪水芳香，当是上游有花之故。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 1833,
      ['west'] = 1831
    },
    ['name'] = "绿洲",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1833,
    ['links'] = {
      ['north'] = 1827,
      ['south'] = 1832
    },
    ['name'] = "沙丘",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1834,
    ['desc'] = "这是最宽敞一间石窟，里面各种塑像、浮雕众多，其中多以真人为模，莫不栩栩如生。宁静温和的佛、丰满健美的菩萨、仪态威武的天王、壮健有力的武士，衬着瑰丽的壁画和典雅的建筑，互相依存、互相辉映，成为动静和谐统一的整体，展示了无穷深远的意境。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1835
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1835,
    ['desc'] = "这是一条长长的甬道，两壁上满是彩塑：千佛、飞天、乐妓、建筑物、花饰。",
    ['exits'] = { { "down", "east", "west" } },
    ['links'] = {
      ['down'] = 1836,
      ['east'] = 1834,
      ['west'] = 1852
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1836,
    ['desc'] = "这是用来贯穿众石窟的通道，两面石壁上刻有各式浮雕和凹凸笔法的彩图。",
    ['exits'] = { { "down", "east", "up", "west" } },
    ['links'] = {
      ['down'] = 1839,
      ['east'] = 1838,
      ['up'] = 1835,
      ['west'] = 1837
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1837,
    ['desc'] = "这里是一处宋初所凿的洞窟，内中壁画是用典形中国写生手笔所绘的道教法绘天官像，用色清淡、着笔传神，人物造形丰满。侧壁上则是一幅彩色凹凸套笔的道教法绘天乐女像。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1836
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1838,
    ['desc'] = "这是一个唐朝时凿的石窟，这里的飞天多以个体单独行动，有的脚踏祥云徐徐降落；有的双手抱头，从空中俯冲而下，势若流星；有的昂首挥臂，神游太空；有的并肩遨游，窃窃私语，舞带随风悠悠漫卷。石壁上刻有李白的【古风】(poem)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1836
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1839,
    ['desc'] = "这是用来贯穿众石窟的通道，两面石壁上刻有各式浮雕和凹凸笔法的彩图。",
    ['exits'] = { { "down", "east", "up", "west" } },
    ['links'] = {
      ['down'] = 1842,
      ['east'] = 1841,
      ['up'] = 1836,
      ['west'] = 1840
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1840,
    ['desc'] = "这里的雕像多作於西魏时代。雕像面貌清瘦、眉目疏朗、身体扁平、眼小唇薄。有庄严慈详的佛像、清秀恬淡的菩萨、飘逸闲畅的飞天、威猛粗纩的力士。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1839
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1841,
    ['desc'] = "这是敦煌石窟中的一个洞窟，墙上是一幅幅作於五代时期的壁画，所画受西域画匠影响，都是淡彩托底，再以金、红、银等色勾画主体。画中内容多是佛经故事，如割肉喂鹰，白象入肋。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1839
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1842,
    ['desc'] = "通道是在山腹中开凿出来，贯穿各个石窟。通道的两壁上有各种题材的壁画和浮雕。这里通向第二层。",
    ['exits'] = { { "east", "out", "up", "west" } },
    ['links'] = {
      ['east'] = 1851,
      ['out'] = 1844,
      ['up'] = 1839,
      ['west'] = 1843
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1843,
    ['desc'] = "本窟都是供养像。画像内容有王公贵族、地方官吏、乃致贩夫走足、歌舞妓女，等等不一。画像有八寸至尺许长者、也有大过真身者。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1842
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1844,
    ['desc'] = "通道是在山腹中开凿出来，贯穿各个石窟。通道的两壁上有各种题材的壁画和浮雕。",
    ['exits'] = { { "east", "enter", "out", "west" } },
    ['links'] = {
      ['east'] = 1850,
      ['enter'] = 1842,
      ['out'] = 1846,
      ['west'] = 1845
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1845,
    ['desc'] = "这窟中满壁的壁画，由于所绘皆是杀身故事，如舍身喂虎，皆是阴森凄惨之悲剧，故设色用笔，均极沉着艰毅。往往于石青石绿之气氛中，加以黑白及土红之对照，显得朴实古拙。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1844
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1846,
    ['desc'] = "莫高窟始建於符秦元二年，后历代均有扩建，有大约四百个石窟。这里是莫高窟第一层的入口。",
    ['exits'] = { { "eastdown", "enter" } },
    ['links'] = {
      ['eastdown'] = 1847,
      ['enter'] = 1844
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1847,
    ['links'] = {
      ['eastdown'] = 1848,
      ['westup'] = 1846
    },
    ['name'] = "入口",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1848,
    ['links'] = {
      ['east'] = 1849,
      ['westup'] = 1847
    },
    ['name'] = "鸣沙山",
    ['npcs'] = { "沙虫", "shachong" },
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1849,
    ['links'] = {
      ['west'] = 1848
    },
    ['name'] = "疏勒河西岸",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1850,
    ['desc'] = "这一窟修得灿烂夺目，壁画色彩丰富，人物众多。描绘的主要是平民百姓。也有飞天、力士、金刚。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1844
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1851,
    ['desc'] = "这一窟的浮雕和彩塑。人物面象丰满、鼻梁高隆直通额季、眉长眼鼓、肩宽胸平。佛象所穿大红僧衣，有薄纱透体的感觉，俗称“曹衣出水”。塑向体态健美、神情庄重、色彩明快、造形厚重、手法简朴。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1842
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1852,
    ['desc'] = "这里墙壁上绘制着与佛教相关的画面，有仙女飞天，反弹琵琶，和罗汉伏虎图(tu)。你被这些瑰丽的文化之宝惊呆了。",
    ['exits'] = { { "east", "out" } },
    ['links'] = {
      ['east'] = 1835,
      ['out'] = 1352
    },
    ['name'] = "石窟",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1853,
    ['links'] = {
      ['east'] = 1854
    },
    ['name'] = "鹿野苑",
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 1854,
    ['links'] = {
      ['southup'] = 414,
      ['west'] = 1853
    },
    ['name'] = "忘忧谷",
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 1855,
    ['desc'] = "西大街和北大街差不多，仍然以兵士为主。走在路上的多为披著锴甲的武士在来回巡逻侦察。南方是远近驰名的【悦来客栈】，外地游客多在此落脚。",
    ['exits'] = { { "east", "northeast", "south", "west" } },
    ['links'] = {
      ['east'] = 1945,
      ['northeast'] = 1873,
      ['south'] = 1889,
      ['west'] = 1856
    },
    ['name'] = "西大街",
    ['npcs'] = { "铺兵", "pubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1856,
    ['desc'] = "南阳城西方的大街道，南北都有道路通向他方。西方笔直通到西门，东方一路走下去可以到南阳城中的广场。街道上行人来往说笑，对于蒙古大军攻城的传闻似乎都不怎么放在心上。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1855,
      ['north'] = 1870,
      ['south'] = 1888,
      ['west'] = 1857
    },
    ['name'] = "西大街",
    ['npcs'] = { "裘万家", "qiuwanjia" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1857,
    ['desc'] = "西大街和北大街差不多，仍然以兵士为主。走在路上的多为披著锴甲的武士在来回巡逻侦察。北方正是三国时期赫赫有名的军事家诸葛空明的故居，后几经整修成了现在的武侯祠。南边是个小学堂，传来琅琅读书声。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1856,
      ['north'] = 1868,
      ['south'] = 1867,
      ['west'] = 1858
    },
    ['name'] = "西大街",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1858,
    ['desc'] = "这里便是兵家必争之地的「南阳城」了。城门上悬挂著个金框大匾，写著【西门】二大字。城门两旁把守著大宋官兵，严格检查入城者是否为蒙古派出的间谍。",
    ['esc'] = 1857,
    ['exits'] = { { "east", "northup", "southup" } },
    ['links'] = {
      ['east'] = 1857,
      ['northup'] = 1863,
      ['southup'] = 1859,
      ['west'] = 2958
    },
    ['name'] = "西门",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1859,
    ['desc'] = "西城在炮火的攻击下，已是危如累卵，到处都可以看到断石残瓦。士兵们忙著将受伤的兵士抬下城去医治。而水泥工匠等则趁著战火烧歇的时刻赶忙修补城墙。纵然如此，守城的官兵们仍然不敢松懈，弓弩手仍然弯弓搭箭瞄向远方的蒙古大军。",
    ['exits'] = { { "northdown", "south" } },
    ['links'] = {
      ['northdown'] = 1858,
      ['south'] = 1860
    },
    ['name'] = "西城头",
    ['npcs'] = { "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1860,
    ['desc'] = "西城在炮火的攻击下，已是危如累卵，到处都可以看到断石残瓦。士兵们忙著将受伤的兵士抬下城去医治。而水泥工匠等则趁著战火烧歇的时刻赶忙修补城墙。纵然如此，守城的官兵们仍然不敢松懈，弓弩手仍然弯弓搭箭瞄向远方的蒙古大军。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1859,
      ['south'] = 1861
    },
    ['name'] = "西城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1861,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "east", "north", "up" } },
    ['links'] = {
      ['east'] = 1862,
      ['north'] = 1860,
      ['up'] = 1939
    },
    ['name'] = "南城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1862,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 1940,
      ['west'] = 1861
    },
    ['name'] = "南城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1863,
    ['desc'] = "西城在炮火的攻击下，已是危如累卵，到处都可以看到断石残瓦。士兵们忙著将受伤的兵士抬下城去医治。而水泥工匠等则趁著战火烧歇的时刻赶忙修补城墙。纵然如此，守城的官兵们仍然不敢松懈，弓弩手仍然弯弓搭箭瞄向远方的蒙古大军。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1864,
      ['southdown'] = 1858
    },
    ['name'] = "西城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1864,
    ['desc'] = "西城在炮火的攻击下，已是危如累卵，到处都可以看到断石残瓦。士兵们忙著将受伤的兵士抬下城去医治。而水泥工匠等则趁著战火烧歇的时刻赶忙修补城墙。纵然如此，守城的官兵们仍然不敢松懈，弓弩手仍然弯弓搭箭瞄向远方的蒙古大军。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1865,
      ['south'] = 1863
    },
    ['name'] = "西城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1865,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "east", "south", "up" } },
    ['links'] = {
      ['east'] = 1866,
      ['south'] = 1864,
      ['up'] = 1951
    },
    ['name'] = "北城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1866,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 1950,
      ['west'] = 1865
    },
    ['name'] = "北城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1867,
    ['desc'] = "一间简朴的私塾，房间里摆着一些桌椅，墙上供着至圣先师孔夫子像。一张书案放在屋子的一头，案上摆着几本翻开了的〖三字经〗、〖百家姓〗和一把戒尺。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1857
    },
    ['name'] = "学馆",
    ['npcs'] = { "老秀才", "laoxiucai" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1868,
    ['links'] = {
      ['enter'] = 1937,
      ['northeast'] = 1869,
      ['south'] = 1857
    },
    ['name'] = "卧龙岗",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1869,
    ['links'] = {
      ['northwest'] = 1931,
      ['southeast'] = 1870,
      ['southwest'] = 1868
    },
    ['name'] = "墓群",
    ['npcs'] = { "老鼠", "laoshu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1870,
    ['desc'] = "南阳城西北处异常荒凉，一条小路两旁杂草丛生。四周一片死寂，几条野狗窝在路旁，偶而吠了几声，也就没其他声音。东北通向一个道馆，西北则是坟墓荒地。",
    ['exits'] = { { "northeast", "northwest", "south" } },
    ['links'] = {
      ['northeast'] = 1871,
      ['northwest'] = 1869,
      ['south'] = 1856
    },
    ['name'] = "小路",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1871,
    ['links'] = {
      ['east'] = 1872,
      ['southwest'] = 1870
    },
    ['name'] = "明月观",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1872,
    ['desc'] = "南阳城城北主要是官兵以及商贩的聚集地带，一般老百姓鲜少来此。大街两旁随时都可以见到游晃的兵卒披著盔甲带著钢刀穿梭行走。西首处有个明月观。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 1929,
      ['south'] = 1873,
      ['west'] = 1871
    },
    ['name'] = "北大街",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1873,
    ['desc'] = "南阳城城北主要是官兵以及商贩的聚集地带，一般老百姓鲜少来此。大街两旁随时都可以见到游晃的兵卒披著盔甲带著钢刀穿梭行走。西边通到了个兵营，南方就是中央广场。",
    ['exits'] = { { "east", "north", "south", "southwest" } },
    ['links'] = {
      ['east'] = 1874,
      ['north'] = 1872,
      ['south'] = 1945,
      ['southwest'] = 1855
    },
    ['name'] = "北大街",
    ['npcs'] = { "铺兵", "pubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1874,
    ['desc'] = "几个兵营营帐散乱搭建在主营旁边，是给留守于南阳城士兵居住的地方。营中摆设简陋，几张床铺，一些锅碗，和其他基本生活用具。几位士兵们正在擦刀磨剑，准备防御下一次蒙古兵的攻击。",
    ['exits'] = { { "northup", "south", "west" } },
    ['links'] = {
      ['northup'] = 1927,
      ['south'] = 1875,
      ['west'] = 1873
    },
    ['name'] = "兵营",
    ['npcs'] = { "哨兵", "shaobing", "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1875,
    ['desc'] = "此乃南阳城东边主要的大道，因为北方是宋军的主要扎营操兵地点，大街上来来往往几乎都是军官。而南方则皆为平屋民房，因为战火的关系，几乎快成了废墟。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1909,
      ['north'] = 1874,
      ['south'] = 1876,
      ['west'] = 1945
    },
    ['name'] = "东大街",
    ['npcs'] = { "壮汉", "zhuanghan", "铺兵", "pubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1876,
    ['links'] = {
      ['east'] = 1908,
      ['north'] = 1875,
      ['south'] = 1877
    },
    ['name'] = "市集",
    ['npcs'] = { "苦力", "kuli", "小贩", "xiaofan", "平民", "pingmin" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1877,
    ['desc'] = "临时茅草搭建的简陋房舍。柴门半掩，隐约可以看到里头的木桌木椅。墙上还悬著把剑，看来此间主人定是个习武者。茅屋虽小但日常生活用品应有尽有，屋角的炉火还正冒著烟呢。",
    ['exits'] = { { "east", "north", "northeast", "southeast" } },
    ['links'] = {
      ['east'] = 1906,
      ['north'] = 1876,
      ['northeast'] = 1908,
      ['southeast'] = 1878
    },
    ['name'] = "茅屋",
    ['npcs'] = { "剑客", "jianke", "妇女", "funu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1878,
    ['desc'] = "低矮的砖墙，残破的茅房顶。南阳城几经战火，居民的生活也苦不堪言。房子只要能遮风避雨就行，根本已无余力再粉刷油漆了。房子前后接连著其他民房，这样万一有事街坊邻居也好互相有个照应。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 1907,
      ['south'] = 1899,
      ['west'] = 1879
    },
    ['name'] = "民居",
    ['npcs'] = { "妇女", "oldwoman", "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1879,
    ['desc'] = "南方距离战场比较远，所以一般黎民百姓以及商店酒家大多都迁居于此。虽现在蒙古大军过境直扑南阳城，但此地居民似乎不受其影响。大街上仍时时可以看到有百姓走动互通有无，以及听到阵阵喧闹从商场市集传出。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1878,
      ['north'] = 1892,
      ['south'] = 1896,
      ['west'] = 1880
    },
    ['name'] = "南大街",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1880,
    ['desc'] = "这是一条笔直的街道。平坦的石头地砖上可以明显的发现斑斑血迹，估计这里前不久才受到蒙古大军袭击。街道上来往行人稀少，偶而可听到几声狗吠。西边可遥望到城南大街。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1879,
      ['north'] = 1895,
      ['south'] = 1894,
      ['west'] = 1881
    },
    ['name'] = "街道",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1881,
    ['desc'] = "这是一条笔直的街道。平坦的石头地砖上可以明显的发现斑斑血迹，估计这里前不久才受到蒙古大军袭击。街道上来往行人稀少，偶而可听到几声狗吠。西边可遥望到城南大街。",
    ['exits'] = { { "east", "north", "northwest", "south", "southwest", "west" } },
    ['links'] = {
      ['east'] = 1880,
      ['north'] = 1888,
      ['northwest'] = 1887,
      ['south'] = 1886,
      ['southwest'] = 1883,
      ['west'] = 1882
    },
    ['name'] = "街道",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1882,
    ['links'] = {
      ['east'] = 1881
    },
    ['name'] = "绣坊",
    ['npcs'] = { "绣坊夥计", "xiufanghuoji", "挑夫", "tiaofu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1883,
    ['links'] = {
      ['northeast'] = 1881,
      ['southeast'] = 1884
    },
    ['name'] = "汉桑城",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1884,
    ['desc'] = "南阳城内偏僻的小路，主要是衔接各个店铺，彼此好互通有无所开辟的。和街道不同的是，小路的地上只有黄土沙石，而非砖块铺成。小路两旁的杂花野草，也不见有人来清理拔除。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 1883,
      ['southeast'] = 1885
    },
    ['name'] = "小路",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1885,
    ['links'] = {
      ['northwest'] = 1884,
      ['south'] = 1938
    },
    ['name'] = "议事台",
    ['npcs'] = { "游人", "youren", "壮汉", "zhuanghan" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1886,
    ['links'] = {
      ['north'] = 1881
    },
    ['name'] = "柜房",
    ['npcs'] = { "金鑫", "jinxin" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1887,
    ['desc'] = "这是一家以买卖公平著称的当铺，一个五尺高的柜台挡在你的面前，当铺的老板端坐其后。当铺的最里边有五个大柜子，分别陈列着各式武器(weapon)、护具穿戴(armor)、药物(drug)、书藉(book)、和其它各式杂物(misc)。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 1881
    },
    ['name'] = "当铺",
    ['npcs'] = { "老朝奉", "laochaofeng" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1888,
    ['desc'] = "平坦的石头地砖上可以明显的发现斑斑血迹，估计这里前不久才受到蒙古大军袭击。街道上来往行人稀少，偶而可听到几声狗吠。街道西首有马厩，东边则传出琅琅书声，应该是个学堂。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 1889,
      ['north'] = 1856,
      ['south'] = 1881
    },
    ['name'] = "街道",
    ['npcs'] = { "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1889,
    ['links'] = {
      ['east'] = 1892,
      ['north'] = 1855,
      ['southwest'] = 1891,
      ['up'] = 1890,
      ['west'] = 1888
    },
    ['name'] = "悦来客栈",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1890,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1889
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1891,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。当你一脚步入这里，迎面就听见马夫殷勤的笑声。",
    ['exits'] = { { "northeast" } },
    ['items'] = { "草料", "cao" },
    ['links'] = {
      ['northeast'] = 1889
    },
    ['name'] = "马厩",
    ['npcs'] = { "黄骠马", "huangbiaoma", "大车", "dache", "马夫", "mafu", "白马", "baima", "黑马", "heima", "蒙古马", "mengguma" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1892,
    ['desc'] = "南方距离战场比较远，所以一般黎民百姓以及商店酒家大多都迁居于此。虽现在蒙古大军过境直扑南阳城，但此地居民似乎不受其影响。大街上仍时时可以看到有百姓走动互通有无，以及听到阵阵喧闹从商场市集传出。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1893,
      ['north'] = 1945,
      ['south'] = 1879,
      ['west'] = 1889
    },
    ['name'] = "南大街",
    ['npcs'] = { "铺兵", "pubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1893,
    ['desc'] = "此地乃南阳城内的一处小茶馆，馆中阵阵的茶令人精神一振。除了茶馆小二，茶馆中还有个说书先生，正口沫横飞地说著三国的故事。茶馆正中间贴著是一个价目表(menu)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1892
    },
    ['name'] = "茶馆",
    ['npcs'] = { "茶馆小二", "chaguanxiaoer", "说书先生", "shuoshuxiansheng" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1894,
    ['links'] = {
      ['north'] = 1880
    },
    ['name'] = "瑰玮阁",
    ['npcs'] = { "玉匠", "yujiang" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1895,
    ['desc'] = "南阳城唯一的一所药房，一进来扑鼻的药味使你猛打个喷嚏。木雕的柜台后有一老朽正忙著写字。老先生后面还有张字条(note)，字迹凌乱，看来写得匆忙。好几个伤兵等半坐半卧依著墙壁等著老先生开药。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1880
    },
    ['name'] = "药房",
    ['npcs'] = { "老先生", "laoxiansheng", "伤兵", "shangbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1896,
    ['desc'] = "南方距离战场比较远，所以一般黎民百姓以及商店酒家大多都迁居于此。虽现在蒙古大军过境直扑南阳城，但此地居民似乎不受其影响。大街上仍时时可以看到有百姓走动互通有无，以及听到阵阵喧闹从商场市集传出。",
    ['esc'] = 1942,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1899,
      ['north'] = 1879,
      ['south'] = 1942,
      ['west'] = 1897
    },
    ['name'] = "南大街",
    ['npcs'] = { "小贩", "xiaofan" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1897,
    ['links'] = {
      ['east'] = 1896,
      ['up'] = 1898
    },
    ['name'] = "迎宾楼",
    ['npcs'] = { "店小二", "dianxiaoer" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1898,
    ['links'] = {
      ['down'] = 1897
    },
    ['name'] = "迎宾楼二楼",
    ['npcs'] = { "李老板", "lilaoban" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1899,
    ['desc'] = "这是一条笔直的街道。平坦的石头地砖上可以明显的发现斑斑血迹，估计这里前不久才受到蒙古大军袭击。街道上来往行人稀少，偶而可听到几声狗吠。西边有个牌搂，楼后还有个大宅院。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1900,
      ['north'] = 1878,
      ['west'] = 1896
    },
    ['name'] = "街道",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1900,
    ['links'] = {
      ['northeast'] = 1904,
      ['south'] = 1901,
      ['west'] = 1899
    },
    ['name'] = "牌搂",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1901,
    ['esc'] = 1900,
    ['links'] = {
      ['enter'] = 1902,
      ['north'] = 1900
    },
    ['name'] = "太守府大门",
    ['npcs'] = { "护兵", "hubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1902,
    ['esc'] = 2401,
    ['links'] = {
      ['east'] = 2401,
      ['north'] = 1903,
      ['out'] = 1901
    },
    ['name'] = "太守府",
    ['npcs'] = { "护兵", "hubing", "太守", "taishou" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1903,
    ['links'] = {
      ['south'] = 1902
    },
    ['name'] = "后园",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1904,
    ['links'] = {
      ['north'] = 1905,
      ['southwest'] = 1900
    },
    ['name'] = "砖房",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1905,
    ['desc'] = "一间普通的房舍。门和窗户都是大开著，可以清楚看到里头的摆设。一个木头厨子放在竹编床的旁边，当中的木桌木椅看来有些年代了。几个小孩正在屋子里头嬉闹玩耍，对外头的打杀似乎已经司空见惯了。",
    ['exits'] = { { "northwest", "south", "west" } },
    ['links'] = {
      ['northwest'] = 1908,
      ['south'] = 1904,
      ['west'] = 1906
    },
    ['name'] = "民房",
    ['npcs'] = { "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1906,
    ['links'] = {
      ['east'] = 1905,
      ['south'] = 1907,
      ['west'] = 1877
    },
    ['name'] = "瓦房",
    ['npcs'] = { "妇女", "funu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1907,
    ['links'] = {
      ['north'] = 1906,
      ['west'] = 1878
    },
    ['name'] = "瓦舍",
    ['npcs'] = { "少女", "shaonu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1908,
    ['desc'] = "破烂的瓦房，大门虚掩，室内阴暗无光线。屋内除墙角的一张床，几乎就没什么其他的摆设了。屋子的主人也不知道去了哪里，或许早已死于战火之中。在这兵荒马乱的时候连“家”都是一个奢侈的想法。",
    ['exits'] = { { "southeast", "southwest", "west" } },
    ['links'] = {
      ['southeast'] = 1905,
      ['southwest'] = 1877,
      ['west'] = 1876
    },
    ['name'] = "民居",
    ['npcs'] = { "妇女", "oldwoman", "小猪", "xiaozhu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1909,
    ['desc'] = "此乃南阳东城中主要的大道，走过不时可以看见衣服破烂的乞丐哭哭哀求赏点食物，以及躺在路旁的伤兵低声哀嚎。北方竖了个牌子写著【冶铁】二字。南方则是个华丽的楼坊。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1913,
      ['north'] = 1926,
      ['south'] = 1910,
      ['west'] = 1875
    },
    ['name'] = "东大街",
    ['npcs'] = { "乞婆", "qipo", "伤兵", "shangbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1910,
    ['links'] = {
      ['north'] = 1909,
      ['southeast'] = 1911
    },
    ['name'] = "榭坊",
    ['npcs'] = { "学徒", "xuetu" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1911,
    ['links'] = {
      ['east'] = 1925,
      ['northeast'] = 1912,
      ['northwest'] = 1910
    },
    ['name'] = "温凉河畔",
    ['npcs'] = { "老叟", "laosou" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1912,
    ['links'] = {
      ['north'] = 1913,
      ['southwest'] = 1911
    },
    ['name'] = "虹桥",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1913,
    ['desc'] = "此乃南阳城东边主要的大道，因为北方是宋军的主要扎营操兵地点，大街上来来往往几乎都是军官。南方可略听到溪水潺潺，似乎有条小溪，溪水上还有座桥。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1916,
      ['north'] = 1914,
      ['south'] = 1912,
      ['west'] = 1909
    },
    ['name'] = "东大街",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1914,
    ['desc'] = "几个兵营营帐散乱搭建在主营旁边，是给留守于南阳城士兵居住的地方。营中摆设简陋，几张床铺，一些锅碗，和其他基本生活用具。几位士兵们正在擦刀磨剑，准备防御下一次蒙古兵的攻击。",
    ['exits'] = { { "northeast", "northwest", "south" } },
    ['links'] = {
      ['south'] = 1913
    },
    ['name'] = "兵营",
    ['npcs'] = { "哨兵", "shaobing", "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1915,
    ['links'] = {
      ['northwest'] = 1948,
      ['southwest'] = 1914
    },
    ['name'] = "粮草库",
    ['npcs'] = { "库兵", "kubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1916,
    ['desc'] = "这里便是兵家必争之地的「南阳城」了。城门上悬挂著个金框大匾，写著【东门】二大字。城门两旁把守著大宋官兵，严格检查入城者是否为蒙古派出的间谍。",
    ['esc'] = 1913,
    ['exits'] = { { "northup", "southup", "west" } },
    ['links'] = {
      ['east'] = 2964,
      ['northup'] = 1921,
      ['southup'] = 1917,
      ['west'] = 1913
    },
    ['name'] = "东门",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1917,
    ['desc'] = "此处为南阳城东方的城墙上头，用石块砌成，坚固无比。在这儿，居高临下，可以眺望远方观察蒙古军的情势好做准备。城墙上都设有专门给予弓箭手射击的孔洞，方便大宋兵官守城。",
    ['exits'] = { { "northdown", "south" } },
    ['links'] = {
      ['northdown'] = 1916,
      ['south'] = 1918
    },
    ['name'] = "东城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1918,
    ['desc'] = "此处为南阳城东方的城墙上头，用石块砌成，坚固无比。在这儿，居高临下，可以眺望远方观察蒙古军的情势好做准备。城墙上都设有专门给予弓箭手射击的孔洞，方便大宋兵官守城。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1917,
      ['south'] = 1919
    },
    ['name'] = "东城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1919,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "north", "up", "west" } },
    ['links'] = {
      ['north'] = 1918,
      ['up'] = 1956,
      ['west'] = 1920
    },
    ['name'] = "南城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1920,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 1919,
      ['northwest'] = 1944
    },
    ['name'] = "南城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1921,
    ['desc'] = "此处为南阳城东方的城墙上头，用石块砌成，坚固无比。在这儿，居高临下，可以眺望远方观察蒙古军的情势好做准备。城墙上都设有专门给予弓箭手射击的孔洞，方便大宋兵官守城。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1922,
      ['southdown'] = 1916
    },
    ['name'] = "东城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1922,
    ['desc'] = "此处为南阳城东方的城墙上头，用石块砌成，坚固无比。在这儿，居高临下，可以眺望远方观察蒙古军的情势好做准备。城墙上都设有专门给予弓箭手射击的孔洞，方便大宋兵官守城。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1923,
      ['south'] = 1921
    },
    ['name'] = "东城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1923,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "south", "up", "west" } },
    ['links'] = {
      ['south'] = 1922,
      ['up'] = 1955,
      ['west'] = 1924
    },
    ['name'] = "北城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1924,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 1923,
      ['southwest'] = 1952
    },
    ['name'] = "北城头",
    ['npcs'] = { "伤兵", "shangbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1925,
    ['links'] = {
      ['west'] = 1911
    },
    ['name'] = "张仲景墓",
    ['npcs'] = { "郎中", "langzhong", "游侠", "youxia", "壮汉", "zhuanghan" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1926,
    ['desc'] = "这是一家简陋的打铁铺，中心摆着一个火炉，炉火把四周照得一片通红，墙角堆满了已完工和未完工的兵器锴甲等物。一位铁匠满头大汗挥舞着铁锤，专心致志地在打铁。墙壁上挂著了个牌子(paizi)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 1909
    },
    ['name'] = "打铁铺",
    ['npcs'] = { "冶匠", "yejiang", "剑客", "jianke" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1927,
    ['links'] = {
      ['eastdown'] = 1947,
      ['northdown'] = 1928,
      ['southdown'] = 1874
    },
    ['name'] = "点将台",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1928,
    ['desc'] = "此处是大宋士兵操习演练的地方。地方虽大，但在数度战火之下却残破不堪。地上砖头多处翻起，旁边的点校台看来也是摇摇欲坠。东方和兵器库连接著，时时可看到士兵穿往两的选捡趁手的兵器来这儿演练。",
    ['exits'] = { { "east", "northeast", "northwest", "southup", "west" } },
    ['links'] = {
      ['northeast'] = 1946,
      ['northwest'] = 1933,
      ['southup'] = 1927,
      ['west'] = 1929
    },
    ['name'] = "大校场",
    ['npcs'] = { "士兵", "shibing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1929,
    ['desc'] = "南阳城城北主要是官兵以及商贩的聚集地带，一般老百姓鲜少来此。大街两旁随时都可以见到游晃的兵卒披著盔甲带著钢刀穿梭行走。再往北行即是北门了，东侧可以到一大教场，西首处一片荒凉，似乎是个废墟。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1928,
      ['north'] = 1933,
      ['south'] = 1872,
      ['west'] = 1930
    },
    ['name'] = "北大街",
    ['npcs'] = { "民兵", "minbing", "商人", "shangren", "官兵", "guanbing", "铺兵", "pubing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1930,
    ['links'] = {
      ['east'] = 1929,
      ['west'] = 1931
    },
    ['name'] = "废墟",
    ['npcs'] = { "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1931,
    ['desc'] = "南阳城西北方一个弃之的空地。四周一片凄凉，渺无人烟。一阵风吹过，空气中似乎还带有淡淡腐尸味。荒地中有条小溪穿过，溪两旁杂草简直可以其腰。",
    ['exits'] = { { "east", "northeast", "southeast", "west" } },
    ['links'] = {
      ['east'] = 1930,
      ['northeast'] = 1949,
      ['southeast'] = 1869,
      ['west'] = 1932
    },
    ['name'] = "荒地",
    ['npcs'] = { "小羊", "xiaoyang" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1932,
    ['desc'] = "南阳城西北方一个弃之的空地。四周一片凄凉，杂草和野花片地丛生。几匹野马正悠闲地在这儿吃著草。和城中心的打杀形成强烈的对比。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1931
    },
    ['name'] = "荒地",
    ['npcs'] = { "黄骠马", "huangbiaoma" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1933,
    ['desc'] = "这里便是兵家必争之地的「南阳城」了。城门上悬挂著个金框大匾，写著【北门】二大字。城门两旁把守著大宋官兵，严格检查入城者是否为蒙古派出的间谍。",
    ['esc'] = 1929,
    ['exits'] = { { "eastup", "south", "southeast", "westup" } },
    ['links'] = {
      ['eastup'] = 1935,
      ['north'] = 2948,
      ['south'] = 1929,
      ['southeast'] = 1928,
      ['westup'] = 1934
    },
    ['name'] = "北门",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1934,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "eastdown", "southwest" } },
    ['links'] = {
      ['eastdown'] = 1933,
      ['southwest'] = 1950
    },
    ['name'] = "北城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1935,
    ['desc'] = "这里就是南阳城北面的城头，大宋官兵和蒙古精兵在这里经历了数百场大小战役。城头处处可见凝固了的血渍。城墙四周放满了大石、弓箭等武器以备不时之需。一队队的宋朝巡逻兵来回走动监视著城下蒙古大军的动向。",
    ['exits'] = { { "southeast", "westdown" } },
    ['links'] = {
      ['southeast'] = 1952,
      ['westdown'] = 1933
    },
    ['name'] = "北城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1936,
    ['desc'] = "此处是大宋士兵兵器的储存地点，因为和大校场是接连著，士兵往往在校对练习前先来此地挑把顺手的兵器。墙上挂著几把利刃锋斧，地上散乱堆放著好些棍棒以及软兵器。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1948
    },
    ['name'] = "兵器库",
    ['npcs'] = { "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1937,
    ['links'] = {
      ['out'] = 1868
    },
    ['name'] = "武候祠",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1938,
    ['links'] = {
      ['north'] = 1885
    },
    ['name'] = "南城墙下",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1939,
    ['desc'] = "石头堆砌起来的城楼，比一般的城墙都还要高出一段。角楼上安有弓弩手，随时待命担当起捍卫南阳的使命。一对对披著盔甲的兵将踏著正步而过，巡视整个城墙的安全。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1861
    },
    ['name'] = "角楼",
    ['npcs'] = { "哨兵", "shaobing", "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1940,
    ['desc'] = "这里是南城墙的一断。因为记取历史的教训，四方形的城墙易攻难守，所以这断城墙微微向里头凹进去。城墙边缘还假设了个木梯，方便下面的大宋士兵递上补给品。",
    ['exits'] = { { "down", "southeast", "southwest" } },
    ['links'] = {
      ['southeast'] = 1941,
      ['southwest'] = 1862
    },
    ['name'] = "南城墙",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1941,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "eastdown", "northwest" } },
    ['links'] = {
      ['eastdown'] = 1942,
      ['northwest'] = 1940
    },
    ['name'] = "南城头",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1942,
    ['desc'] = "这里便是兵家必争之地的“南阳城”了。城门上悬挂着个金框大匾，写着【南门】二大字。城门两旁把守着大宋官兵，严格检查入城者是否为蒙古派出的间谍。",
    ['esc'] = 1896,
    ['exits'] = { { "eastup", "north", "out", "westup" } },
    ['links'] = {
      ['eastup'] = 1943,
      ['north'] = 1896,
      ['out'] = 1525,
      ['westup'] = 1941
    },
    ['name'] = "南门",
    ['npcs'] = { "武将", "wujiang", "官兵", "guanbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1943,
    ['desc'] = "南阳城南方有长江作为天然屏障，之所以蒙古大军极少攻打南方城墙。然而，为了以防万一，城墙上仍然派有重兵防守。弓弩手各个凝神戒备，士兵们则严装以待，随时准备过去支援其他的城墙。",
    ['exits'] = { { "northeast", "westdown" } },
    ['links'] = {
      ['northeast'] = 1944,
      ['westdown'] = 1942
    },
    ['name'] = "南城头",
    ['npcs'] = { "顽童", "wantong" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1944,
    ['desc'] = "这里是南城墙的一断。因为记取历史的教训，四方形的城墙易攻难守，所以这断城墙微微向里头凹进去。城墙边缘还假设了个木梯，方便下面的大宋士兵递上补给品。",
    ['exits'] = { { "down", "southeast", "southwest" } },
    ['links'] = {
      ['southeast'] = 1920,
      ['southwest'] = 1943
    },
    ['name'] = "南城墙",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1945,
    ['desc'] = "这儿是南阳城中央的一个广场，时时可以看到全副武装的官兵在此游走巡查。来往的行人装扮多为朴素，低著头匆匆而行。南阳位于交通要冲。来往这儿的游人商客络绎不绝。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1875,
      ['north'] = 1873,
      ['south'] = 1892,
      ['west'] = 1855
    },
    ['name'] = "中央广场",
    ['npcs'] = { "宋兵", "songbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1946,
    ['desc'] = "一堵厚厚实实的高墙耸立於眼前。过了此墙，就是南阳城城郊了，也就是蒙古大军驻扎的地方。墙上设立有木梯，几个大宋军官正攀爬著木梯上墙头。",
    ['exits'] = { { "southwest", "up" } },
    ['links'] = {
      ['southwest'] = 1928
    },
    ['name'] = "北城墙下",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1947,
    ['links'] = {
      ['northeast'] = 1948,
      ['southeast'] = 1914,
      ['westup'] = 1927
    },
    ['name'] = "大营",
    ['npcs'] = { "护兵", "hubing", "武将", "wujiang", "士兵", "shibing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1948,
    ['desc'] = "几个兵营营帐散乱搭建在主营旁边，是给留守于南阳城士兵居住的地方。营中摆设简陋，几张床铺，一些锅碗，和其他基本生活用具。几位士兵们正在擦刀磨剑，准备防御下一次蒙古兵的攻击。",
    ['exits'] = { { "southeast", "southwest", "west" } },
    ['links'] = {
      ['southeast'] = 1915,
      ['southwest'] = 1947,
      ['west'] = 1936
    },
    ['name'] = "兵营",
    ['npcs'] = { "民兵", "minbing", "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1949,
    ['desc'] = "一堵厚厚实实的高墙耸立於眼前。过了此墙，就是南阳城城郊了，也就是蒙古大军驻扎的地方。墙上设立有木梯，几个大宋军官正攀爬著木梯上墙头。",
    ['exits'] = { { "southwest", "up" } },
    ['links'] = {
      ['southwest'] = 1931
    },
    ['name'] = "北城墙下",
    ['npcs'] = { "伤兵", "shangbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1950,
    ['desc'] = "这里是北城墙的一断。因为记取历史的教训，四方形的城墙易攻难守，所以这断城墙微微向里头凹进去。城墙边缘还假设了个木梯，方便下面的大宋士兵递上补给品。",
    ['exits'] = { { "down", "northeast", "northwest" } },
    ['links'] = {
      ['northeast'] = 1934,
      ['northwest'] = 1866
    },
    ['name'] = "北城墙",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1951,
    ['desc'] = "石头堆砌起来的城楼，比一般的城墙都还要高出一段。角楼上安有弓弩手，随时待命担当起捍卫南阳的使命。一对对披著盔甲的兵将踏著正步而过，巡视整个城墙的安全。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1865
    },
    ['name'] = "角楼",
    ['npcs'] = { "哨兵", "shaobing", "士兵", "shibing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1952,
    ['desc'] = "这里是北城墙的一断。因为记取历史的教训，四方形的城墙易攻难守，所以这断城墙微微向里头凹进去。城墙边缘还假设了个木梯，方便下面的大宋士兵递上补给品。",
    ['exits'] = { { "down", "northeast", "northwest" } },
    ['links'] = {
      ['northeast'] = 1924,
      ['northwest'] = 1935
    },
    ['name'] = "北城墙",
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1953,
    ['desc'] = "这是一条黑漆漆的甬道，前后不见光亮，甚么也看不到。更不知此甬道往通何处，有何危险。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['use fire;left'] = 1954,
      ['wield jian;strike wall;out'] = 896
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1954,
    ['links'] = {
      ['right'] = 1953
    },
    ['name'] = "秘洞",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1955,
    ['desc'] = "石头堆砌起来的城楼，比一般的城墙都还要高出一段。角楼上安有弓弩手，随时待命担当起捍卫南阳的使命。一对对披著盔甲的兵将踏著正步而过，巡视整个城墙的安全。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1923
    },
    ['name'] = "角楼",
    ['npcs'] = { "民兵", "minbing", "哨兵", "shaobing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1956,
    ['desc'] = "石头堆砌起来的城楼，比一般的城墙都还要高出一段。角楼上安有弓弩手，随时待命担当起捍卫南阳的使命。一对对披著盔甲的兵将踏著正步而过，巡视整个城墙的安全。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 1919
    },
    ['name'] = "角楼",
    ['npcs'] = { "哨兵", "shaobing", "工兵", "gongbing" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 1957,
    ['links'] = {
      ['down'] = 1692,
      ['up'] = 1958
    },
    ['name'] = "钟楼六层",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1958,
    ['links'] = {
      ['down'] = 1957
    },
    ['name'] = "钟楼七层",
    ['npcs'] = { "清晓比丘", "qingxiaobiqiu" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1959,
    ['desc'] = "你的眼前是一条用汉白玉铺成的台阶，一直向下延伸，两边的墙壁都是花岗岩，墙上隔十来步就有一盏油灯，使你能看清周围。",
    ['exits'] = { { "northdown", "up" } },
    ['links'] = {
      ['kill nv lang;northdown'] = 1960,
      ['up'] = 2167
    },
    ['name'] = "密道",
    ['npcs'] = { "蒙面女郎", "nvlang" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 1960,
    ['desc'] = "你的眼前是一条用汉白玉铺成的台阶，一直向下延伸，两边的墙壁都是花岗岩，墙上隔十来步就有一盏油灯，使你能看清周围。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 1961,
      ['southup'] = 1959
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 1961,
    ['desc'] = "你的眼前是一条用汉白玉铺成的台阶，一直向下延伸，两边的墙壁都是花岗岩，墙上隔十来步就有一盏油灯，使你能看清周围。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 1962,
      ['southup'] = 1960
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 1962,
    ['desc'] = "台阶终于走到了头，眼前是一间小小的石室，周围墙壁上插着几盏油灯，照得石室里一片昏黄。北边有一条通道。",
    ['exits'] = { { "north", "westup" } },
    ['links'] = {
      ['north'] = 2202,
      ['westup'] = 1961
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 1963,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out1507'] = 1507,
      ['out1508'] = 1508
    },
    ['name'] = "渡船",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 1964,
    ['links'] = {
      ['out1049'] = 1049,
      ['out1526'] = 1526
    },
    ['name'] = "大船",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1965,
    ['desc'] = "一叶小舟，一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。江水滔滔，使得小小的舟船摇晃不已，似乎随时都会翻覆。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out1048'] = 1048,
      ['out1528'] = 1528
    },
    ['name'] = "小舟",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 1966,
    ['desc'] = "你四周的光线顿时暗淡起来。面前是一个石壁，石壁上两柄火把呼呼地燃烧着。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 1345
    },
    ['name'] = "山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 1967,
    ['desc'] = "这一片树林树木茂密，遮天蔽日，有如树海，无边无际。黑暗中就会有什么鬼魅突如其来，将你攫去似的。你面对着这一片广阔无边、阴沉黑暗的树林不由一阵胆寒，看来还是赶快退出去的好。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1967,
      ['north'] = 1967,
      ['south'] = 1967,
      ['west'] = 1967
    },
    ['name'] = "密林",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 1968,
    ['desc'] = "原来假山后面还别有洞天，一个宽敞的石窟赫然出现在眼前。看情形，此地乃位于假山山腹之中。十数盏长明灯分布在石窟的四周，迎面的石壁上刻著『明教重地，来者自重』八个大字。石窟的西、东、南三方各有一条小径，通往山腹深处的石室。",
    ['exits'] = { { "east", "out", "south", "west" } },
    ['links'] = {
      ['east'] = 1973,
      ['out'] = 579,
      ['south'] = 1971,
      ['west'] = 1969
    },
    ['name'] = "石窟",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1969,
    ['desc'] = "这是一条位于山腹内的小径，蜿蜒幽森，看来是沿著山石开凿出来的。两旁的石壁上挂著零星数盏长明灯，介著灯光隐约可以看到前方有个石室。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1968,
      ['west'] = 1970
    },
    ['name'] = "小径",
    ['npcs'] = { "铜人", "tongren" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1970,
    ['desc'] = "石室没有先前的石窟宽敞，但也容得下数人。四周岩石磨得甚是光滑，数盏长明灯放置在石室的四周。石壁上刻了无数长达数尺的矩形，矩形(juxing)中或有文字、或有图形。抬头，顶上还有无数个小孔，看来是有人经常在此练习纵跃挡架遗留下来的痕迹。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 1969
    },
    ['name'] = "石室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1971,
    ['desc'] = "这是一条位于山腹内的小径，蜿蜒幽森，看来是沿著山石开凿出来的。两旁的石壁上挂著零星数盏长明灯，介著灯光隐约可以看到前方有个石室。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 1968,
      ['south'] = 1972
    },
    ['name'] = "小径",
    ['npcs'] = { "铜人", "tongren" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1972,
    ['desc'] = "石室没有先前的石窟宽敞，但也容得下数人。四周岩石磨得甚是光滑，数盏长明灯放置在石室的四周。石壁上刻了无数径长数尺的圆形，圆形(yuanxing)中或有文字、或有图形。没有刻划圆形的石壁上则布满了各种利器的刻痕，错综混杂。大概是常有人在此练习兵器。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 1971
    },
    ['name'] = "石室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1973,
    ['desc'] = "这是一条位于山腹内的小径，蜿蜒幽森，看来是沿著山石开凿出来的。两旁的石壁上挂著零星数盏长明灯，介著灯光隐约可以看到前方有个石室。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1974,
      ['west'] = 1968
    },
    ['name'] = "小径",
    ['npcs'] = { "铜人", "tongren" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1974,
    ['desc'] = "石室没有先前的石窟宽敞，但也容得下数人。四周岩石磨得甚是光滑，数盏长明灯放置在石室的四周。石壁上刻了无数径长数尺半月形，半月形(banyuexing)中或有文字、或有图形。没刻划半月形的石壁上则粗糙刺手，大概是常有人在此练习拳脚，掌风波及到临近石壁所留下的痕迹。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 1973
    },
    ['name'] = "石室",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1975,
    ['links'] = {
      ['east'] = 1570
    },
    ['name'] = "账房",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1976,
    ['links'] = {
      ['west'] = 1570
    },
    ['name'] = "接引堂",
    ['npcs'] = { "云中鹤", "yunzhonghe", "一品堂武士", "wushi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1977,
    ['links'] = {
      ['kill wu shi;open door;west'] = 2724,
      ['south'] = 1570
    },
    ['name'] = "一品堂大厅",
    ['npcs'] = { "赫连铁树", "heliantieshu", "一品堂武士", "wushi" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 1978,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['esc'] = 500,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 1978,
      ['north'] = 1978,
      ['northeast'] = 1978,
      ['northwest'] = 3012,
      ['south'] = 500,
      ['southeast'] = 1978,
      ['southwest'] = 1978,
      ['west'] = 1978
    },
    ['name'] = "大沙漠",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 1979,
    ['desc'] = "这就是浩瀚的塔克拉马干大沙漠，一走进来，你仿佛迷失了方向。你感到口内十分焦渴，还是快些离开吧。",
    ['esc'] = 1328,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 1979,
      ['north'] = 1979,
      ['northeast'] = 1328,
      ['northwest'] = 3006,
      ['south'] = 3010,
      ['southeast'] = 1979,
      ['southwest'] = 1979,
      ['west'] = 1979
    },
    ['name'] = "南疆沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 1980,
    ['desc'] = "树林里光线暗淡，只能听见头顶上传来一些鸟儿的啼鸣。偶而从茂密的叶间透过的一线光伴着落叶在飞舞。朽木腐烂的气味和身後传来野兽的啸声使人不觉犹豫了前进的脚步。东面一条大河(river)大浪涛天。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['pa shang'] = 3085,
      ['west'] = 1981
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1981,
    ['links'] = {
      ['east'] = 1980,
      ['west'] = 1982
    },
    ['name'] = "萧府大门",
    ['npcs'] = { "张妈", "zhangma" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1982,
    ['links'] = {
      ['east'] = 1981
    },
    ['name'] = "山脚",
    ['tags'] = { "nojob" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 1983,
    ['links'] = {
      ['out'] = 960
    },
    ['name'] = "树洞内部",
    ['npcs'] = { "左全", "zuoquan" },
    ['tags'] = { "nojob" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 1984,
    ['desc'] = "一个宽大山谷, 群山环绕, 山顶上全是白闪闪的积雪, 山谷南方有两个山洞。",
    ['exits'] = { { "enter", "north" } },
    ['links'] = {
      ['enter'] = 1985,
      ['north'] = 1854
    },
    ['name'] = "大雪山山谷",
    ['npcs'] = { "央宗", "yangzong", "卓玛", "zhuoma" },
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 1985,
    ['desc'] = "空空荡荡一个山洞，倒也还算干净，尽头摆了一张石床。",
    ['exits'] = { { "out" } },
    ['items'] = { "鸟羽大氅", "dachang" },
    ['links'] = {
      ['out'] = 1984
    },
    ['name'] = "山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 1986,
    ['links'] = {
      ['jump back'] = 343
    },
    ['name'] = "牛心石",
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 1987,
    ['desc'] = "眼前豁然一亮，原来是九老洞外的一个小山坡。山坡上种满了花草，不远处是一间很简陋的小屋子。小屋旁有棵参天的大古树。古树的周围整整齐齐地排列着几个小坟堆，坟前点着香烛，终年不断。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 386
    },
    ['name'] = "小山坡",
    ['npcs'] = { "周芷若", "zhouzhiruo" },
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 1988,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 841,
    ['exits'] = { { "east", "north", "northwest", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 1995,
      ['north'] = 841,
      ['northwest'] = 840,
      ['southeast'] = 1992,
      ['southwest'] = 1990,
      ['west'] = 1989
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1989,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1988,
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 1988,
      ['south'] = 1990
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1990,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1988,
    ['exits'] = { { "east", "north", "northeast", "south" } },
    ['links'] = {
      ['east'] = 1992,
      ['north'] = 1989,
      ['northeast'] = 1988,
      ['south'] = 1991
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1991,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1990,
    ['exits'] = { { "east", "north", "northeast" } },
    ['links'] = {
      ['east'] = 1993,
      ['north'] = 1990,
      ['northeast'] = 1992
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1992,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1988,
    ['exits'] = { { "northeast", "northwest", "south", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 1995,
      ['northwest'] = 1988,
      ['south'] = 1993,
      ['southwest'] = 1991,
      ['west'] = 1990
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1993,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1992,
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 1994,
      ['north'] = 1992,
      ['west'] = 1991
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1994,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1995,
    ['exits'] = { { "north", "northeast", "west" } },
    ['links'] = {
      ['north'] = 1995,
      ['northeast'] = 1996,
      ['west'] = 1993
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1995,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1988,
    ['exits'] = { { "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['south'] = 1994,
      ['southeast'] = 1996,
      ['southwest'] = 1992,
      ['west'] = 1988
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1996,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1995,
    ['exits'] = { { "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 1995,
      ['southwest'] = 1994
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1997,
    ['links'] = {
      ['dlyidengsite-slw'] = 222
    },
    ['name'] = "庙后石室",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 1998,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 841,
    ['exits'] = { { "east", "north", "northeast", "northwest", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 2005,
      ['north'] = 2002,
      ['northeast'] = 2004,
      ['northwest'] = 2001,
      ['southeast'] = 841,
      ['southwest'] = 840,
      ['west'] = 1999
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 1999,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1998,
    ['exits'] = { { "east", "north", "northwest" } },
    ['links'] = {
      ['east'] = 1998,
      ['north'] = 2001,
      ['northwest'] = 2000
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2000,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1999,
    ['exits'] = { { "northeast", "southeast" } },
    ['links'] = {
      ['northeast'] = 2001,
      ['southeast'] = 1999
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2001,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1998,
    ['exits'] = { { "east", "south", "southeast", "southwest" } },
    ['links'] = {
      ['east'] = 2002,
      ['south'] = 1999,
      ['southeast'] = 1998,
      ['southwest'] = 2000
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2002,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1998,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2004,
      ['north'] = 2003,
      ['south'] = 1998,
      ['west'] = 2001
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2003,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2002
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2004,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1998,
    ['exits'] = { { "northeast", "south", "southwest", "west" } },
    ['links'] = {
      ['northeast'] = 2006,
      ['south'] = 2005,
      ['southwest'] = 1998,
      ['west'] = 2002
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2005,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 1998,
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2004,
      ['west'] = 1998
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2006,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['esc'] = 2004,
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 2007,
      ['southwest'] = 2004
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2007,
    ['desc'] = "树林里生着北方常见的榆树和杨树，树木高大，遮掩得天色都黯淡了下来。无数枝叶在风中摇摆，发出奇异的响声。落叶踩下后又慢慢恢复原状，竟不留任何足迹。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2006
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2008,
    ['links'] = {
      ['up'] = 647
    },
    ['name'] = "雪坑",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2009,
    ['desc'] = "这里山石渐多，道路曲折，西方一座白色山峰巍然耸立。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1828,
      ['west'] = 2010
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2010,
    ['desc'] = "此处地势群山围绕，中间一座白玉高峰参天而起。只见玉峰隐隐泛彩，奇丽无伦。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 1828,
      ['west'] = 1796
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2011,
    ['desc'] = "道路不知已有多少年无人行走，有些地方长草比人还高，有些地方又全被沙堆阻塞。路径愈走愈狭，两旁山石壁立，这条路显是人工凿出来的。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3005,
      ['west'] = 2012
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2012,
    ['desc'] = "这里道路骤陡，一线天光从石壁之间照射下来，阴气森森，寒意逼人。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2011,
      ['west'] = 2013
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2013,
    ['links'] = {
      ['east'] = 2012,
      ['west'] = 2014
    },
    ['name'] = "古城郊野",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2014,
    ['desc'] = "这地方极是干燥，草木不生，屋中物品虽然经历了不知多少年月，但大部仍然完好。沿路只见遍地白骨，刀枪剑戟，到处乱丢。像是经过了一场大战，全城居民都给敌人杀光一般。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2013,
      ['west'] = 2015
    },
    ['name'] = "古城",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2015,
    ['desc'] = "城中道路曲折如迷宫，令人眼花缭乱。路上屋子多已朽坏，景象奇特可怖，透着一股寂静的气氛。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2014,
      ['north'] = 2016,
      ['west'] = 2017
    },
    ['name'] = "古城",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2016,
    ['links'] = {
      ['south'] = 2015
    },
    ['name'] = "古城破屋",
    ['npcs'] = { "小猴子", "monkey", "蝙蝠", "bianfu" },
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2017,
    ['links'] = {
      ['east'] = 2015,
      ['jump up'] = 2030
    },
    ['name'] = "白玉峰山脚",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2018,
    ['desc'] = "只见四周是浩荡江水，无数纤夫拖拉大船沿岸苦行。一名年轻力壮的小伙子操着木桨，汗流浃背地划着船。",
    ['links'] = {
      ['out1365'] = 1365,
      ['out1554'] = 1554
    },
    ['name'] = "江船",
    ['tags'] = { "nojob" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 2019,
    ['desc'] = "一条仅可容身的狭长通道，刀剑四散，到处都是骸骨。尽处一道玉石巨门上刀痕累累，斑驳凹凸。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2020
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2020,
    ['links'] = {
      ['north'] = 2021,
      ['south'] = 2019
    },
    ['name'] = "大殿门口",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2021,
    ['links'] = {
      ['north'] = 2022,
      ['south'] = 2020
    },
    ['name'] = "白玉峰大殿",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2022,
    ['links'] = {
      ['north'] = 2023,
      ['south'] = 2021
    },
    ['name'] = "殿堂",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2023,
    ['desc'] = "一处狭小的通道，转弯处有一扇小门。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 2022,
      ['west'] = 2024
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2024,
    ['links'] = {
      ['east'] = 2023
    },
    ['name'] = "玉室",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2025,
    ['desc'] = "一条向下曲折盘旋的通道。",
    ['exits'] = { { "eastdown" } },
    ['links'] = {
      ['eastdown'] = 2026
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2026,
    ['desc'] = "一条向下曲折盘旋的通道。",
    ['exits'] = { { "westdown", "westup" } },
    ['links'] = {
      ['westdown'] = 2027,
      ['westup'] = 2025
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2027,
    ['desc'] = "一条向下曲折盘旋的通道。",
    ['exits'] = { { "eastdown", "eastup" } },
    ['links'] = {
      ['eastdown'] = 2028,
      ['eastup'] = 2026
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2028,
    ['desc'] = "密道至此已是尽头，前方似乎有一线光亮。",
    ['exits'] = { { "out", "westup" } },
    ['links'] = {
      ['out'] = 2029,
      ['westup'] = 2027
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2029,
    ['links'] = {
      ['east'] = 2036
    },
    ['name'] = "翡翠池",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2030,
    ['desc'] = "这是白玉峰的山壁上一的处凸岩，山壁上似乎有个洞口。",
    ['exits'] = { {}, { "enter" } },
    ['links'] = {
      ['dive cave;enter'] = 2031
    },
    ['name'] = "白玉峰山壁",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2031,
    ['desc'] = "这是白玉峰壁上的山洞，向内下去到地有十七八丈高，峰内地面远比外面的为低。洞旁有许多凹凸不平的山岩。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['tie stone;climb down'] = 2032
    },
    ['name'] = "白玉峰山壁",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2032,
    ['links'] = {
      ['north'] = 2033
    },
    ['name'] = "山腹石室",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2033,
    ['desc'] = "一条长长的通道，四周白玉壁上映出你的影子。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2034,
      ['south'] = 2032
    },
    ['name'] = "白玉通道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2034,
    ['desc'] = "一条长长的通道，四周白玉壁上映出你的影子。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2035,
      ['south'] = 2033
    },
    ['name'] = "白玉通道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2035,
    ['desc'] = "一条长长的甬道，前面山石阻路，尽头处有一道石门。只见尽头处闪闪生光，似有一堆黄金。走近看时，却是一副黄金盔甲，甲胄中是一堆枯骨。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['look skeleton;'] = 2019,
      ['south'] = 2034
    },
    ['name'] = "白玉通道",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2036,
    ['links'] = {
      ['east'] = 2017,
      ['west'] = 1829
    },
    ['name'] = "後山小路",
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 2037,
    ['desc'] = "这是华山男弟子的休息室。窗明几净，摆设简单。靠墙设有几张木床，近门处放着一张桌子。西边连着练功房。",
    ['exits'] = { { "west" }, { "north" }, { "west", "north" }, {} },
    ['links'] = {
      ['open door;north'] = 888,
      ['open west;west'] = 886
    },
    ['name'] = "男弟子休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2038,
    ['desc'] = "这是华山女弟子的休息室。窗明几净，摆设简单。靠墙设有几张木床，近门处放着一张桌子。左首有个梳妆台。东边连着练功房。",
    ['exits'] = { { "east" }, { "north" }, { "east", "north" }, {} },
    ['links'] = {
      ['open door;north'] = 882,
      ['open east;east'] = 884
    },
    ['name'] = "女弟子休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2039,
    ['desc'] = "这里一片漆黑，一股令人发呕的腐霉味扑鼻而来，爬虫蠕动的唏嗦声则依旧清晰。你往四壁摸去，隐隐约约地感觉到上面有许多凹凹凸凸的图形。",
    ['exits'] = { { "up" }, {} },
    ['links'] = {
      ['open door;up'] = 2040
    },
    ['name'] = "密室",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 2040,
    ['desc'] = "这里伸手不见五指，只能听到唏唏嗦唢爬虫蠕动的声音。黑暗中声音有些空洞，地面好象还有秘密。",
    ['exits'] = { { "south" }, { "south", "down" } },
    ['links'] = {
      ['open door;down'] = 2039,
      ['south'] = 2041
    },
    ['name'] = "密窖",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 2041,
    ['desc'] = "这里伸手不见五指，只能听到唏唏嗦唢爬虫蠕动的声音。头顶上的石板似乎有些接缝，似乎可以推开上去。",
    ['exits'] = { { "north", "up" }, { "north" } },
    ['links'] = {
      ['north'] = 2040,
      ['open door;up'] = 1801
    },
    ['name'] = "密窖",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 2042,
    ['links'] = {
      ['north'] = 971
    },
    ['name'] = "内宅",
    ['npcs'] = { "李沅芷", "liyuanzhi", "余鱼同", "yuyutong" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 2043,
    ['items'] = { "令牌", "lingpai" },
    ['links'] = {
      ['east'] = 971
    },
    ['name'] = "西厅",
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 2044,
    ['links'] = {
      ['west'] = 971
    },
    ['name'] = "东厅",
    ['npcs'] = { "王道乾", "wangdaoqian", "谭友纪", "tanyouji" },
    ['tags'] = { "nojob" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 2045,
    ['links'] = {
      ['out'] = 386
    },
    ['name'] = "九老洞",
    ['npcs'] = { "蝙蝠", "bianfu" },
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 2046,
    ['links'] = {
      ['east'] = 2047,
      ['west'] = 1091
    },
    ['name'] = "湖滨",
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 2047,
    ['links'] = {
      ['east'] = 2048,
      ['west'] = 2046
    },
    ['name'] = "太湖渔村",
    ['npcs'] = { "风波恶", "fengboe" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2048,
    ['desc'] = "这里是慕容家的家仆和丫鬟出入太湖的水上码头，只见人们来来往往，一个个风尘仆仆，码头边的老船夫见到你走过来，马上笑呵呵的迎了上去。价格表(sign)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['qu mantuo'] = 3031,
      ['qu murong'] = 2526,
      ['west'] = 2047
    },
    ['name'] = "码头",
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2049,
    ['links'] = {
      ['north'] = 2050,
      ['yell boat;enter'] = 2343
    },
    ['name'] = "小岛边",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2050,
    ['desc'] = "这里是慕容的大门只看这门就知道里面一定很气派,抬头看去只见门楣上书「琴韵小筑」四字只见这字写的是龙飞凤舞并不拘泥与成法似乎使用将某种上乘武功融会其中.",
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['kill gongye qian;enter'] = 2051,
      ['south'] = 2049
    },
    ['name'] = "大门",
    ['npcs'] = { "公冶乾", "gongyeqian" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2051,
    ['links'] = {
      ['east'] = 2052,
      ['north'] = 2058,
      ['out'] = 2050
    },
    ['name'] = "琴韵小路",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2052,
    ['desc'] = "这是一条曲曲弯弯的小路，用鹅卵石铺成，两边种着许多柳树，透过柳树，你可以看到几处山石花木。",
    ['exits'] = { { "east", "northeast", "west" } },
    ['links'] = {
      ['east'] = 2053,
      ['northeast'] = 2054,
      ['west'] = 2051
    },
    ['name'] = "小路",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2053,
    ['links'] = {
      ['tan qin'] = 2563,
      ['west'] = 2052
    },
    ['name'] = "听雨居",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2054,
    ['desc'] = "一座小青石桥，栏杆上雕着许多燕子徘徊的花纹，桥的东南端隐隐有一座小木屋。站在桥上，你觉的心旷神怡，久久不愿离去",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 2055,
      ['southwest'] = 2052
    },
    ['name'] = "小石桥",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2055,
    ['desc'] = "这里是燕子坞的练武场，四周放满了十八般兵器，传说慕容氏通晓天下武技，可能此言不虚。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2056,
      ['south'] = 2054
    },
    ['name'] = "练武场",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2056,
    ['desc'] = "这里是燕子坞的练武场，四周放满了十八般兵器，传说慕容氏通晓天下武技，可能此言不虚。北边空地有一张石桌,桌面上仿佛依稀有点浅浅的指痕。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2057,
      ['west'] = 2055
    },
    ['name'] = "练武场",
    ['npcs'] = { "包不同", "baobutong" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2057,
    ['desc'] = "这间私塾是为慕容氏弟子的家眷开设的，聘请了一个外地口音的老秀才授课。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2056
    },
    ['name'] = "私塾",
    ['npcs'] = { "老秀才", "laoxiucai" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2058,
    ['links'] = {
      ['north'] = 2059,
      ['south'] = 2051
    },
    ['name'] = "琴韵小居",
    ['npcs'] = { "阿碧", "abi" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2059,
    ['desc'] = "这是一个不大的天井，地面铺着一块块小小的青砖(zhuan)，西面是一间不大的女室，东面是男室，看来是给这里的使女及男仆居住的。北面是一个门厅。估计后面就是内室了。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2060,
      ['north'] = 2061,
      ['south'] = 2058
    },
    ['name'] = "天井",
    ['npcs'] = { "婢女", "shinu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2060,
    ['desc'] = "这里是慕容的兵器库，墙边的兵器架上陈列着许多长剑，短剑和竹剑。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2059
    },
    ['name'] = "库房",
    ['npcs'] = { "长剑", "changjian", "木刀", "mudao", "短剑", "duanjian" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2061,
    ['desc'] = "这间客厅是慕容门下弟子专用的会客厅。慕容氏先辈为大燕国的国君，故门下不乏高人。大燕亡国后，慕容氏虽混迹江湖，但复国之梦未灭。门下弟子也频频出现于江湖。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2062,
      ['south'] = 2059
    },
    ['name'] = "内厅",
    ['npcs'] = { "邓百川", "dengbaichuan" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2062,
    ['desc'] = "江南大户人家的房屋多为三进三重结构，第一进大多是门房及仆人们生活居住的场所，第二进为会客议事的地方，第三进则是内眷生活区，第三进之后一般还有后花院。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2063,
      ['north'] = 2064,
      ['south'] = 2061,
      ['west'] = 2923
    },
    ['name'] = "天井",
    ['npcs'] = { "婢女", "shinu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2063,
    ['links'] = {
      ['west'] = 2062
    },
    ['name'] = "男休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2064,
    ['desc'] = "你一走进内室，就闻到一股脂粉味，看来已经来到内眷居住的地方。你色心稍起，偷偷打量了一下四周，见床沿放着一两件短衣，色彩甚是淡雅。",
    ['exits'] = { { "east", "north", "northwest", "south", "west" } },
    ['links'] = {
      ['east'] = 2066,
      ['north'] = 2068,
      ['northwest'] = 2067,
      ['south'] = 2062,
      ['west'] = 2065
    },
    ['name'] = "内室",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2065,
    ['links'] = {
      ['east'] = 2064
    },
    ['name'] = "女红间",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2066,
    ['desc'] = "卧室很整洁。靠窗是一张圆桌，三四把红木座椅团团而靠。见你进来，一个八九岁的女童正诧异地盯着你看，目光中流露出一丝怒意。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2064
    },
    ['name'] = "卧室",
    ['npcs'] = { "小童", "xiaotong" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2067,
    ['desc'] = "书房里挂着很多长兵器，看来主人文武双全。你有些猜不透这里究竟是谁的住处。",
    ['exits'] = { { "southeast" } },
    ['links'] = {
      ['southeast'] = 2064
    },
    ['name'] = "书房",
    ['npcs'] = { "慕容复", "murongfu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2068,
    ['links'] = {
      ['east'] = 2069,
      ['south'] = 2064,
      ['west'] = 2070
    },
    ['name'] = "前庄花园",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2069,
    ['links'] = {
      ['west'] = 2068
    },
    ['name'] = "池塘畔",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2070,
    ['desc'] = "这是通往湖中小亭的木桥，从这望去湖面碧波荡漾，景色宜人。木桥的扶手上雕刻着一尊尊小木头狮子，让人爱不释手。木桥往西面走能够看到一座湖中小亭。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2068,
      ['west'] = 2071
    },
    ['name'] = "木桥",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2071,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，东面是一座小坟。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 2070,
      ['north'] = 2072,
      ['south'] = 2073
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2072,
    ['links'] = {
      ['south'] = 2071
    },
    ['name'] = "观星台",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2073,
    ['links'] = {
      ['north'] = 2071
    },
    ['name'] = "碧水亭",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2074,
    ['desc'] = "这是曼佗罗山庄的一个小码头，从这里上船可以到达慕容世家的领地，武林中的英雄豪杰们都十分仰慕闻名天下的燕子坞，因为那里是无人不知无人不晓的“以彼之道，还施彼身”的发源地，而慕容世家一代就是住在那里。岸边有一位老船夫，专门载着去燕子坞的武林人士，他一见你走过来，不敢怠慢，带着笑脸连忙迎上前去。在岸边有一块牌子(paizi)。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2075,
      ['qu matou'] = 3030,
      ['qu xiaozhu'] = 2664
    },
    ['name'] = "岸边",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2075,
    ['links'] = {
      ['north'] = 2076,
      ['south'] = 2074
    },
    ['name'] = "曼陀山庄",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2076,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，南面是小径的延伸。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2077,
      ['south'] = 2075
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2077,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，南面是小径的延伸。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2078,
      ['south'] = 2076
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2078,
    ['links'] = {
      ['enter'] = 2082,
      ['south'] = 2077,
      ['west'] = 2079
    },
    ['name'] = "庄门",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2079,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两本还算不错, 却也栽种不得其法。东面就是庄门了。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2078,
      ['west'] = 2080
    },
    ['name'] = "花丛中",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2080,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两本还算不错, 却也栽种不得其法。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 2079,
      ['north'] = 2081
    },
    ['name'] = "花丛中",
    ['npcs'] = { "抓破美人脸", "十八学士", "flower" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2081,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两本还算不错, 却也栽种不得其法。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2080
    },
    ['name'] = "花丛中",
    ['npcs'] = { "抓破美人脸", "十八学士", "flower" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2082,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两本还算不错, 却也栽种不得其法。",
    ['exits'] = { { "east", "out", "west" } },
    ['links'] = {
      ['east'] = 2084,
      ['out'] = 2078,
      ['west'] = 2083
    },
    ['name'] = "花丛中",
    ['npcs'] = { "落第秀才", "抓破美人脸", "flower" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2083,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两本还算不错, 却也栽种不得其法。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2082
    },
    ['name'] = "花丛中",
    ['npcs'] = { "八仙过海", "落第秀才", "flower" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2084,
    ['desc'] = "你信步观赏, 只见花林中除山茶花外更无别样花卉, 连最常见的牵牛花,月月红, 蔷薇之类也是一朵都无。走出数十丈后, 只见山茶品种渐多, 偶而也有一两种还算不错, 却也栽种不得其法。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 2085,
      ['west'] = 2082
    },
    ['name'] = "花丛中",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2085,
    ['desc'] = "这里是曼陀罗山庄的前院, 只见一个个丫环, 卑女人来人往穿梭不息, 而且个个步法轻灵, 显然武功不弱！院子的东面是一个小石桥，南面是一条长廊。往西走就到了庄门。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 2086,
      ['north'] = 2084
    },
    ['name'] = "前院",
    ['npcs'] = { "婢女", "shinu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2086,
    ['desc'] = "这是一座小小的白石拱桥。桥下碧绿的湖水正荡着微波。石桥的东面是一条鹅卵石铺成的小径，西面是曼佗罗山庄的前院。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2087,
      ['west'] = 2085
    },
    ['name'] = "小石桥",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2087,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，往北面看去是一片柳树林，南面是一条长廊。东面是小径的延伸。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2088,
      ['north'] = 2090,
      ['south'] = 2095,
      ['west'] = 2086
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2088,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，往北面看去是一片柳树林，南面和东面是小径的延伸。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2089,
      ['north'] = 2091,
      ['south'] = 2097,
      ['west'] = 2087
    },
    ['name'] = "小径",
    ['npcs'] = { "婢女", "shinu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2089,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，往北面看去是一片柳树林，东面是一座小水池，南面是一条长廊。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2094,
      ['north'] = 2092,
      ['south'] = 2099,
      ['west'] = 2088
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2090,
    ['desc'] = "这是一片碧绿的柳树林，一片碧绿的颜色，柳树看上去枝叶茂盛，树上几只小鸟唧唧喳喳的叫个不停，柳条随着微风轻轻摆动。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2091,
      ['south'] = 2087
    },
    ['name'] = "柳树林",
    ['npcs'] = { "柳条", "liutiao" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2091,
    ['desc'] = "这是一片碧绿的柳树林，一片碧绿的颜色，柳树看上去枝叶茂盛，树上几只小鸟唧唧喳喳的叫个不停，柳条随着微风轻轻摆动。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2092,
      ['north'] = 2093,
      ['south'] = 2088,
      ['west'] = 2090
    },
    ['name'] = "柳树林",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2092,
    ['desc'] = "这是一片碧绿的柳树林，一片碧绿的颜色，柳树看上去枝叶茂盛，树上几只小鸟唧唧喳喳的叫个不停，柳条随着微风轻轻摆动。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 2089,
      ['west'] = 2091
    },
    ['name'] = "柳树林",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2093,
    ['desc'] = "这是一片碧绿的柳树林，草地中间有两棵大树(tree)，看上去枝叶茂盛，树上几只小鸟唧唧喳喳的叫个不停。",
    ['exits'] = { { "south" } },
    ['items'] = { "小树枝", "xiaoshuzhi" },
    ['links'] = {
      ['south'] = 2091
    },
    ['name'] = "柳树林",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2094,
    ['desc'] = "这是一大水池。一阵微风吹过，水中菏叶随风在水面上漂浮, 水面(mian)碧波涌起，妙不可言。水池中央有一座假山，其中的石洞是很多的，使人忍不住想探个究竟。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2089
    },
    ['name'] = "水池",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2095,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，不敢有一点怠慢。北面是一条小径，南面是长廊的延伸。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2087,
      ['south'] = 2096
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2096,
    ['desc'] = "这是一间厢房, 里面摆设简单, 只有一张床, 一张书桌和一把椅子。你可以在这里休息减轻疲劳.",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2095
    },
    ['name'] = "厢房",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2097,
    ['desc'] = "一条曲曲折折用鹅卵石铺成的小径, 路两旁绿柳成阴, 一处处山石花木点缀在其中。你走在石地上，啪嗒啪嗒的发出清脆的响声，往北面看去是一片柳树林，南面是后院，北面是一条小径。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2088,
      ['south'] = 2098
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2098,
    ['desc'] = "穿过一个半月形的拱门, 你来到一座小楼之前。小楼檐下一块匾额, 写着: \"云锦楼\" 三个墨绿毫字, 楼下前后左右种的都是茶花。但这些茶花都不过是三四流货色, 和这精致的楼阁亭榭相比, 未免不衬。左右面是一条长廊，南面是云锦楼。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 2108,
      ['north'] = 2097,
      ['south'] = 2102
    },
    ['name'] = "后院",
    ['npcs'] = { "仆人", "puren" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2099,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，不敢有一点怠慢。北面是一条小径，南面和东面是长廊的延伸。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 2100,
      ['north'] = 2089,
      ['south'] = 2108
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2100,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，不敢有一点怠慢。东面是一座小亭子。",
    ['exits'] = { { "eastup", "west" } },
    ['links'] = {
      ['eastup'] = 2101,
      ['west'] = 2099
    },
    ['name'] = "长廊",
    ['npcs'] = { "婢女", "shinu" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2101,
    ['links'] = {
      ['westdown'] = 2100
    },
    ['name'] = "亭子",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2102,
    ['links'] = {
      ['east'] = 2107,
      ['kill wang furen;up'] = 2103,
      ['north'] = 2098,
      ['south'] = 2104
    },
    ['name'] = "云锦楼",
    ['npcs'] = { "王夫人", "wangfuren" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2103,
    ['links'] = {
      ['down'] = 2102
    },
    ['name'] = "藏书阁",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2104,
    ['links'] = {
      ['east'] = 2106,
      ['north'] = 2102,
      ['west'] = 2105
    },
    ['name'] = "后花园",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2105,
    ['links'] = {
      ['east'] = 2104
    },
    ['name'] = "花肥房",
    ['npcs'] = { "严妈妈", "yanmama" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2106,
    ['links'] = {
      ['west'] = 2104
    },
    ['name'] = "杂货室",
    ['npcs'] = { "兵器架", "bingqijia" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2107,
    ['desc'] = "你走进这间小小的厅室, 看到里面放着一张紫檀木茶几和几张湘妃竹椅子，紫檀木的茶几上摆放着茶壶和几只白玉杯，专供客人饮用。你忍不住想坐在竹椅上，让疲惫的身心得到充分的休息。",
    ['exits'] = { { "east", "north", "west" } },
    ['items'] = { "葡萄", "putao", "桂圆", "guiyuan", "香茶", "tea" },
    ['links'] = {
      ['east'] = 2109,
      ['north'] = 2108,
      ['west'] = 2102
    },
    ['name'] = "客厅",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2108,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，东面是长廊的延伸，南面是客厅，西面就是后院。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2099,
      ['south'] = 2107,
      ['west'] = 2098
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2109,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，南面是长廊的延伸。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['kill jia ding;east'] = 2112,
      ['south'] = 2110,
      ['west'] = 2107
    },
    ['name'] = "长廊",
    ['npcs'] = { "家丁", "jiading" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2110,
    ['desc'] = "这是一条长廊，上面画着江南秀美的工笔画。绿色的柱子朱红色的琉璃瓦，使得你不由得对江南艺术工匠的创造惊叹不已。在长廊里面，丫鬟、家丁们走来走去，都忙着自己的事情，西面是一间客厅，南面是长廊的延伸。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['kill ya huan;east'] = 2111,
      ['north'] = 2109
    },
    ['name'] = "长廊",
    ['npcs'] = { "丫鬟", "yahuan" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2111,
    ['links'] = {
      ['jump window'] = 3038,
      ['west'] = 2110
    },
    ['name'] = "闺房",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2112,
    ['desc'] = "这是一间小厨房, 虽然不大, 但是锅碗瓢盆, 油盐酱醋, 到很奇全。灶台上堆满了新鲜瓜果蔬菜, 活鱼活虾, 不仅不脏不乱, 还十分干净整齐。",
    ['exits'] = { { "west" } },
    ['items'] = { "翡翠鱼圆", "feicuiyuyuan", "龙井菜叶鸡", "longjingcaiyeji", "梅花糟鸭", "meihuazaoji" },
    ['links'] = {
      ['west'] = 2109
    },
    ['name'] = "厨房",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2113,
    ['desc'] = "你来到了川鄂交界的小路上，偶尔会有人骑着马匆匆而过，卷起飞扬的尘土。西边是通向故蜀成都的大道，往东北则进入湖北。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 609,
      ['west'] = 2119
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2114,
    ['desc'] = "这是一条尘土飞扬的小路，因为四川自古就是富庶之地，所以放眼望去，四周的田垅里郁郁青青。远处有座大山，凝目望去但见秀丽雄奇，莫非就是有名的峨嵋山吗？再往西北就快到进藏的驿道了。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 2139,
      ['south'] = 610
    },
    ['name'] = "土路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2115,
    ['desc'] = "一条山路蜿蜒在山间。向西望去，可以见到大雪山的银色的雪顶在熠熠生辉。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2116,
      ['westup'] = 944
    },
    ['name'] = "山路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2116,
    ['desc'] = "川西多是崇山峻岭，交通不便。一条山路蜿蜒在山间，连接着藏边和中原。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2117,
      ['westup'] = 2115
    },
    ['name'] = "山路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2117,
    ['desc'] = "这是一条尘土飞扬的小路，因为四川自古就是富庶之地，所以放眼望去，四周的田垅里郁郁青青。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2118,
      ['westup'] = 2116
    },
    ['name'] = "土路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2118,
    ['desc'] = "这是一条尘土飞扬的小路，因为四川自古就是富庶之地，所以放眼望去，四周的田垅里郁郁青青。这里是川中，东北十几里处就是著名的蜀都成都了。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 2130,
      ['westup'] = 2117
    },
    ['name'] = "土路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2119,
    ['desc'] = "这是一条由青石铺成的大道，西南边通向四川的中部，东面不远处就是川鄂交界的地方了。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 2113,
      ['southwest'] = 2120
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2120,
    ['desc'] = "这是一条由青石铺成的大道，西南边通向四川的中部，向东北走可以去到湖北。南面一直通向南疆大理。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 2119,
      ['southwest'] = 2121
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2121,
    ['desc'] = "这是一条由青石铺成的大道，西边通向著名的蜀都成都了，向东北走可以去到湖北。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['west'] = 2122
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2122,
    ['links'] = {
      ['north'] = 2152,
      ['west'] = 2123
    },
    ['name'] = "大东门",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2123,
    ['desc'] = "你走在东大街上，踩着坚实的青石板地面。东边是东城门，可以听到守城官兵的吆喝声。西边是蜀都大道，那边一派肃静。原来是因为提督府在那头。南北是一条宽直的大道。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2122,
      ['north'] = 2155,
      ['south'] = 2153,
      ['west'] = 2124
    },
    ['name'] = "东大街",
    ['npcs'] = { "流氓", "liumang", "流氓头", "liumangtou" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2124,
    ['desc'] = "这里是蜀都大道，向西就可以到提督府了。过往的车马卷起阵阵尘土，来去的官差阵步如飞，有一些官兵在路上巡哨。你感到一点点害怕，真后悔拐进这里来。",
    ['exits'] = { { "east", "west" }, { "east", "west", "gate" } },
    ['links'] = {
      ['east'] = 2123,
      ['west'] = 2125
    },
    ['name'] = "蜀都大道",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2125,
    ['links'] = {
      ['east'] = 2124,
      ['north'] = 2146,
      ['south'] = 2140,
      ['west'] = 2126
    },
    ['name'] = "蜀都广场",
    ['npcs'] = { "武将", "wujiang" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2126,
    ['desc'] = "这里是蜀都大道，它横贯整个锦官城。向东就可以到提督府了。平头百姓少了，路上大多是有头有脸的爷们。几个官兵顶盔贯甲打量着过往行人。",
    ['exits'] = { { "west", "east" }, { "west", "east", "enter" } },
    ['links'] = {
      ['east'] = 2125,
      ['west'] = 2127
    },
    ['name'] = "蜀都大道",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2127,
    ['desc'] = "一条青石铺成的大道通向南北。路上行人络绎不绝，只见南面不远处的古树下有一个简陋的摊子，摊子一角的招牌在风中摇晃着，上面写着“诸葛再世”，居然也围了一堆人。往西就是西门了，东边是蜀都大道。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2126,
      ['north'] = 2144,
      ['south'] = 2131,
      ['west'] = 2128
    },
    ['name'] = "西大街",
    ['npcs'] = { "趟子手", "tangzishou" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2128,
    ['links'] = {
      ['east'] = 2127,
      ['west'] = 2129
    },
    ['name'] = "大西门",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2129,
    ['desc'] = "这是一条由青石铺成的大道，东边不远就是著名的蜀都成都了。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2128,
      ['west'] = 2130
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2130,
    ['desc'] = "这是一条由青石铺成的大道，东边几里处就是著名的蜀都成都了。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2129,
      ['west'] = 2118
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2131,
    ['desc'] = "你正走在成都府的西大街上，这是一条宽敞开阔的大路，往北面一直延伸。路上行人来来往往，好不热闹。小商小贩常在这里做些小买卖，常常可见有人骑着高头大马穿行其间。西南边却显得特别清静，好象是个清幽所在，东南方向通往南大街。",
    ['exits'] = { { "north", "southeast", "southwest" } },
    ['links'] = {
      ['north'] = 2127,
      ['southeast'] = 2133,
      ['southwest'] = 2132
    },
    ['name'] = "西大街",
    ['npcs'] = { "流氓", "liumang" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2132,
    ['links'] = {
      ['northeast'] = 2131
    },
    ['name'] = "青羊宫",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2133,
    ['desc'] = "你走在南大街坚实的青石板地面上，各色人等往来其中，很是喧闹。有时你可能会见到一些江湖装束的人物，他们口音各异，服饰也五花八门，可是中气都很足，可不是好惹的。往东长长的大道就是南大街。西南方是个很巍峨的建筑群，人进人出，十分热闹。西北通往西大街。",
    ['exits'] = { { "east", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 2137,
      ['northwest'] = 2131,
      ['southwest'] = 2134
    },
    ['name'] = "南大街",
    ['npcs'] = { "刀客", "daoke", "剑客", "jianke" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2134,
    ['links'] = {
      ['north'] = 2135,
      ['northeast'] = 2133
    },
    ['name'] = "武侯祠大门",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2135,
    ['links'] = {
      ['northup'] = 2136,
      ['south'] = 2134
    },
    ['name'] = "刘备殿",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2136,
    ['links'] = {
      ['southdown'] = 2135
    },
    ['name'] = "诸葛亮殿",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2137,
    ['desc'] = "你正走在成都府的南大街上，这是一条宽敞开阔的大路，一直向两边延伸。路上行人来来往往，好不热闹。一些小商小贩常在这里做些小买卖。南面是南门，北边一条大道名叫提督街，你一看就知到为啥那麽安静了。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2141,
      ['north'] = 2140,
      ['south'] = 2138,
      ['west'] = 2133
    },
    ['name'] = "南大街",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2138,
    ['links'] = {
      ['north'] = 2137,
      ['south'] = 2139
    },
    ['name'] = "大南门",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2139,
    ['desc'] = "这是一条由青石铺成的大道，北边就是著名的蜀都成都的大南门了。西南有条土路。",
    ['exits'] = { { "north", "southwest" } },
    ['links'] = {
      ['north'] = 2138,
      ['southwest'] = 2114
    },
    ['name'] = "大道",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2140,
    ['links'] = {
      ['north'] = 2125,
      ['south'] = 2137
    },
    ['name'] = "提督街",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2141,
    ['desc'] = "你走在南大街上，踩着坚实的青石板地面。这里显得热闹多了。东北方向是东大街，往西一直走都是南大街。东南方向传来阵阵喧闹，那里有个客店，杏帘分明: 锦城驿。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 2142,
      ['west'] = 2137
    },
    ['name'] = "南大街",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2142,
    ['links'] = {
      ['northwest'] = 2141,
      ['up'] = 2143
    },
    ['name'] = "锦城驿",
    ['npcs'] = { "店小二", "xiaoer" },
    ['tags'] = { "safe" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2143,
    ['links'] = {
      ['down'] = 2142
    },
    ['name'] = "锦城驿二楼",
    ['tags'] = { "nojob" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2144,
    ['desc'] = "你不知不觉地就来到了成都西北角，从这里往北望，显得格外冷清。青石大道上只有零零落落的几个人，在慢悠悠闲逛。往南是西大街，东北方向是另一条大街，西北角有个好大的药店，卖一些武林中人常用的药，唐门弟子常来此配药。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 2145,
      ['south'] = 2127
    },
    ['name'] = "西大街",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2145,
    ['links'] = {
      ['southeast'] = 2144
    },
    ['name'] = "济世堂药店",
    ['npcs'] = { "药店伙计", "yaodianhuoji" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2146,
    ['links'] = {
      ['east'] = 2148,
      ['north'] = 2147,
      ['south'] = 2125
    },
    ['name'] = "提督府门",
    ['npcs'] = { "亲兵", "qinbing" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2147,
    ['links'] = {
      ['south'] = 2146
    },
    ['name'] = "提督府",
    ['npcs'] = { "亲兵", "qinbing", "侍从", "shicong", "吴天德", "wutiande" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2148,
    ['desc'] = "这是靠近成都北门城墙跟的一条小路。东边折向东南，西边是提督府。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2149,
      ['west'] = 2146
    },
    ['name'] = "城跟路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2149,
    ['desc'] = "这是靠近成都北门城墙跟的一条小路。西边不远处就是北大街。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 2150,
      ['west'] = 2148
    },
    ['name'] = "城跟路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2150,
    ['desc'] = "这是成都东北城墙跟的一条小路。小路在西北边不远处折而向西，在东南边不远处折而向南。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 2149,
      ['southeast'] = 2151
    },
    ['name'] = "城跟路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2151,
    ['desc'] = "这是靠近成都东门城墙跟的一条小路。南边不远处就是东大街。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 2150,
      ['south'] = 2152
    },
    ['name'] = "城跟路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2152,
    ['desc'] = "这是靠近成都东门城墙跟的一条小路。北边折向西北，南边是东大街。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2151,
      ['south'] = 2122
    },
    ['name'] = "城跟路",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2153,
    ['links'] = {
      ['north'] = 2123,
      ['south'] = 2154
    },
    ['name'] = "子爵府门",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2154,
    ['desc'] = "这是子爵府的大厅，装饰的十分豪华，比较奇怪的是四周的墙上挂着的不是名家字画，却是许多张棋谱，看来主人是很喜欢围棋的。一位衣着华贵的中年人坐在太师椅上，几个家丁在一旁陪侍。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2153
    },
    ['name'] = "大厅",
    ['npcs'] = { "刘好弈", "liuhaoyi" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2155,
    ['desc'] = "你走在东大街坚实的青石板地面上。南边可以通向东城门，路边有一个简陋的茶摊，一块洗得发白了的旧帆布正顶着头顶火辣辣的阳光，一张长几上放着几只大号粗瓷碗 (Wan)。碗中盛满着可口的茶水。往西北通往北大街，东北方一座大店面里传出阵阵划拳的喧闹。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 2156,
      ['south'] = 2123
    },
    ['name'] = "东大街",
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2156,
    ['links'] = {
      ['southwest'] = 2155
    },
    ['name'] = "蜀都酒楼",
    ['npcs'] = { "唐掌柜", "tang", "店小二", "xiaoer" },
    ['zone'] = "蜀中成都"
  },
{
    ['room_id'] = 2157,
    ['links'] = {
      ['southdown'] = 1455,
      ['westup'] = 2158
    },
    ['name'] = "缥缈峰山脚",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2158,
    ['links'] = {
      ['eastdown'] = 2157,
      ['westup'] = 2159
    },
    ['name'] = "断魂崖",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2159,
    ['links'] = {
      ['eastdown'] = 2158,
      ['northup'] = 2160
    },
    ['name'] = "失足岩",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2160,
    ['links'] = {
      ['southdown'] = 2159
    },
    ['name'] = "百丈涧",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2161,
    ['links'] = {
      ['eastup'] = 2162,
      ['zou tiesuo'] = 2160
    },
    ['name'] = "仙愁门",
    ['npcs'] = { "冯婆婆", "fengpopo" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2162,
    ['desc'] = "这是一条青石铺成的宽敞大道，每块青石都是长约八尺，宽约三尺，甚是整齐，堪称巧夺天工。道旁是郁郁葱葱的松树林，不时可以看到一两只松鼠蹦蹦跳跳地跃向树林深处。往北望去，一座巨大的石堡巍然耸立。",
    ['exits'] = { { "north", "westdown" } },
    ['links'] = {
      ['north'] = 2163,
      ['westdown'] = 2161
    },
    ['name'] = "青石大道",
    ['npcs'] = { "松鼠", "songshu" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2163,
    ['desc'] = "这是一条青石铺成的宽敞大道，每块青石都是长约八尺，宽约三尺，甚是整齐，堪称巧夺天工。道旁是郁郁葱葱的松树林，不时可以看到一两只松鼠蹦蹦跳跳地跃向树林深处。往北望去，一座巨大的石堡巍然耸立。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2164,
      ['south'] = 2162
    },
    ['name'] = "青石大道",
    ['npcs'] = { "周婆婆", "zhoupopo", "松鼠", "songshu" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2164,
    ['links'] = {
      ['north'] = 2165,
      ['south'] = 2163
    },
    ['name'] = "独尊厅大门",
    ['npcs'] = { "兰剑", "lanjian", "梅剑", "meijian" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2165,
    ['links'] = {
      ['north'] = 2166,
      ['south'] = 2164
    },
    ['name'] = "独尊厅",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2166,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。一阵阵花香从北边传来。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2184,
      ['north'] = 2167,
      ['south'] = 2165,
      ['west'] = 2172
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2167,
    ['desc'] = "你的眼前出现了一个美丽的花园，花园里种着一些花，花从中隐约可见飘渺的倩影，那是宫中的姐妹们在玩耍。花园中央有一座假山(jiashan)。花园的东西两头是长廊，北边有一条小道通向天山童姥修练之处。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2187,
      ['move jiashan;enter'] = 1959,
      ['north'] = 2168,
      ['south'] = 2166,
      ['west'] = 2176
    },
    ['name'] = "花园",
    ['npcs'] = { "梅花鹿", "meihualu" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2168,
    ['desc'] = "一条小道蜿延曲折地通向远方, 两旁是郁郁葱葱的树林，微风吹过，树叶发出奚索的声音。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2169,
      ['south'] = 2167
    },
    ['name'] = "小道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2169,
    ['desc'] = "一条小道蜿延曲折地通向远方, 两旁是郁郁葱葱的树林，微风吹过，树叶发出奚索的声音",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2170,
      ['south'] = 2168
    },
    ['name'] = "小道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2170,
    ['links'] = {
      ['kill shi sao;north'] = 2171,
      ['south'] = 2169
    },
    ['name'] = "闭关室大门",
    ['npcs'] = { "石嫂", "shisao" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2171,
    ['links'] = {
      ['south'] = 2170
    },
    ['name'] = "闭关室",
    ['npcs'] = { "天山童姥", "tonglao" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2172,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画(hua)，画工精巧，美不胜收，似乎与别处不同。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。西边通向大厅。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2166,
      ['west'] = 2173
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2173,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2172,
      ['north'] = 2177,
      ['west'] = 2174
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2174,
    ['links'] = {
      ['east'] = 2173,
      ['west'] = 2175
    },
    ['name'] = "藕香榭",
    ['npcs'] = { "陆嫂", "lusao" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2175,
    ['desc'] = "这里是灵鹫宫的柴房，墙角堆着一捆捆的干柴，低矮的墙壁已经发黑，显示着岁月的沧桑。房中醒目的位置有一块牌子（paizi）。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2174
    },
    ['name'] = "柴房",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2176,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画(hua)，画工精巧，美不胜收，似乎与别处不同。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。西边通向大厅。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2167,
      ['west'] = 2177
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2177,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊西面是兵器库。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2176,
      ['north'] = 2179,
      ['south'] = 2173,
      ['west'] = 2178
    },
    ['name'] = "画廊",
    ['npcs'] = { "裘婆婆", "qiupopo" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2178,
    ['links'] = {
      ['east'] = 2177
    },
    ['name'] = "蓼风轩",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2179,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 2182,
      ['south'] = 2177,
      ['west'] = 2180
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2180,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。西面是天山童姥关押犯人的地方，那里是本派禁地，没有童姥的许可，谁也不能进去。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2179,
      ['west'] = 2181
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2181,
    ['links'] = {
      ['east'] = 2180
    },
    ['name'] = "囚室大门",
    ['npcs'] = { "菊剑", "jujian" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2182,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊东面通往书房。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2183,
      ['west'] = 2179
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2183,
    ['links'] = {
      ['west'] = 2182
    },
    ['name'] = "书房大门",
    ['npcs'] = { "竹剑", "zhujian" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2184,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画(hua)，画工精巧，美不胜收，似乎与别处不同。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。西边通向大厅。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2185,
      ['west'] = 2166
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2185,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊东面是一间房间，里面不时传出几声女子的娇叱。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2186,
      ['north'] = 2188,
      ['west'] = 2184
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2186,
    ['links'] = {
      ['west'] = 2185
    },
    ['name'] = "戏凤阁",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2187,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画(hua)，画工精巧，美不胜收，似乎与别处不同。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。西边通向大厅。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2188,
      ['west'] = 2167
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2188,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊东面是憩凤阁，是灵鹫宫弟子休息的地方。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2189,
      ['north'] = 2190,
      ['south'] = 2185,
      ['west'] = 2187
    },
    ['name'] = "画廊",
    ['npcs'] = { "刘嫂", "liusao" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2189,
    ['links'] = {
      ['west'] = 2188
    },
    ['name'] = "憩凤阁",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2190,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2194,
      ['north'] = 2191,
      ['south'] = 2188,
      ['west'] = 2192
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2191,
    ['links'] = {
      ['south'] = 2190
    },
    ['name'] = "潇湘馆",
    ['npcs'] = { "符敏仪", "fumingyi" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2192,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊西面通往本派的练功宝地--『玄冰室』！",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2190,
      ['west'] = 2193
    },
    ['name'] = "画廊",
    ['npcs'] = { "程青霜", "chengqingshuang" },
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2193,
    ['links'] = {
      ['east'] = 2192
    },
    ['name'] = "玄冰室",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2194,
    ['desc'] = "这是一条非常精美的长廊，柱子和栏杆是用华贵的紫檀木制成，上面雕饰着美丽的图画，画工精巧，美不胜收。地板不知是用什么材料做的，走在上面毫无声息，你只感到脚下软软的，非常舒服。走廊东面通往梳妆楼。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2195,
      ['west'] = 2190
    },
    ['name'] = "画廊",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2195,
    ['links'] = {
      ['west'] = 2194
    },
    ['name'] = "缀锦阁",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2196,
    ['desc'] = "这里是天山东麓，山风从山上吹来，你冷得瑟瑟发抖。路边是一片针叶林。石壁上盛开着一朵洁白的天山雪莲，一个采药人正在采药。东面一条深涧(valley)挡住了下山的路。",
    ['exits'] = { { "westup" } },
    ['links'] = {
      ['jump valley'] = 1431,
      ['westup'] = 2197
    },
    ['name'] = "天山山路",
    ['npcs'] = { "采药人", "caiyaoren" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2197,
    ['desc'] = "这里是天山东麓，山风从山上吹来，你冷得瑟瑟发抖。路边是一片针叶林。西边望去，顶峰遥遥可见。南边有个黑黢黢的山洞(cave)。",
    ['exits'] = { { "eastdown", "enter", "westup" } },
    ['links'] = {
      ['eastdown'] = 2196,
      ['enter'] = 2198,
      ['westup'] = 2199
    },
    ['name'] = "天山山路",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2198,
    ['desc'] = "这个山洞里伸手不见五指，只有出口处透进一丝光线。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 2197
    },
    ['name'] = "山洞",
    ['npcs'] = { "摘星子", "zhaixingzi" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2199,
    ['links'] = {
      ['eastdown'] = 2197,
      ['southdown'] = 2200
    },
    ['name'] = "小峰",
    ['npcs'] = { "蝮蛇", "snake" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2200,
    ['desc'] = "山谷四周都是陡峭的绝壁，谷内稀疏地长着些矮小的灌木。西面的地上有几行足迹，东边石壁上一道裂缝通进一个山洞。",
    ['exits'] = { { "northup", "northwest" } },
    ['links'] = {
      ['northup'] = 2199,
      ['northwest'] = 2201
    },
    ['name'] = "山谷",
    ['npcs'] = { "秃鹰", "eagle" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2201,
    ['exits'] = { { "southeast" }, { "southeast", "enter" } },
    ['links'] = {
      ['open door;enter'] = 3203,
      ['southeast'] = 2200
    },
    ['name'] = "迷宫洞口",
    ['npcs'] = { "花蛛", "huazhu" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2202,
    ['desc'] = "你走着走着，突然发现你迷失了方向，你往回走的时候却发现那已不是你来的道路了，你不禁心中一阵发麻。突然你在昏黄的灯光下，隐约发现两边的汉白玉墙壁上刻着一些奇形怪状的符号(fuhao)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2204,
      ['north'] = 2205,
      ['south'] = 1962,
      ['west'] = 2203
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2203,
    ['desc'] = "你走着走着，突然发现你迷失了方向，你往回走的时候却发现那已不是你来的道路了，你不禁心中一阵发麻。突然你在昏黄的灯光下，隐约发现两边的汉白玉墙壁上刻着一些奇形怪状的符号(fuhao)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2202,
      ['north'] = 2203,
      ['south'] = 2203,
      ['west'] = 2203
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2204,
    ['desc'] = "你走着走着，突然发现你迷失了方向，你往回走的时候却发现那已不是你来的道路了，你不禁心中一阵发麻。突然你在昏黄的灯光下，隐约发现两边的汉白玉墙壁上刻着一些奇形怪状的符号(fuhao)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2204,
      ['north'] = 2204,
      ['south'] = 2204,
      ['west'] = 2202
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2205,
    ['desc'] = "你走着走着，突然发现你迷失了方向，你往回走的时候却发现那已不是你来的道路了，你不禁心中一阵发麻。突然你在昏黄的灯光下，隐约发现两边的汉白玉墙壁上刻着一些奇形怪状的符号(fuhao)。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2204,
      ['north'] = 2723,
      ['south'] = 2202,
      ['west'] = 2203
    },
    ['name'] = "密道",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2206,
    ['desc'] = "行出数里路，忽见对面绿油油的好大一片竹林，北方很少见长得这般茂密的竹林，更别提数量之大，确实罕见，林中栖息着各种鸟儿，啼声婉转，多少添了点喜气，林子中有一条小路通往后山。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2206,
      ['north'] = 2206,
      ['south'] = 2206,
      ['west'] = 2206
    },
    ['name'] = "竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2207,
    ['desc'] = "离岸渐远，四望空阔，真是莫知天地之在湖海，抑惑是湖海之在天地。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out1091'] = 1091,
      ['out1460'] = 1460
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "太湖边"
  },
{
    ['room_id'] = 2208,
    ['desc'] = "这是神龙岛的出海口，浪花拍打着礁石，发出阵阵响声，海面上一群群海鸥『欧欧..』地叫着，不时有鱼儿跃出海面，溅起层层的浪花。边上有艘大船(chuan)， 船上坐着几个船夫打扮的人，乘船可渡过大海到达海的另一端。东面是神龙岛的海滩。",
    ['exits'] = { { "south", "north", "east" }, { "south", "north", "east", "enter" } },
    ['links'] = {
      ['east'] = 2209,
      ['yell chuan;enter'] = 3033
    },
    ['name'] = "海岸",
    ['npcs'] = { "流氓", "liumang", "流氓头", "liumangtou" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2209,
    ['desc'] = "但见岸上树木苍翠，长长的海滩望不到尽头，尽是雪白的细沙，四处一片寂静，听不见一点声音，西面是大海，东面仿拂有一座山峰，两旁是望不到尽头的海滩。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2210,
      ['west'] = 2208
    },
    ['name'] = "海滩",
    ['npcs'] = { "流氓", "liumang", "流氓头", "liumangtou" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2210,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "northeast", "southeast", "west" } },
    ['links'] = {
      ['east'] = 2211,
      ['northeast'] = 2215,
      ['southeast'] = 2218,
      ['west'] = 2209
    },
    ['name'] = "树林",
    ['npcs'] = { "渔夫", "yufu" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2211,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2212,
      ['north'] = 2215,
      ['south'] = 2218,
      ['west'] = 2210
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2212,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2213,
      ['north'] = 2216,
      ['south'] = 2219,
      ['west'] = 2211
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2213,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2214,
      ['north'] = 2217,
      ['south'] = 2220,
      ['west'] = 2212
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2214,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "northwest", "southwest", "west" } },
    ['links'] = {
      ['east'] = 2221,
      ['northwest'] = 2217,
      ['southwest'] = 2220,
      ['west'] = 2213
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2215,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "south", "southwest" } },
    ['links'] = {
      ['east'] = 2216,
      ['south'] = 2211,
      ['southwest'] = 2210
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2216,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 2217,
      ['south'] = 2212,
      ['west'] = 2215
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2217,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。。",
    ['exits'] = { { "south", "southeast", "west" } },
    ['links'] = {
      ['south'] = 2213,
      ['southeast'] = 2214,
      ['west'] = 2216
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2218,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "east", "north", "northwest" } },
    ['links'] = {
      ['east'] = 2219,
      ['north'] = 2211,
      ['northwest'] = 2210
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2219,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2220,
      ['north'] = 2212,
      ['west'] = 2218
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2220,
    ['desc'] = "一片茂密的树林，地上有不少的尸体，有官兵的也有神龙教弟子的。",
    ['exits'] = { { "north", "northeast", "west" } },
    ['links'] = {
      ['north'] = 2213,
      ['northeast'] = 2214,
      ['west'] = 2219
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2221,
    ['desc'] = "脚下的细沙渐渐变成了山上的碎石，山路幽静，你闻到林中飘来的阵阵花香，真觉到了仙境。沿着山间小路前行，耳边传来阵阵鸟叫，甚是清静，你宛若置身于空明之中。北面是山坡，西面是一望无际的沙滩。",
    ['exits'] = { { "northup", "west" } },
    ['links'] = {
      ['kill wugen daoren;northup'] = 2222,
      ['west'] = 2214
    },
    ['name'] = "山路",
    ['npcs'] = { "无根道人", "wugendaoren" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2222,
    ['desc'] = "顺着山路前进，四周围都是十分茂盛的树林，偶尔树叶有一些颤动，可能是小猴子之类的动物。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2223,
      ['southdown'] = 2221
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2223,
    ['desc'] = "顺着山路前进，四周围都是十分茂盛的树林，偶尔树叶有一些颤动，可能是小猴子之类的动物。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2224,
      ['southdown'] = 2222
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2224,
    ['desc'] = "顺着山路走到这里，可以远远的望见山上宏伟的神龙教建筑，东面是一条山溪，南面是刚才走过的山路。",
    ['exits'] = { { "east", "southdown" } },
    ['links'] = {
      ['east'] = 2225,
      ['southdown'] = 2223
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2225,
    ['desc'] = "沿山溪而行，溪水淙淙，草木清新，颇感心旷神怡。往西是一条蜿蜒的山路,向东眺望，便是一道平静宽广的山溪。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2226,
      ['west'] = 2224
    },
    ['name'] = "山溪",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2226,
    ['desc'] = "沿山溪而行，溪水淙淙，草木清新，颇感心旷神怡。往东是一座山丘，北面是一道天然形成的山坡，向西眺望，便是一道平静宽广的山溪。",
    ['exits'] = { { "east", "northup", "west" } },
    ['links'] = {
      ['east'] = 2227,
      ['northup'] = 2229,
      ['west'] = 2225
    },
    ['name'] = "山溪",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2227,
    ['desc'] = "这是一片山丘地，地上满是树叶和黄土，由于刚下过雨，地面十分泥泞，突然，你发现地上有许多蛇虫爬行的痕迹，粗细不均，小的有如筷子，大的确似车辙，你不由得浑身起了一层鸡皮疙瘩。北面是一片果园。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2228,
      ['west'] = 2226
    },
    ['name'] = "山丘",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2228,
    ['links'] = {
      ['south'] = 2227
    },
    ['name'] = "果园",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2229,
    ['desc'] = "这是一个山坡，通向北方的一座山峰，坡很陡，轻功不好的人爬起来就更加费力。突然间，你看见树上、草上、路上，东一条，西一条全是毒蛇，可怕极了！北面是另一个山坡，往南是一条山路。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2230,
      ['southdown'] = 2226
    },
    ['name'] = "山坡",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2230,
    ['desc'] = "这是一个山坡，通向北方的一座山峰，你已经爬的气喘嘘嘘了，真想停下来休息休息，突然间，你看见树上、草上、路上，东一条，西一条全是毒蛇，可怕极了！... 是非之地，不可久留，还是赶快离开吧。北面是一个狭窄的山道，往南是一个山坡。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2231,
      ['southdown'] = 2229
    },
    ['name'] = "山坡",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2231,
    ['desc'] = "这是神龙岛的最高峰，但是却很是宽敞。站在峰顶，极目远眺，但见四周均是蔚蓝的天空、茫茫的大海。你突然觉得自己是多么的渺小，犹如沧海之一粟。旁边一群神龙教众在巡逻着，偶尔不怀好意地朝你瞧几眼。西面是长廊，南面是下山的山道，往北有一条通向后山的小路，路很小，似乎走的人不多。",
    ['exits'] = { { "enter", "southdown" } },
    ['links'] = {
      ['enter'] = 2232,
      ['southdown'] = 2230
    },
    ['name'] = "峰顶",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2232,
    ['links'] = {
      ['kill jiaozhong;north'] = 2233,
      ['out'] = 2231
    },
    ['name'] = "大厅口",
    ['npcs'] = { "女教众", "nvjiaozhong", "男教众", "nanjiaozhong" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2233,
    ['desc'] = "这是一条长廊，周围挂满了树叶、青藤，边上有许多小石凳可供人休息。一些凳子上面三三两两地坐了许多神龙教的弟子，正在七嘴八舌地谈论着什么。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2234,
      ['south'] = 2232
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2234,
    ['desc'] = "蜿蜒的长廊好像没有尽头一般，往南是刚才走过的长廊，往北则是一望无际的长廊。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2235,
      ['south'] = 2233
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2235,
    ['desc'] = "来到这里眼前豁然开朗，前面就是神龙教的大厅，后面是走过的长廊。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2236,
      ['south'] = 2234
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2236,
    ['desc'] = "你来到了一个大厅之中，这厅硕大无朋，足可容得下千人之众，一群群少男少女分五色站好，每个队列之前都站着一个头目。大厅四周有很多出口。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['kill yin jin;north'] = 2237,
      ['south'] = 2235
    },
    ['name'] = "大厅",
    ['npcs'] = { "殷锦", "yinjin" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2237,
    ['desc'] = "一条幽静的青石板路，一头通向大厅，一头通向竹林，路旁放着几盆花卉，开着菊花、蔷薇等，煞是艳丽。西面是药房，东面是武器库。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2242,
      ['north'] = 2244,
      ['south'] = 2236,
      ['west'] = 2238
    },
    ['name'] = "青石板路",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2238,
    ['desc'] = "这是陆大夫的药房，靠墙放了许多柜子(guizi)，抽屉中放满了许多中草药，陆大夫的女儿路小小负责在这儿给岛上的众人抓药。",
    ['exits'] = { { "west", "north", "east", "south" } },
    ['links'] = {
      ['east'] = 2237,
      ['north'] = 2240,
      ['south'] = 2239,
      ['west'] = 2342
    },
    ['name'] = "药房",
    ['npcs'] = { "方怡", "fangyi", "沐剑屏", "mujianping", "陆小小", "luxiaoxiao" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2239,
    ['desc'] = "这里是神龙教的伙房，房子的一边是个灶炉，旁边有一个老头在往灶内添柴，锅内不知煮着什么东西，不过香味已经让你馋得按捺不注了。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2238
    },
    ['name'] = "伙房",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2240,
    ['desc'] = "这里是神龙教秘密的练功房，地下整整齐齐放着几个蒲团，几位神龙教长老",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 2244,
      ['north'] = 2241,
      ['south'] = 2238
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2241,
    ['links'] = {
      ['south'] = 2240
    },
    ['name'] = "男睡房",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2242,
    ['desc'] = "这里就是神龙教的武器库了，四周竖着一排兵器架(jia)。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2243,
      ['west'] = 2237
    },
    ['name'] = "武器库",
    ['npcs'] = { "许雪亭", "xuxueting" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2243,
    ['desc'] = "这里是神龙教秘密的练功房，地下整整齐齐放着几个蒲团，几位神龙教长老正盘膝坐在上面练功。四壁列着一些柜子，抽屉中放满了各类药酒。柜子上放着几本神龙教从各处猎获的内功心法册子。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['south'] = 2242,
      ['west'] = 2244
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2244,
    ['desc'] = "面前是一片翠绿的竹林，这儿安静多了。偶尔有几个人走过，似乎都诚惶诚恐的样子，你不由得吸了一口气，把挂在嘴边的话又咽了回去。西面是一个竹房，北面又是一片竹林，东面是一所竹堂。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2243,
      ['north'] = 2245,
      ['south'] = 2237,
      ['west'] = 2240
    },
    ['name'] = "竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2245,
    ['desc'] = "这儿是一片密实的竹林，光线暗淡，你一不小心就会被脚下的枝条绊个跟头。附近似乎有轻微的沙沙声，好象是海风吹过又好象是虫子爬过，你觉得有点不对劲，但又说不出是什么。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2246,
      ['south'] = 2244
    },
    ['name'] = "竹林",
    ['npcs'] = { "张淡月", "zhangdanyue" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2246,
    ['links'] = {
      ['south'] = 2245
    },
    ['name'] = "潜龙堂",
    ['npcs'] = { "洪安通", "hongantong" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2247,
    ['desc'] = "这是京城东北面的土路，连接着东直门和安定门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。南面是京城的城墙，厚实而高大。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 2248,
      ['west'] = 2285
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2248,
    ['links'] = {
      ['north'] = 2247,
      ['south'] = 2249
    },
    ['name'] = "东直门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2249,
    ['desc'] = "这是京城东面的土路，连接着东直门和朝阳门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2248,
      ['south'] = 2250
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2250,
    ['desc'] = "这是京城东面的土路，连接着东直门和朝阳门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2249,
      ['south'] = 2251
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2251,
    ['links'] = {
      ['east'] = 1534,
      ['north'] = 2250,
      ['south'] = 2252
    },
    ['name'] = "朝阳门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2252,
    ['desc'] = "这是京城东面的土路，连接着东便门和朝阳门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2251,
      ['south'] = 2253
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2253,
    ['desc'] = "这是京城东面的土路，连接着东便门和朝阳门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2252,
      ['south'] = 2254
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2254,
    ['links'] = {
      ['north'] = 2253,
      ['south'] = 2255
    },
    ['name'] = "东便门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2255,
    ['desc'] = "这是京城东面的土路，连接着东便门和广渠门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2254,
      ['south'] = 2256
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2256,
    ['desc'] = "这是京城东面的土路，连接着东便门和广渠门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2255,
      ['south'] = 2257
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2257,
    ['links'] = {
      ['north'] = 2256,
      ['south'] = 2258
    },
    ['name'] = "广渠门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2258,
    ['desc'] = "这是京城东南的土路，连接着左安门和广渠门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2257,
      ['west'] = 2259
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2259,
    ['desc'] = "这是京城东南的土路，连接着左安门和广渠门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。西北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2258,
      ['west'] = 2260
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2260,
    ['links'] = {
      ['east'] = 2259,
      ['west'] = 2261
    },
    ['name'] = "左安门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2261,
    ['desc'] = "这是京城南面的土路，连接着左安门和永安门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2260,
      ['west'] = 2262
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2262,
    ['desc'] = "这是京城南面的土路，连接着左安门和永安门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2261,
      ['west'] = 2263
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2263,
    ['links'] = {
      ['east'] = 2262,
      ['south'] = 2484,
      ['west'] = 2264
    },
    ['name'] = "永安门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2264,
    ['desc'] = "这是京城南门外的土路，连接着永安门和右安门。土路南边是一些农田，一阵微风吹来，你竟然可以闻到卖穗的清香。北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2263,
      ['west'] = 2265
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2265,
    ['desc'] = "这是京城南门外的土路，连接着永安门和右安门。土路南边是一些农田，一阵微风吹来，你竟然可以闻到卖穗的清香。北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2264,
      ['west'] = 2266
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2266,
    ['links'] = {
      ['east'] = 2265,
      ['west'] = 2267
    },
    ['name'] = "右安门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2267,
    ['desc'] = "这是京城南门外的土路，连接着广安门和右安门。土路南边是一些农田，一阵微风吹来，你竟然可以闻到卖穗的清香。东北面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 2266,
      ['north'] = 2268
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2268,
    ['desc'] = "这是京城南门外的土路，连接着广安门和右安门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2269,
      ['south'] = 2267
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2269,
    ['links'] = {
      ['north'] = 2270,
      ['south'] = 2268
    },
    ['name'] = "广安门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2270,
    ['desc'] = "这是京城西门外的土路，连接着广安门和西便门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2271,
      ['south'] = 2269
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2271,
    ['desc'] = "这是京城西门外的土路，连接着广安门和西便门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2272,
      ['south'] = 2270
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2272,
    ['links'] = {
      ['north'] = 2273,
      ['south'] = 2271
    },
    ['name'] = "西便门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2273,
    ['desc'] = "这是京城西门外的土路，连接着阜成门和西便门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2274,
      ['south'] = 2272
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2274,
    ['desc'] = "这是京城西门外的土路，连接着阜成门和西便门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2275,
      ['south'] = 2273
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2275,
    ['links'] = {
      ['north'] = 2276,
      ['south'] = 2274
    },
    ['name'] = "阜成门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2276,
    ['desc'] = "这是京城西门外的土路，连接着阜成门和西便门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2277,
      ['south'] = 2275
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2277,
    ['desc'] = "这是京城西门外的土路，连接着阜成门和西直门。土路西边是一片荒地和小山丘，虽说离京城不远，但看起来也挺让人担心是否有强人出没。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2278,
      ['south'] = 2276
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2278,
    ['links'] = {
      ['north'] = 2279,
      ['south'] = 2277
    },
    ['name'] = "西直门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2279,
    ['desc'] = "这是京城西门外的土路，连接着得胜门和西直门。由于离城门比较近，这里的治安比较好。四处可以看到乘凉的百姓。东面是京城的城墙，厚实而高大。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2280,
      ['south'] = 2278
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2280,
    ['desc'] = "这是京城西北的土路，连接着得胜门和西直门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。东南面是京城的城墙，厚实而高大。",
    ['exits'] = { { "northeast", "south" } },
    ['links'] = {
      ['northeast'] = 2281,
      ['south'] = 2279
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2281,
    ['links'] = {
      ['east'] = 2282,
      ['southwest'] = 2280
    },
    ['name'] = "得胜门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2282,
    ['desc'] = "这是京城西北的土路，连接着得胜门和安定门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。南面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2283,
      ['west'] = 2281
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2283,
    ['desc'] = "这是京城北面的土路，连接着得胜门和安定门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。南面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2284,
      ['west'] = 2282
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2284,
    ['desc'] = "这是京城正北的安定门。西边是得胜门，南边是去鼓楼的大道。这里远离闹市，只有些乡农来往运菜进京。城门口的告示(gaoshi)似乎也没什么人看。",
    ['exits'] = { { "south", "east", "west" }, { "east", "west" } },
    ['links'] = {
      ['east'] = 2285,
      ['west'] = 2283
    },
    ['name'] = "安定门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2285,
    ['desc'] = "这是京城北面的土路，连接着东直门和安定门。土路两侧绿树成荫，夏天知了的叫声一阵阵的传来，让人心头痒痒的。南面是京城的城墙，厚实而高大。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2247,
      ['west'] = 2284
    },
    ['name'] = "土路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2286,
    ['links'] = {
      ['south'] = 2287
    },
    ['name'] = "厅堂",
    ['npcs'] = { "多隆", "duolong" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2287,
    ['desc'] = "这里是侍卫们练功的地方，广场四周有不少侍卫们在扎马，站桩，侍卫教头在中间巡视，不时的指点他们。两边厢房是侍卫们吃饭睡觉的地方，往里是总管办公之处。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2402,
      ['north'] = 2286,
      ['south'] = 2289,
      ['west'] = 2288
    },
    ['name'] = "校场",
    ['npcs'] = { "五等侍卫", "wudengshiwei", "侍卫教头", "shiweijiaotou", "四等侍卫", "sidengshiwei" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2288,
    ['desc'] = "这里是侍卫们饮食起居的地方。有的侍卫在睡觉。你想睡就赶紧吧。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2287
    },
    ['name'] = "营房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2289,
    ['links'] = {
      ['north'] = 2287,
      ['south'] = 2290
    },
    ['name'] = "侍卫营大门",
    ['npcs'] = { "三等侍卫", "sandengshiwei" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2290,
    ['links'] = {
      ['north'] = 2289,
      ['west'] = 2291
    },
    ['name'] = "东直门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2291,
    ['links'] = {
      ['east'] = 2290,
      ['west'] = 2292
    },
    ['name'] = "鼓楼东大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2292,
    ['desc'] = "京城鼓楼每到定更天时分便会开始打鼓，叫做“交更”，平民百姓听见鼓楼鼓声，便知道时刻了。鼓楼西面就是出名繁华的鼓楼大街，东边是热闹的东直门大街。",
    ['exits'] = { { "east", "north", "south", "up", "west" } },
    ['links'] = {
      ['east'] = 2291,
      ['north'] = 2403,
      ['south'] = 2297,
      ['up'] = 2296,
      ['west'] = 2293
    },
    ['name'] = "鼓楼",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2293,
    ['links'] = {
      ['east'] = 2292,
      ['south'] = 2295,
      ['west'] = 2294
    },
    ['name'] = "鼓楼西大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2294,
    ['links'] = {
      ['east'] = 2293,
      ['south'] = 2338
    },
    ['name'] = "西直门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2295,
    ['links'] = {
      ['north'] = 2293
    },
    ['name'] = "兵部衙门",
    ['npcs'] = { "米正", "mizheng", "赖塔", "laita" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2296,
    ['desc'] = "这里是鼓楼二楼的小屋子。屋子中间是一面两人怀抱不过来的大鼓(gu)。傍晚的时候这里的士兵会打鼓以示更次，鼓声全城都听得见。屋子角上有个士兵在打盹儿。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 2292
    },
    ['name'] = "鼓楼二层",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2297,
    ['links'] = {
      ['north'] = 2292,
      ['south'] = 2298
    },
    ['name'] = "地安门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2298,
    ['links'] = {
      ['east'] = 2304,
      ['enter'] = 2303,
      ['north'] = 2297,
      ['south'] = 2299
    },
    ['name'] = "景山",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2299,
    ['esc'] = 2298,
    ['links'] = {
      ['hit yideng shiwei;east'] = 2302,
      ['hit yideng shiwei;south'] = 2301,
      ['hit yideng shiwei;west'] = 3310,
      ['north'] = 2298
    },
    ['name'] = "神武门",
    ['npcs'] = { "一等侍卫", "yidengshiwei" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2300,
    ['desc'] = "",
    ['links'] = {
      ['east'] = 3374,
      ['south'] = 3371
    },
    ['name'] = "宁寿宫花园",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2301,
    ['links'] = {
      ['north'] = 2299,
      ['south'] = 3348
    },
    ['name'] = "顺贞门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2302,
    ['desc'] = "这是通向出宫的神武门的通道，一侧是数丈高的围墙，另一侧则是植满花草树木，鸟语花香令人心旷神怡。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['west'] = 2299
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2303,
    ['links'] = {
      ['out'] = 2298
    },
    ['name'] = "火神庙",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2304,
    ['links'] = {
      ['south'] = 2305,
      ['west'] = 2298
    },
    ['name'] = "朝阳门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2305,
    ['links'] = {
      ['east'] = 2340,
      ['north'] = 2304,
      ['south'] = 2306
    },
    ['name'] = "王府大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2306,
    ['links'] = {
      ['north'] = 2305,
      ['south'] = 2324,
      ['west'] = 2307
    },
    ['name'] = "崇文门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2307,
    ['links'] = {
      ['east'] = 2306,
      ['southwest'] = 2330,
      ['west'] = 2308
    },
    ['name'] = "东长安街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2308,
    ['links'] = {
      ['east'] = 2307,
      ['north'] = 2325,
      ['south'] = 2310,
      ['west'] = 2309
    },
    ['name'] = "长安街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2309,
    ['links'] = {
      ['east'] = 2308,
      ['west'] = 2331
    },
    ['name'] = "西长安街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2310,
    ['links'] = {
      ['north'] = 2308,
      ['south'] = 2311
    },
    ['name'] = "正阳门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2311,
    ['links'] = {
      ['east'] = 2324,
      ['north'] = 2310,
      ['south'] = 2323,
      ['west'] = 2312
    },
    ['name'] = "正阳门外大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2312,
    ['links'] = {
      ['east'] = 2311,
      ['north'] = 2321,
      ['northwest'] = 2320,
      ['south'] = 2317,
      ['southeast'] = 2319,
      ['southwest'] = 2316,
      ['west'] = 2313
    },
    ['name'] = "天桥",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2313,
    ['links'] = {
      ['east'] = 2312,
      ['north'] = 2315,
      ['south'] = 2314
    },
    ['name'] = "菜市口",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2314,
    ['links'] = {
      ['north'] = 2313
    },
    ['name'] = "右安门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2315,
    ['links'] = {
      ['north'] = 2331,
      ['south'] = 2313
    },
    ['name'] = "宣武门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2316,
    ['desc'] = "这是客栈边上的马厩，常年供应新鲜草料。据说此地民风淳朴，客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east", "northeast" } },
    ['links'] = {
      ['east'] = 2317,
      ['northeast'] = 2312
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "大青马", "daqingma", "小马驹", "xiaoma", "红马", "hongma", "马夫", "mafu", "黄骠马", "huangbiaoma" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2317,
    ['links'] = {
      ['kill xiao er;up'] = 2318,
      ['north'] = 2312
    },
    ['name'] = "诚意客栈",
    ['npcs'] = { "伙计", "huoji" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2318,
    ['links'] = {
      ['down'] = 2317
    },
    ['name'] = "客栈二楼",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2319,
    ['desc'] = "京城茶馆。",
    ['exits'] = { { "northwest" } },
    ['links'] = {
      ['northwest'] = 2312
    },
    ['name'] = "茶馆",
    ['npcs'] = { "伙计", "huoji" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2320,
    ['links'] = {
      ['southeast'] = 2312
    },
    ['name'] = "绸缎庄",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2321,
    ['links'] = {
      ['south'] = 2312
    },
    ['name'] = "全聚德",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2322,
    ['desc'] = "你手握藤条，身体紧紧贴附在悬崖峭壁之上。向四周望去，只见到云雾缭绕的一片迷茫。阵阵切骨山风吹得你遍体冰凉。山壁光滑平境，要是没有支撑点，就连飞鸟也难以立足。",
    ['links'] = {
      ['climb down'] = 2345,
      ['climb up'] = 606
    },
    ['name'] = "崖壁",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2323,
    ['desc'] = "这是一个普通的十字路口，路上行人来来往往，周围有些小贩，兜售各种零碎百货。东面可以看到天坛祈年殿的殿顶，西面是山川坛，南面是永安门，北面是正阳门外大街。",
    ['exits'] = { { "south", "north" }, { "north" } },
    ['links'] = {
      ['north'] = 2311
    },
    ['name'] = "十字路口",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2324,
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2306,
      ['west'] = 2311
    },
    ['name'] = "崇文门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2325,
    ['links'] = {
      ['north'] = 2326,
      ['south'] = 2308
    },
    ['name'] = "天安门广场",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2326,
    ['links'] = {
      ['north'] = 2327,
      ['south'] = 2325
    },
    ['name'] = "天安门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2327,
    ['links'] = {
      ['north'] = 2328,
      ['south'] = 2326
    },
    ['name'] = "端门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2328,
    ['links'] = {
      ['kill yideng shiwei;north'] = 2329,
      ['south'] = 2327
    },
    ['name'] = "午门",
    ['npcs'] = { "一等侍卫", "yidengshiwei" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2329,
    ['exits'] = { { "north", "south", "east", "west", "northeast", "northwest" } },
    ['links'] = {
      ['east'] = 2912,
      ['north'] = 2909,
      ['northeast'] = 3259,
      ['northwest'] = 2913,
      ['south'] = 2328,
      ['west'] = 2911
    },
    ['name'] = "内金水桥",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2330,
    ['links'] = {
      ['northeast'] = 2307
    },
    ['name'] = "荣宝斋",
    ['npcs'] = { "程颢", "chenghao" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2331,
    ['links'] = {
      ['east'] = 2309,
      ['north'] = 2332,
      ['south'] = 2315
    },
    ['name'] = "宣武门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2332,
    ['desc'] = "这是繁华热闹的阜成门外大街，大街街面宽阔，车水马龙，川流不息，人群熙熙攘攘，来来往往。街边上耍枪买艺、百货小吃，应有尽有，帝都风貌可见一斑。街西是著名的药店回春堂，街东则是一家当铺。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2335,
      ['north'] = 2336,
      ['south'] = 2331,
      ['west'] = 2333
    },
    ['name'] = "阜成门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2333,
    ['links'] = {
      ['east'] = 2332,
      ['west'] = 2334
    },
    ['name'] = "回春堂",
    ['npcs'] = { "回春堂伙计", "huoji", "姚春", "yaochun", "马超兴", "machaoxing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2334,
    ['desc'] = "这里是回春堂配药炼药的地方，屋子正中放了一只炼药炉，一个小厮正不停的加药、鼓火、添水，炉中不停的冒出腾腾水雾，并散发着浓浓的药气。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2333
    },
    ['name'] = "药房",
    ['npcs'] = { "药铺小厮", "yaopuxiaosi" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2335,
    ['links'] = {
      ['west'] = 2332
    },
    ['name'] = "皇城当铺",
    ['npcs'] = { "当铺老板", "dangpuboss" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2336,
    ['desc'] = "这是繁华热闹的阜成门外大街，大街街面宽阔，车水马龙，川流不息，人群熙熙攘攘，来来往往。街边上耍枪买艺、百货小吃，应有尽有，帝都风貌可见一斑。东边可以看见北海。",
    ['exits'] = { { "north", "south", "east", "west" }, { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2337,
      ['north'] = 2338,
      ['south'] = 2332
    },
    ['name'] = "阜成门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2337,
    ['links'] = {
      ['east'] = 3028,
      ['west'] = 2336
    },
    ['name'] = "北海西门",
    ['npcs'] = { "官兵", "guanbing" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2338,
    ['desc'] = "这是繁华热闹的阜成门外大街，大街街面宽阔，车水马龙，川流不息，人群熙熙攘攘，来来往往。街边上耍枪买艺、百货小吃，应有尽有，帝都风貌可见一斑。街东便是京城里最大的钱庄—宝源钱庄。",
    ['exits'] = { { "east", "north", "south" } },
    ['links'] = {
      ['east'] = 2339,
      ['north'] = 2294,
      ['south'] = 2336
    },
    ['name'] = "阜成门大街",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2339,
    ['links'] = {
      ['west'] = 2338
    },
    ['name'] = "宝源钱庄",
    ['npcs'] = { "钱庄伙计", "huoji" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2340,
    ['links'] = {
      ['north'] = 2341,
      ['west'] = 2305
    },
    ['name'] = "武胜镖局",
    ['npcs'] = { "镖头", "biaotou" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2341,
    ['links'] = {
      ['south'] = 2340
    },
    ['name'] = "镖局大院",
    ['npcs'] = { "王武通", "wangwutong" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2342,
    ['desc'] = "这里是神龙教配药炼药的地方，屋子正中的桌子上放了一只药钵，一位长衫大夫正在仔细阅读着书籍，你可以在这儿向陆大夫要一些雄黄以避免岛上的毒蛇侵扰。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2238
    },
    ['name'] = "药房",
    ['npcs'] = { "药钵", "yaobo", "陆高轩", "lugaoxuan" },
    ['tags'] = { "nojob" },
    ['zone'] = "辽东神龙岛"
  },
{
    ['room_id'] = 2343,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out2048'] = 2048,
      ['out2049'] = 2049
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2344,
    ['links'] = {
      ['jump down'] = 3383,
      ['northwest'] = 66
    },
    ['name'] = "海滨绝壁",
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 2345,
    ['desc'] = "你手握藤条，身体紧紧贴附在悬崖峭壁之上。向四周望去，只见到云雾缭绕的一片迷茫。阵阵切骨山风吹得你遍体冰凉。山壁光滑平境，要是没有支撑点，就连飞鸟也难以立足。",
    ['links'] = {
      ['climb down'] = 2346,
      ['climb up'] = 2322
    },
    ['name'] = "崖壁",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2346,
    ['desc'] = "你手握藤条，身体紧紧贴附在悬崖峭壁之上。向四周望去，只见到云雾缭绕的一片迷茫。阵阵切骨山风吹得你遍体冰凉。山壁光滑平境，要是没有支撑点，就连飞鸟也难以立足。",
    ['links'] = {
      ['climb down'] = 2347,
      ['climb up'] = 2345
    },
    ['name'] = "崖壁",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2347,
    ['items'] = { "鹅卵石", "eluanshi" },
    ['links'] = {
      ['climb up'] = 2346,
      ['get eluan shi;jump tan'] = 2405
    },
    ['name'] = "谷底",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2348,
    ['links'] = {
      ['northeast'] = 147
    },
    ['name'] = "岔道",
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2349,
    ['esc'] = 300,
    ['links'] = {
      ['hit ming ku;hit ming nan;enter'] = 2350,
      ['southdown'] = 300
    },
    ['name'] = "天龙寺大门",
    ['npcs'] = { "明苦", "mingku", "明难", "mingnan" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2350,
    ['links'] = {
      ['eastup'] = 2351,
      ['out'] = 2349
    },
    ['name'] = "瑞鹤门",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2351,
    ['links'] = {
      ['northup'] = 2352,
      ['westdown'] = 2350
    },
    ['name'] = "幌天门",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2352,
    ['links'] = {
      ['northup'] = 2353,
      ['southdown'] = 2351
    },
    ['name'] = "清都瑶台",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2353,
    ['desc'] = "斗母宫占地宽大，殿周立有十二支柱，相征十二节气，木柱一丈来粗，柱上涂的是泛着朱色的大紫，大殿无梁。整座大殿金壁辉煌，四周佛像多为镀金，光轮上嵌了若干宝石。价值连城。殿门前的台阶也甚奇特，虽说一共只有三三得九级，只有五尺高，九尺长，九尺宽，却是从一整块大理石雕凿出的。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 2354,
      ['southdown'] = 2352
    },
    ['name'] = "斗母宫",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2354,
    ['links'] = {
      ['northwest'] = 2355,
      ['south'] = 2353
    },
    ['name'] = "三元宫",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2355,
    ['links'] = {
      ['east'] = 2359,
      ['northup'] = 2357,
      ['southeast'] = 2354,
      ['west'] = 2356
    },
    ['name'] = "般若台",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2356,
    ['links'] = {
      ['east'] = 2355,
      ['eastup'] = 2357
    },
    ['name'] = "雨花院",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2357,
    ['links'] = {
      ['enter'] = 2358,
      ['southdown'] = 2355,
      ['westdown'] = 2356
    },
    ['name'] = "松木屋",
    ['npcs'] = { "本因", "benyindashi" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2358,
    ['links'] = {
      ['out'] = 2357
    },
    ['name'] = "牟尼堂",
    ['npcs'] = { "本参", "bencandashi", "本尘", "benchendashi", "本相", "benxiangdashi", "本观", "benguandashi", "枯荣大师", "kurongdashi" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2359,
    ['links'] = {
      ['north'] = 2360,
      ['south'] = 2361,
      ['west'] = 2355
    },
    ['name'] = "兜天大士院",
    ['npcs'] = { "木人", "muren" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2360,
    ['links'] = {
      ['south'] = 2359
    },
    ['name'] = "斋房",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2361,
    ['desc'] = "空空荡荡的庭院里只有几只小鸟“喳喳”的叫着，南面隐隐可以看到几间僧舍在松林间隐现。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2359,
      ['south'] = 2363,
      ['west'] = 2362
    },
    ['name'] = "前院",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2362,
    ['desc'] = "这是一个小小的八角竹亭，亭中只有一张石桌、几张石凳。亭子中央站了个中年僧人，虽然只是背影, 你仍感到一股无形的压力。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2361
    },
    ['name'] = "小亭",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2363,
    ['desc'] = "这里的布置简简单单，几张竹桌、木椅、竹榻，地上散散乱乱的放了几个蒲团。除此外再也没有别的什物。这里就是天龙寺诸僧的练功所在。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2361,
      ['west'] = 2364
    },
    ['name'] = "僧舍",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2364,
    ['desc'] = "一个空荡荡的房间，四角上有四个老僧正在闭目凝思。西面墙上有一扇竹门。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2363
    },
    ['name'] = "僧舍",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 2365,
    ['desc'] = "在地下潜流中,你只觉得水声轰轰,身子不由自主的被强大的水流向前推送.",
    ['exits'] = { { "eastup", "west" } },
    ['links'] = {
      ['eastup'] = 641,
      ['west'] = 2366
    },
    ['name'] = "地下水道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2366,
    ['desc'] = "在地下潜流中,你只觉得水声轰轰,身子不由自主的被强大的水流向前推送.",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 2365,
      ['westup'] = 2367
    },
    ['name'] = "地下水道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2367,
    ['desc'] = "密道中乌漆妈黑，伸手不见五指，水面已升到了膝盖，并且不断上升，渐与胸齐。你只觉得一股暗流把你往水里拉，再往东走可能就要淹死了。往北是黑黑的一片。往东就要进入水里了。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2366,
      ['westup'] = 2368
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2368,
    ['desc'] = "密道中乌漆妈黑，伸手不见五指，但只觉越走越低，湿气也越来越重。此时已可听到淙淙水声。往南和西都是黑黑的一片。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2367,
      ['westup'] = 2369
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2369,
    ['desc'] = "密道中乌漆妈黑，伸手不见五指，但只觉越走越低，湿气也越来越重。往上是一个小洞。往东则是黑黑的一片。",
    ['exits'] = { { "eastdown", "up" } },
    ['links'] = {
      ['eastdown'] = 2368,
      ['up'] = 2370
    },
    ['name'] = "密道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2370,
    ['desc'] = "室中也无特异之处，抬头仰望，但见室顶密密麻麻的写满了字迹符号，最右处写着四个大字：“九阴真经”(zhenjing)。室顶西南角绘着一幅图(map)，与武功无关，倒像是幅地图，绘的是出墓的秘道。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 2369,
      ['up'] = 2371
    },
    ['name'] = "石室",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2371,
    ['desc'] = "石室中放着五具石棺(guan)，其中两具石棺棺盖以密密盖着。据说放的是历代前辈的遗体。另外三其的棺盖却只推上一半，也不知其中有无尸体，怪吓人的。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2372
    },
    ['name'] = "石室",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2372,
    ['desc'] = "这阴森森的走道，也不知道是通到哪ㄦ的。墙上的一枝小蜡烛，正哔哔啵啵的燃烧着。那黄晕的微光，正好照亮了这一段走道，再远一点ㄦ就看不到了。走道尽头似乎有些人声传来。这走道东接大厅。南通弟子休息室。西边是一个紧闭的石门。",
    ['exits'] = { { "east", "south", "west" } },
    ['links'] = {
      ['east'] = 2374,
      ['south'] = 2373,
      ['west'] = 2371
    },
    ['name'] = "走道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2373,
    ['links'] = {
      ['north'] = 2372
    },
    ['name'] = "弟子休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2374,
    ['desc'] = "这大厅布置的极为简单，几张木椅和椅张桌子放在正当中，靠墙的椅个小柜子上点了一个小香炉，飘出来的袅袅香烟带着一股香味。你只觉得这味道浓而不腻，反令你有一股飘飘然的感觉。厅中的柱上插了几枝巨烛，把这ㄦ照的明晃晃的。除了往南有一个小门可通到後堂，其余方向都是幽暗的走道。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['kill huangshan nuzi;east'] = 2376,
      ['kill huangshan nuzi;west'] = 2372,
      ['north'] = 2380,
      ['south'] = 2375
    },
    ['name'] = "大厅",
    ['npcs'] = { "黄衫女子", "huangshannuzi" },
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2375,
    ['links'] = {
      ['north'] = 2374
    },
    ['name'] = "後堂",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2376,
    ['desc'] = "这阴森森的走道，也不知道是通到哪ㄦ的。墙上的一枝小蜡烛，正哔哔啵啵的燃烧着。那黄晕的微光，正好照亮了这一段走道，再远一点ㄦ就看不到了。走道尽头似乎有些人声传来。往北是厨房。往南是练功室。往西则室大厅。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2379,
      ['south'] = 2377,
      ['west'] = 2374
    },
    ['name'] = "走道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2377,
    ['desc'] = "这石室形状甚是奇特，北窄南宽，成为梯形，东边半圆，西边却作三角形状,室顶石壁(shibi)上刻满了诸般花纹符号，均是以利器刻成，或深或浅，殊无规则。石室中央放了一张白色石床(chuang)。这里可用的指令有：dazuo|tuna|climb|xiachuang|du|sleep",
    ['exits'] = { { "east", "north" } },
    ['links'] = {
      ['east'] = 2378,
      ['north'] = 2376
    },
    ['name'] = "练功室",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2378,
    ['desc'] = "这石室和西边那石室是处处对称，ㄦ又处处相反，乃是北宽南窄，西圆东角,室顶(shibi)也是刻满了无数符号.",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2377
    },
    ['name'] = "练功室",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2379,
    ['desc'] = "这里就是厨房了。只见石室中的桌上放了些香喷喷的小菜及茶水。一旁一个满脸生满鸡皮疙瘩的老妇人正在忙着准备食物。弟子们都管这老妇叫孙婆婆，只知道她在小时候已进了这古墓，不知道待了多少年了。墙角边堆满了瓶瓶罐罐(bottle)，一股淡淡的香味从罐子里飘了出来。往南是一条走道。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2376
    },
    ['name'] = "厨房",
    ['npcs'] = { "孙婆婆", "sunpopo" },
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2380,
    ['desc'] = "这阴森森的走道，也不知道是通到哪ㄦ的。墙上的一枝小蜡烛，正哔哔啵啵的燃烧着。那黄晕的微光，正好照亮了这一段走道，再远一点ㄦ就看不到了。走道尽头似乎有些人声传来。除了南方有一丝光明传来外，其余方向都是幽暗的走道。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2381,
      ['south'] = 2374
    },
    ['name'] = "走道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2381,
    ['desc'] = "这阴森森的走道，也不知道是通到哪ㄦ的。墙上的一枝小蜡烛，正哔哔啵啵的燃烧着。那黄晕的微光，正好照亮了这一段走道，再远一点ㄦ就看不到了。走道尽头似乎有些人声传来。除了北边是古墓的入囗外，其馀方向尽是幽暗的走道。",
    ['exits'] = { { "east", "out", "south", "west" } },
    ['links'] = {
      ['out'] = 741,
      ['south'] = 2380
    },
    ['name'] = "走道",
    ['tags'] = { "nojob" },
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2382,
    ['desc'] = "这是一条平直的大道，地面由青石板铺成，两旁都是浓密的树林。道上不时有人来车往，看来甚是繁忙。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 2383,
      ['southeast'] = 1523
    },
    ['name'] = "青石大道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2383,
    ['desc'] = "这是一条平直的大道，地面由青石板铺成，两旁都是浓密的树林。道上不时有人来车往，看来甚是繁忙。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 2384,
      ['southeast'] = 2382
    },
    ['name'] = "青石大道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2384,
    ['desc'] = "这是平定州外的小山坡，到处是尽是荒山野岭。在山坡上遥望北方，似乎可以看见远处平定州稀稀落落的店铺和房舍。",
    ['exits'] = { { "northup", "southeast" } },
    ['links'] = {
      ['northup'] = 2385,
      ['southeast'] = 2383
    },
    ['name'] = "小山坡",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2385,
    ['desc'] = "这是平定州外的小山坡，到处是尽是荒山野岭。在山坡上遥望北方，似乎可以看见远处平定州稀稀落落的店铺和房舍。",
    ['exits'] = { { "northdown", "northeast", "southdown" } },
    ['links'] = {
      ['northdown'] = 2389,
      ['northeast'] = 2386,
      ['southdown'] = 2384
    },
    ['name'] = "小山坡",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2386,
    ['links'] = {
      ['east'] = 2387,
      ['north'] = 2388,
      ['southwest'] = 2385
    },
    ['name'] = "小湖",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2387,
    ['desc'] = "这里盖着一间小木屋，木屋内板壁上挂着耕犁，看来是庄稼农人的房子。窗外可以望见对面的一面小湖，还有旁边的一座菜园。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2386
    },
    ['name'] = "农舍",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2388,
    ['desc'] = "这里盖着一间小木屋，木屋内板壁上挂着耕犁，看来是庄稼农人的房子。窗外可以望见对面的一面小湖，还有旁边的一座菜园。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2386
    },
    ['name'] = "农舍",
    ['npcs'] = { "小孩", "kid" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2389,
    ['links'] = {
      ['southup'] = 2385,
      ['west'] = 2390
    },
    ['name'] = "平定州东门",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2390,
    ['desc'] = "这是平定州的东长街，街上有很多人潮。往北不远处有座破祠堂，往东的青石板路笔直的伸展出去直通东门。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2389,
      ['north'] = 2391,
      ['west'] = 2392
    },
    ['name'] = "东长街",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2391,
    ['links'] = {
      ['south'] = 2390
    },
    ['name'] = "破祠堂",
    ['npcs'] = { "王诚", "wangcheng" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2392,
    ['desc'] = "这是平定州的东长街，路上行人熙熙攘攘。大街的北边有间米行，西首便是平定州的中心。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2390,
      ['north'] = 2393,
      ['west'] = 2394
    },
    ['name'] = "东长街",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2393,
    ['links'] = {
      ['south'] = 2392
    },
    ['name'] = "米行",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2394,
    ['links'] = {
      ['east'] = 2392,
      ['north'] = 2395,
      ['west'] = 2418
    },
    ['name'] = "平定州中心",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2395,
    ['links'] = {
      ['east'] = 2396,
      ['north'] = 2398,
      ['south'] = 2394,
      ['west'] = 2397
    },
    ['name'] = "北长街",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2396,
    ['desc'] = "这是镇上的一家当铺，柜台上摆着一个牌子(paizi)，柜台后面分别陈列着各式武器(weapon)、护具穿戴(armor)、药物(drug)、书藉(book)、和其它各式杂物(misc)的柜子。柜台后坐着白老板，一双精明的眼睛上上下下打量着你。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2395
    },
    ['name'] = "当铺",
    ['npcs'] = { "白老板", "bailaoban" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2397,
    ['links'] = {
      ['east'] = 2395
    },
    ['name'] = "平定酒店",
    ['npcs'] = { "店伴", "dianban", "酒客", "jiuke" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2398,
    ['links'] = {
      ['north'] = 2741,
      ['south'] = 2395
    },
    ['name'] = "平定州北门",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2399,
    ['links'] = {
      ['west'] = 290
    },
    ['name'] = "潜能存储室",
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 2400,
    ['links'] = {
      ['east'] = 290
    },
    ['name'] = "兵器坊",
    ['tags'] = { "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 2401,
    ['links'] = {
      ['south'] = 290,
      ['west'] = 1902
    },
    ['name'] = "后勤营",
    ['npcs'] = { "柚木", "junxuguan", "王茗雪", "wangmingxue" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2402,
    ['links'] = {
      ['west'] = 2287
    },
    ['name'] = "侍卫食堂",
    ['npcs'] = { "侍卫", "shiwei" },
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2403,
    ['desc'] = "北京城钟楼高九丈有余，完全砖石结构，建于元朝至元年间。钟楼上的大铜钟一到定更天，就会打两番一百零八下钟声，据说还有一个“铸钟娘娘”的凄凉传说。",
    ['exits'] = { { "north", "south", "up" }, { "south", "up" } },
    ['links'] = {
      ['south'] = 2292,
      ['up'] = 2404
    },
    ['name'] = "钟楼",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2404,
    ['desc'] = "这里是钟楼上层的小屋子。青铜铸造的铜钟 (zhong) 已经发绿，旁边的撞槌看起来也历经沧桑。清晨的时候这里的士兵会敲钟以示更次，钟声全城都听得见。屋子角上有个士兵在打盹儿。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 2403
    },
    ['name'] = "钟楼二层",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2405,
    ['desc'] = "你双手划水，漂浮在水潭的水面上面。水潭位处谷底，地势低寒，一股股的寒气从水潭下面直逼上来。四周水中不要说鱼虾，就连水草也没有一根。你只觉得寒气刺骨，不禁机伶伶打了几个冷颤。",
    ['links'] = {
      ['pa up'] = 2347,
      ['swim down'] = 2406
    },
    ['name'] = "谷底水潭",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2406,
    ['desc'] = "你屏气凝神，潜伏在水潭的中间。水潭位处谷底，地势低寒，一股股的寒气从水潭下面直逼上来。四周水中不要说鱼虾，就连水草也没有一根。你只觉得寒气刺骨，不禁机伶伶打了几个冷颤。",
    ['links'] = {
      ['swim up'] = 2405
    },
    ['name'] = "谷底水潭",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2407,
    ['desc'] = "你屏气凝神，潜伏在水潭的中间。水潭位处谷底，地势低寒，你向四周望去，四面蓝森森，青郁郁，寒气逼人，似乎结满玄冰。你只觉得寒气刺骨，冷不可耐。",
    ['links'] = {
      ['swim down'] = 2481,
      ['swim up'] = 2406
    },
    ['name'] = "谷底水潭",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2408,
    ['links'] = {
      ['southwest'] = 2955
    },
    ['name'] = "军械库",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2409,
    ['links'] = {
      ['southeast'] = 2955
    },
    ['name'] = "军粮库",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2410,
    ['links'] = {
      ['out'] = 1073
    },
    ['name'] = "玄武坊",
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 2411,
    ['desc'] = "这里是瀑布东侧的一条崎岖狭隘的山路。路旁杂草不生，生迹罕见，恶石狰狞，极为险峻。这条路看起来才开凿出来不久，仅供两人同时通过。你往山路上望去，看到不时有人挑着担子往山下赶来。",
    ['exits'] = { { "eastup", "northdown" } },
    ['links'] = {
      ['eastup'] = 2412,
      ['northdown'] = 1498
    },
    ['name'] = "山路",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2412,
    ['desc'] = "这是一条崎岖狭隘的山路。路旁杂草不生，生迹罕见，恶石狰狞，极为险峻。这条路看起来才开凿出来不久，仅供两人同时通过。你往山路上望去，看到不时有几个大汉从岩石后的拐角处走出来。",
    ['exits'] = { { "westdown", "eastup" } },
    ['links'] = {
      ['eastup'] = 2413,
      ['westdown'] = 2411
    },
    ['name'] = "山路",
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2413,
    ['desc'] = "你通过岩石后的拐角处，来到一处山洞前的平台，看那洞口不是很大，洞里透出丝丝火光，看的不是很清楚。你正想要往洞里走去，突然洞里出来两个大汉拦住了你。",
    ['exits'] = { { "westdown" } },
    ['links'] = {
      ['ask gate keeper about 矿区'] = 2414,
      ['westdown'] = 2412
    },
    ['name'] = "山路",
    ['npcs'] = { "矿山门房", "gatekeeper" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2414,
    ['desc'] = "你走出山洞，来到一处平台。眼前突然为之一亮，只见一条像被一刀劈开的峡谷岩石间，远处的高山雪水泻落到千丈以下的山涧里去，溅起的密密的飞沫激起一种惊心动魄的震憾。就在平台的下方有几个大坑，不时有人挑着满满的担子从坑里面爬上来。",
    ['exits'] = { { "southdown", "northup" } },
    ['links'] = {
      ['northup'] = 2413,
      ['southdown'] = 2415
    },
    ['name'] = "山谷",
    ['npcs'] = { "矿山商人", "bussinessman" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2415,
    ['desc'] = "这是一处露天的矿坑，很多地方挖开了一些洞口，不少人出出入入、来来往往，在搬运一些东西，也有一些人正用铁锹在使劲的挖掘着。你看到地上有着不少石头，蓝色晶莹，好像是宝石一般，不过似乎质地不是很纯，有些地方泛着白花花的杂质。",
    ['exits'] = { { "east", "northup" } },
    ['links'] = {
      ['east'] = 2416,
      ['northup'] = 2414
    },
    ['name'] = "矿坑",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2416,
    ['desc'] = "这是一处露天的矿坑，在不远处有一个很大的洞口，不少人出出入入、来来往往，在搬运一些东西，也有一些人正用铁锹在使劲的挖掘着。你看到地上有着不少石头，蓝色晶莹，好像是宝石一般，不过似乎质地不是很纯，有些地方泛着白花花的杂质。",
    ['exits'] = { { "west", "enter" } },
    ['links'] = {
      ['enter'] = 2417,
      ['west'] = 2415
    },
    ['name'] = "矿坑",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2417,
    ['links'] = {
      ['enter'] = 2927,
      ['west'] = 2415
    },
    ['name'] = "矿洞入口",
    ['tags'] = { "nojob" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2418,
    ['desc'] = "这是平定州的西长街，走到街上可以听见小贩叫卖的声音。走过北面，有家客店，南面有家杂货铺。长街道上走过很多人，甚是热闹。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2394,
      ['north'] = 2420,
      ['south'] = 2419,
      ['west'] = 2422
    },
    ['name'] = "西长街",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2419,
    ['desc'] = "这里是家卖杂货的小铺子，里面摆满了各种式样的货物，琳琅满目。墙上挂有一个陈旧的木牌(mupai)。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2418
    },
    ['name'] = "杂货铺",
    ['npcs'] = { "陈老板", "chenlaoban" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2420,
    ['links'] = {
      ['south'] = 2418,
      ['west'] = 2421
    },
    ['name'] = "平定客店",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2421,
    ['desc'] = "这是平定客店里的马厩，常年供应新鲜草料。客人只要住店，马夫们就会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净。一直伺候到客人离店上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2420,
      ['south'] = 2422
    },
    ['name'] = "马厩",
    ['npcs'] = { "小毛驴", "donkey", "红马", "hongma", "马夫", "mafu", "黄骠马", "huangbiaoma", "黑马", "heima" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2422,
    ['desc'] = "这是平定州的西长街，周围有很多店铺，街上满满的尽是来往做买卖的人。北面便是平定客店的马厩。",
    ['exits'] = { { "east", "north", "northwest" } },
    ['links'] = {
      ['east'] = 2418,
      ['north'] = 2421,
      ['northwest'] = 2423
    },
    ['name'] = "西长街",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2423,
    ['desc'] = "这里峡谷幽深，石壁陡直，两崖壁立，一涧中流。就在这地势绝险的恒山山谷中，却有数十殿堂悬挂在翠屏山腰。它们上载危岩，下临深谷，错落有致，如玉宇琼楼自空中冉冉降落。那就是悬空寺了。",
    ['exits'] = { { "northwest", "southeast", "up" } },
    ['links'] = {
      ['northwest'] = 2424,
      ['southeast'] = 2422,
      ['up'] = 2426
    },
    ['name'] = "翠屏谷",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2424,
    ['desc'] = "浑河在谷中冲刷而过，天峰岭和翠屏山分列峡谷两侧，绝壁千仞，犹如刀削斧劈，高耸入云，这里自古就是塞外通往内地的咽喉要道，真有一夫当关万夫莫开之势。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 2425,
      ['southeast'] = 2423
    },
    ['name'] = "翠屏谷",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2425,
    ['links'] = {
      ['southeast'] = 2424,
      ['westup'] = 2726
    },
    ['name'] = "金龙峡",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2426,
    ['desc'] = "你爬在翠屏山道上，石阶陡峭，近在目前。回头外望，恒山重峦叠嶂，林木幽深，倍感静谧。",
    ['exits'] = { { "down", "westup" } },
    ['links'] = {
      ['down'] = 2423,
      ['westup'] = 2427
    },
    ['name'] = "翠屏山道",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2427,
    ['desc'] = "你爬在翠屏山道上，树木遮天，难见天日。山林静谧，隐隐晨钟轻敲，一切尘俗尽皆洗尽，山深有静气，恒山本色。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 2426,
      ['southup'] = 2428
    },
    ['name'] = "翠屏山道",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2428,
    ['links'] = {
      ['northdown'] = 2427,
      ['southup'] = 2429
    },
    ['name'] = "梯式栈道",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2429,
    ['links'] = {
      ['east'] = 2430,
      ['northdown'] = 2428
    },
    ['name'] = "云阁虹桥",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2430,
    ['links'] = {
      ['northeast'] = 2431,
      ['west'] = 2429
    },
    ['name'] = "大字岭",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2431,
    ['links'] = {
      ['eastup'] = 2432,
      ['southwest'] = 2430
    },
    ['name'] = "紫芝峪",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2432,
    ['links'] = {
      ['eastup'] = 2433,
      ['westdown'] = 2431
    },
    ['name'] = "龙泉观",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2433,
    ['links'] = {
      ['northup'] = 2434,
      ['westdown'] = 2432
    },
    ['name'] = "出云洞",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2434,
    ['links'] = {
      ['northeast'] = 2436,
      ['southdown'] = 2433,
      ['west'] = 2435
    },
    ['name'] = "虎风口",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2435,
    ['links'] = {
      ['east'] = 2434
    },
    ['name'] = "悬根松",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2436,
    ['links'] = {
      ['northup'] = 2438,
      ['southwest'] = 2434,
      ['westdown'] = 2437
    },
    ['name'] = "果老岭",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2437,
    ['links'] = {
      ['eastup'] = 2436
    },
    ['name'] = "通元谷",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2438,
    ['links'] = {
      ['east'] = 2440,
      ['northup'] = 2441,
      ['southdown'] = 2436,
      ['west'] = 2439
    },
    ['name'] = "北岳庙",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2439,
    ['links'] = {
      ['east'] = 2438
    },
    ['name'] = "鸡叫石",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2440,
    ['links'] = {
      ['west'] = 2438
    },
    ['name'] = "苦甜井",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2441,
    ['links'] = {
      ['eastup'] = 2443,
      ['northup'] = 2444,
      ['southdown'] = 2438,
      ['westup'] = 2442
    },
    ['name'] = "北岳殿",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2442,
    ['links'] = {
      ['eastdown'] = 2441
    },
    ['name'] = "会仙台",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2443,
    ['links'] = {
      ['westdown'] = 2441
    },
    ['name'] = "玉羊游云",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2444,
    ['desc'] = "你走在见性峰山脊小路上，听着山下庙宇的钟鼓，眼前白云漂荡，感觉幽逸极了。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2445,
      ['southdown'] = 2441
    },
    ['name'] = "见性峰山道",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2445,
    ['desc'] = "你走在见性峰山脊小路上，听着山下庙宇的钟鼓，眼前白云漂荡，远远看到前面就是峰顶了。",
    ['exits'] = { { "eastup", "southdown" } },
    ['links'] = {
      ['eastup'] = 2446,
      ['southdown'] = 2441
    },
    ['name'] = "见性峰山道",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2446,
    ['links'] = {
      ['north'] = 2449,
      ['west'] = 2447,
      ['westdown'] = 2445
    },
    ['name'] = "见性峰广场",
    ['npcs'] = { "定逸师太", "dingyishitai" },
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2447,
    ['desc'] = "这是恒山弟子打坐，练功，修习之所，几个女弟子正坐在蒲团上闭目修行。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2446,
      ['west'] = 2448
    },
    ['name'] = "静室",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2448,
    ['links'] = {
      ['east'] = 2447
    },
    ['name'] = "卧房",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2449,
    ['links'] = {
      ['eastdown'] = 2451,
      ['north'] = 2450,
      ['south'] = 2446
    },
    ['name'] = "无色庵",
    ['npcs'] = { "定闲师太", "dingxianshitai", "定静师太", "dingjingshitai" },
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2450,
    ['links'] = {
      ['south'] = 2449
    },
    ['name'] = "禅室",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2451,
    ['links'] = {
      ['eastup'] = 2452,
      ['westup'] = 2449
    },
    ['name'] = "磁窑口",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2452,
    ['links'] = {
      ['northup'] = 2455,
      ['southup'] = 2453,
      ['westdown'] = 2451
    },
    ['name'] = "翠屏峰悬空寺",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2453,
    ['links'] = {
      ['north'] = 2454,
      ['northdown'] = 2452
    },
    ['name'] = "灵龟阁",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2454,
    ['links'] = {
      ['north'] = 2455,
      ['south'] = 2453
    },
    ['name'] = "飞桥",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2455,
    ['links'] = {
      ['south'] = 2454,
      ['southdown'] = 2452
    },
    ['name'] = "神蛇阁",
    ['zone'] = "北岳恒山"
  },
{
    ['room_id'] = 2456,
    ['links'] = {
      ['eastdown'] = 1512,
      ['north'] = 2457
    },
    ['name'] = "太室阙",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2457,
    ['links'] = {
      ['north'] = 2458,
      ['south'] = 2456
    },
    ['name'] = "天中阁",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2458,
    ['links'] = {
      ['north'] = 2459,
      ['south'] = 2457
    },
    ['name'] = "崇圣门",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2459,
    ['links'] = {
      ['northup'] = 2460,
      ['south'] = 2458
    },
    ['name'] = "中岳大殿",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2460,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。左边通往启母石，右手是芦岩瀑布。",
    ['exits'] = { { "northeast", "northwest", "southdown" } },
    ['links'] = {
      ['northeast'] = 2461,
      ['northwest'] = 2464,
      ['southdown'] = 2459
    },
    ['name'] = "山道",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2461,
    ['links'] = {
      ['southwest'] = 2460,
      ['up'] = 2462
    },
    ['name'] = "芦岩瀑布",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2462,
    ['links'] = {
      ['down'] = 2461,
      ['northup'] = 2463
    },
    ['name'] = "铁梁峡",
    ['npcs'] = { "陆柏", "lubai" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2463,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。远望山下犬吠鸡啼，顿起仙凡之感。",
    ['exits'] = { { "northup", "southdown", "southwest" } },
    ['links'] = {
      ['northup'] = 2474,
      ['southdown'] = 2462,
      ['southwest'] = 2472
    },
    ['name'] = "山道",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2464,
    ['links'] = {
      ['northup'] = 2466,
      ['southeast'] = 2460,
      ['west'] = 2465
    },
    ['name'] = "启母石",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2465,
    ['links'] = {
      ['east'] = 2464
    },
    ['name'] = "启母阙",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2466,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。远望山下犬吠鸡啼，顿起仙凡之感。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2467,
      ['southdown'] = 2464
    },
    ['name'] = "山道",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2467,
    ['items'] = { "《嵩阳心诀谱》", "songyangjuepu" },
    ['links'] = {
      ['northwest'] = 2468,
      ['southdown'] = 2466
    },
    ['name'] = "嵩阳书院",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2468,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。远望山下犬吠鸡啼，顿起仙凡之感。",
    ['exits'] = { { "northup", "southeast" } },
    ['links'] = {
      ['northup'] = 2469,
      ['southeast'] = 2467
    },
    ['name'] = "山道",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2469,
    ['links'] = {
      ['northwest'] = 2471,
      ['southdown'] = 2468,
      ['west'] = 2470
    },
    ['name'] = "嵩岳寺",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2470,
    ['links'] = {
      ['east'] = 2469
    },
    ['name'] = "嵩岳寺塔",
    ['npcs'] = { "丁勉", "dingmian" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2471,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。远望山下犬吠鸡啼，顿起仙凡之感。",
    ['exits'] = { { "northup", "southeast" } },
    ['links'] = {
      ['northup'] = 2472,
      ['southeast'] = 2469
    },
    ['name'] = "山道",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2472,
    ['links'] = {
      ['northeast'] = 2463,
      ['northup'] = 2725,
      ['southdown'] = 2471,
      ['west'] = 2473
    },
    ['name'] = "法王寺",
    ['npcs'] = { "邓八年", "dengbanian", "钟镇", "zhongzhen", "高克新", "gaokexin" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2473,
    ['links'] = {
      ['east'] = 2472
    },
    ['name'] = "月台",
    ['npcs'] = { "费彬", "feibing" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2474,
    ['links'] = {
      ['northup'] = 2475,
      ['southdown'] = 2463
    },
    ['name'] = "朝天门",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2475,
    ['desc'] = "你走在嵩山山道，青松翠柏，山风岚雾，时来飘荡。远望山下犬吠鸡啼，顿起仙凡之感。上面就是嵩山峻极禅院。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2476,
      ['southdown'] = 2474
    },
    ['name'] = "山道",
    ['npcs'] = { "姬舜泊", "jishunbo" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2476,
    ['links'] = {
      ['east'] = 2987,
      ['northup'] = 2478,
      ['southdown'] = 2475,
      ['westup'] = 2477
    },
    ['name'] = "峻极禅院山门",
    ['npcs'] = { "万大平", "wandaping", "汤英鹄", "tangyinghu" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2477,
    ['desc'] = "峻极封禅台由大麻石所建，每块大石都凿得极是平整。地势甚为宽阔。这里独立天心，万峰在下，云开日朗，纤翳不生。极目北望，可遥见成皋玉门，黄河有如一线，西向隐隐见到洛阳伊阙，东南都是叠叠重山。",
    ['exits'] = { { "eastdown" } },
    ['links'] = {
      ['eastdown'] = 2476
    },
    ['name'] = "封禅台",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2478,
    ['links'] = {
      ['southdown'] = 2476
    },
    ['name'] = "峻极禅院",
    ['npcs'] = { "史登达", "shidengda", "左冷禅", "zuolengchan", "狄修", "dixiu", "米锤", "michui", "邬悌", "wuti" },
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2479,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。东边远远可以看到扬州的城垣了，西面则是通往中原的大道。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 923,
      ['west'] = 2495
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2480,
    ['desc'] = "出了此门，就不在洛阳城的管辖范围，进入长安的辖地，登上城楼已可以隐隐看见函谷关的城楼了。西面是通往长安城的大官道，而东面则是通向洛阳城中心的主要通道。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2485,
      ['west'] = 927
    },
    ['name'] = "西门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2481,
    ['desc'] = "你历尽坚辛，终于到达了水潭底部，水潭四周层层叠叠的都是万年玄冰。你头顶左上方(light)隐约透着光亮。水中寒气逼人，阵阵刺骨冰气使你感觉就象刀刮一样的疼痛，此处看来不可多呆，还是赶快离开吧。",
    ['links'] = {
      ['drop eluan shi;swim light'] = 2601,
      ['drop eluan shi;swim up'] = 2407
    },
    ['name'] = "谷底水潭",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2482,
    ['links'] = {
      ['east'] = 2604,
      ['west'] = 623
    },
    ['name'] = "白虎外门",
    ['npcs'] = { "宋兵", "songbing", "裨将", "pijiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2483,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，虽然蒙古兵没来到南门，但肃杀氛围丝毫不减。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north'] = 2623,
      ['southeast'] = 1295
    },
    ['name'] = "草地",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2484,
    ['desc'] = "你走在一条青石大道上，四周静悄悄的。北面是京城的永安门，东南面是往天津方向的大路。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['south'] = 1547
    },
    ['name'] = "青石大道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2485,
    ['links'] = {
      ['east'] = 2486,
      ['north'] = 2496,
      ['south'] = 2497,
      ['west'] = 2480
    },
    ['name'] = "问鼎街",
    ['npcs'] = { "王伯奋", "wangbofen" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2486,
    ['desc'] = "一座跨街大青砖砌的拱洞高台谯楼，矗立在城中心。鼓楼为二层木瓦建筑，设有大鼓大钟，晨钟暮鼓，用以报时。铸铁大钟高五尺，径亦近半丈，上铸八卦和龙凤梅菊等图案。鼓楼下来来往往的都是做生意的过客和游客，无论是来此购买唐三彩还是欣赏洛阳牡丹的，都不会忘记去城郊的白马寺和龙门石窟看看。路旁边不显眼的地方立着一块石碑(bei)，看起来有些年代了。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2487,
      ['north'] = 2514,
      ['south'] = 2498,
      ['west'] = 2485
    },
    ['name'] = "鼓楼",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2487,
    ['links'] = {
      ['east'] = 2488,
      ['north'] = 2524,
      ['south'] = 2513,
      ['west'] = 2486
    },
    ['name'] = "金谷街",
    ['npcs'] = { "王家驹", "wangjiaju" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2488,
    ['desc'] = "由此洛阳城东门出去，就可以通往洛阳另一个著名的名胜古迹：白马寺。再往东一些就可以到达烟花三月的扬州了。西面是通往洛阳城中心的主要干道，东面是出城的大道。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2489,
      ['west'] = 2487
    },
    ['name'] = "东门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2489,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。路边还开着些不入流的牡丹花，一看就知道是洛阳城的辖地。东面就是通往扬州的大官道，西面则是著名的洛阳城，而东北面则是著名的旅游胜地：白马寺。寺庙进香的游客很多，路边草地已经给踩得相当平了。",
    ['exits'] = { { "northeast", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2490,
      ['northeast'] = 2537,
      ['south'] = 2535,
      ['west'] = 2488
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2490,
    ['links'] = {
      ['east'] = 2491,
      ['west'] = 2489
    },
    ['name'] = "虎牢关",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2491,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。往东通向脂粉之都的扬州，而西面则是号称“扼九州”的虎牢关了。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2492,
      ['west'] = 2490
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2492,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。道路两边，是一排排高树。树林之外，便是一片片的农田了。大道往东通向脂粉之都的扬州，而西面则是通往洛阳城。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2493,
      ['west'] = 2491
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2493,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。道路两边，是一排排高树。树林之外，便是一片片的农田了。田地里传来农人的呼号，几头黄牛悠闲的趴卧着。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2494,
      ['west'] = 2492
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2494,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。路上尘土飞扬，将道边的绿树染上一层黄灰。大道往东通向脂粉之都的扬州，而西面则是通往洛阳城。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 2495,
      ['west'] = 2493
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2495,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。由于常年车马奔驰，路面陷下深深的车辙。雨雪天气，泥泞不堪。晴天日头，又粉尘飞扬。大道往东通向脂粉之都的扬州，而西面则是通往洛阳城。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 2479,
      ['northwest'] = 2494
    },
    ['name'] = "大官道",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2496,
    ['desc'] = "这里是大名鼎鼎的洛阳金刀王家。但见房舍十分高大，朱红漆的大门，门上两个大铜环，擦得晶光雪亮，门楣上有朱漆涂就的“金刀”二字，八名壮汉垂手在大门外侍候。",
    ['exits'] = { { "enter", "south" } },
    ['links'] = {
      ['kill zhuang han;enter'] = 2827,
      ['south'] = 2485
    },
    ['name'] = "大门",
    ['npcs'] = { "壮汉", "zhuanghan" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2497,
    ['links'] = {
      ['east'] = 2498,
      ['north'] = 2485
    },
    ['name'] = "店铺",
    ['npcs'] = { "店主", "dianzhu" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2498,
    ['links'] = {
      ['east'] = 2513,
      ['north'] = 2486,
      ['south'] = 2500,
      ['southwest'] = 2499,
      ['west'] = 2497
    },
    ['name'] = "洛川街",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2499,
    ['links'] = {
      ['northeast'] = 2498
    },
    ['name'] = "洛神庙",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2500,
    ['desc'] = "由此洛阳城南门出去，就可以通往洛阳著名的名胜古迹：关林和龙门石窟，再往南一些就可以到达郭靖率领各路英雄捍卫的襄阳城。北面是通往洛阳城中心的主要干道，南面是出城的小路。",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2501,
      ['north'] = 2498,
      ['south'] = 2504
    },
    ['name'] = "南门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2501,
    ['links'] = {
      ['southeast'] = 2502,
      ['west'] = 2500
    },
    ['name'] = "洛浦秋风",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2502,
    ['links'] = {
      ['east'] = 2503,
      ['northwest'] = 2501
    },
    ['name'] = "洛水渡口",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2503,
    ['links'] = {
      ['west'] = 2502
    },
    ['name'] = "贡书处",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2504,
    ['links'] = {
      ['north'] = 2500,
      ['south'] = 2505
    },
    ['name'] = "天津晓月",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2505,
    ['links'] = {
      ['east'] = 2506,
      ['north'] = 2504,
      ['south'] = 2507
    },
    ['name'] = "南郊小路",
    ['npcs'] = { "土匪", "tufei" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2506,
    ['links'] = {
      ['west'] = 2505
    },
    ['name'] = "关林",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2507,
    ['links'] = {
      ['eastup'] = 2509,
      ['north'] = 2505,
      ['south'] = 2511,
      ['west'] = 2508
    },
    ['name'] = "龙门山色",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2508,
    ['links'] = {
      ['east'] = 2507
    },
    ['name'] = "平泉朝游",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2509,
    ['links'] = {
      ['eastup'] = 2510,
      ['westdown'] = 2507
    },
    ['name'] = "龙门石窟",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2510,
    ['links'] = {
      ['westdown'] = 2509
    },
    ['name'] = "白园",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2511,
    ['links'] = {
      ['north'] = 2507,
      ['south'] = 2512
    },
    ['name'] = "城郊小路",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2512,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，蒙古兵驰骋来去，以为牧场，尘土飞扬，甚是嚣张。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2511,
      ['south'] = 2643
    },
    ['name'] = "草地",
    ['npcs'] = { "蒙古兵", "menggubing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2513,
    ['links'] = {
      ['north'] = 2487,
      ['west'] = 2498
    },
    ['name'] = "花店",
    ['npcs'] = { "老板娘", "laobanniang" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2514,
    ['links'] = {
      ['north'] = 2515,
      ['south'] = 2486
    },
    ['name'] = "中州街",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2515,
    ['desc'] = "出了此门，就不在洛阳城的管辖范围了，门口站着的是守城官兵。站在城楼望出去，外面是一片茅草路，据说可以通往各地，官兵守备也不甚严。不少商贩正是利用这条小路将洛阳的唐三彩贩卖到京城各地。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2516,
      ['south'] = 2514
    },
    ['name'] = "北门",
    ['npcs'] = { "官兵", "guanbing" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2516,
    ['desc'] = "这是洛阳城郊的一条茅草小路，草丛中时有小兽出没，小路向北延伸直达黄河岸边。往东北通往牡丹园，南面可以遥遥看到洛阳城门。",
    ['exits'] = { { "north", "northeast", "south" } },
    ['links'] = {
      ['north'] = 2518,
      ['northeast'] = 2517,
      ['south'] = 2515
    },
    ['name'] = "北郊小路",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2517,
    ['links'] = {
      ['southwest'] = 2516
    },
    ['name'] = "牡丹园",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2518,
    ['desc'] = "这是洛阳城郊的一条茅草小路，东北面仿佛是通往渡口的小路，而南面则是洛阳城门。",
    ['exits'] = { { "northeast", "south", "northup" } },
    ['links'] = {
      ['northeast'] = 2519,
      ['northup'] = 2521,
      ['south'] = 2515
    },
    ['name'] = "北郊小路",
    ['npcs'] = { "挑夫", "tiaofu" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2519,
    ['links'] = {
      ['east'] = 2520,
      ['southwest'] = 2518
    },
    ['name'] = "孟津渡口",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2520,
    ['links'] = {
      ['west'] = 2519
    },
    ['name'] = "负图寺",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2521,
    ['links'] = {
      ['northeast'] = 2522,
      ['northwest'] = 2523,
      ['southdown'] = 2518
    },
    ['name'] = "邙山晚眺",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2522,
    ['links'] = {
      ['southwest'] = 2521
    },
    ['name'] = "吕祖庵",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2523,
    ['links'] = {
      ['southeast'] = 2521
    },
    ['name'] = "上清宫",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2524,
    ['desc'] = "洛阳是历代皇帝之都，规模宏伟，市肆却不甚繁华。你信步走进这条小街，两边商店的门扇又黑又暗，出入其中的，大多衣裳滥褛，显见这里是很大众化的街市。北面是个小酒馆。",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2527,
      ['north'] = 2525,
      ['south'] = 2487
    },
    ['name'] = "石街",
    ['npcs'] = { "流氓", "liumang" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2525,
    ['links'] = {
      ['south'] = 2524
    },
    ['name'] = "酒肆",
    ['npcs'] = { "无赖", "wulai" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2526,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 2049
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2527,
    ['desc'] = "洛阳是历代皇帝之都，规模宏伟，市肆却不甚繁华。你信步走进这条小街，两边商店的门扇又黑又暗，出入其中的，大多衣裳滥褛，显见这里是很大众化的街市。东北面有条小巷。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 2528,
      ['west'] = 2524
    },
    ['name'] = "石街",
    ['npcs'] = { "流氓头", "liumangtou" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2528,
    ['links'] = {
      ['east'] = 2533,
      ['north'] = 2529,
      ['southwest'] = 2527
    },
    ['name'] = "中通巷",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2529,
    ['desc'] = "一片绿茸般的竹林把燥热挡在视野之外，这里是一片清凉世界。小石子路在竹林中穿梭而过，石子间是细密的青苔，透着一股凉爽，自脚跟沁入胸臆。北面是个小院子。琴声益发悦耳了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2530,
      ['south'] = 2528
    },
    ['name'] = "绿竹林",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2530,
    ['links'] = {
      ['northeast'] = 2531,
      ['northwest'] = 2532,
      ['south'] = 2529
    },
    ['name'] = "绿竹小院",
    ['npcs'] = { "绿竹翁", "luzhuweng" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2531,
    ['links'] = {
      ['southwest'] = 2530
    },
    ['name'] = "右舍",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2532,
    ['links'] = {
      ['southeast'] = 2530,
      ['west'] = 2846
    },
    ['name'] = "左舍",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2533,
    ['links'] = {
      ['north'] = 2534,
      ['west'] = 2528
    },
    ['name'] = "铜驼暮雨",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2534,
    ['links'] = {
      ['south'] = 2533
    },
    ['name'] = "金谷春晴",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2535,
    ['desc'] = "这是洛阳城郊的一条茅草土路。洛阳四塞之地，平原远处天际间，隐隐可见群山逶迤。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2489,
      ['south'] = 2536
    },
    ['name'] = "土路",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2536,
    ['links'] = {
      ['north'] = 2535
    },
    ['name'] = "杜康仙庄",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2537,
    ['links'] = {
      ['east'] = 2538,
      ['southwest'] = 2489
    },
    ['name'] = "白马寺",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2538,
    ['links'] = {
      ['west'] = 2537
    },
    ['name'] = "马寺钟声",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2539,
    ['desc'] = "一条青石铺就的官道，向北通往兰州，往东南则到达长安。道路两旁是一片茂密的树林。",
    ['exits'] = { { "southeast", "northwest" } },
    ['links'] = {
      ['northwest'] = 1385,
      ['southeast'] = 2540
    },
    ['name'] = "官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2540,
    ['desc'] = "一条青石铺就的官道，向西北通往兰州，往东南则到达长安。道路两旁是一片茂密的树林。",
    ['exits'] = { { "southeast", "northwest" } },
    ['links'] = {
      ['northwest'] = 2539,
      ['southeast'] = 2541
    },
    ['name'] = "官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2541,
    ['desc'] = "一条青石铺就的官道，向西北通往兰州，往东则到达长安。道路两旁是一片茂密的树林。西边是一座废墟，看起来已经有些年代了。",
    ['exits'] = { { "west", "east", "northwest" } },
    ['links'] = {
      ['east'] = 2543,
      ['northwest'] = 2540,
      ['west'] = 2542
    },
    ['name'] = "官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2542,
    ['links'] = {
      ['east'] = 2541
    },
    ['name'] = "阿房宫",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2543,
    ['desc'] = "这里便是长安西门----安定门。长安为多朝古都，果然不同凡响，城墙以石灰、糯米和土夯成，固若金汤。出城往西门便可直通兰州，几名官兵正在守门。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2544,
      ['west'] = 2541
    },
    ['name'] = "安定门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2544,
    ['desc'] = "你正走在长安西大街上，毕竟曾为多朝古都，气派非比寻常。南边是碑林，北边是个热闹的客栈，来自各地的人们进进出出，据说也是情人们的幽会地点。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2545,
      ['north'] = 2558,
      ['south'] = 2560,
      ['west'] = 2543
    },
    ['name'] = "西大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2545,
    ['desc'] = "你正走在长安西大街上，毕竟曾为多朝古都，气派非比寻常。北边是鼓楼，相传当年天子曾在此鸣鼓点将，往南可以到长安城内有名的“清馨”茶馆。东南方向则是大名鼎鼎的飞马镖局。",
    ['exits'] = { { "north", "west", "south", "east", "southeast" } },
    ['links'] = {
      ['east'] = 2546,
      ['north'] = 2575,
      ['south'] = 2561,
      ['southeast'] = 2921,
      ['west'] = 2544
    },
    ['name'] = "西大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2546,
    ['desc'] = "这里便是长安城的中心，东南西北四条大街交汇于此。广场中央一座巍峨高大的钟楼耸立于前，和市北的鼓楼遥相呼应，很是有些气势。每到清晨，响亮的钟声便会伴着淡淡雾气传向长安城的大街小巷。路口车水马龙，来往人潮不断。",
    ['exits'] = { { "up", "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2548,
      ['north'] = 2576,
      ['south'] = 2565,
      ['up'] = 2547,
      ['west'] = 2545
    },
    ['name'] = "中央广场",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2547,
    ['desc'] = "钟楼建于明洪武一十三年。青条石为方基，巨木为塔楼。楼内悬挂巨钟一口，用以报时，钟楼因此得名。楼前是个热闹的广场，西南可以看到天下闻名的碑林，西北和钟楼遥相呼应。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 2546
    },
    ['name'] = "钟楼",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2548,
    ['desc'] = "你正走在长安东大街上，一条宽阔的青石板街道，向东西两头延伸。南边是一座简朴的院子，半月形的大门上方写着“关中书院”四个烫金大字，苍劲有力。里面不时地传来学生们抑扬顿挫的读书声，和北边嘈杂之声混杂在一起。北面就是长安乐坊了。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2549,
      ['north'] = 2586,
      ['south'] = 2585,
      ['west'] = 2546
    },
    ['name'] = "东大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2549,
    ['desc'] = "你走在东大街上，踩着坚实的青石板地面。东边是东城门，可以听到守城官兵的吆喝声，与西边朗朗的读书声混杂在一起。南边是个小铺子，专门卖一些纪念品。北边是块空地，种着一些花卉。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2550,
      ['north'] = 2588,
      ['south'] = 2587,
      ['west'] = 2548
    },
    ['name'] = "东大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2550,
    ['links'] = {
      ['east'] = 2551,
      ['west'] = 2549
    },
    ['name'] = "长乐门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2551,
    ['links'] = {
      ['east'] = 2552,
      ['west'] = 2550
    },
    ['name'] = "灞桥",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2552,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。往东南通向函谷关，往西则直达长安城。",
    ['exits'] = { { "southeast", "west" } },
    ['links'] = {
      ['southeast'] = 2553,
      ['west'] = 2551
    },
    ['name'] = "大官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2553,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。往东通向函谷关，往西北则直达长安城。",
    ['exits'] = { { "east", "northwest" } },
    ['links'] = {
      ['east'] = 2554,
      ['northwest'] = 2552
    },
    ['name'] = "大官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2554,
    ['links'] = {
      ['east'] = 2555,
      ['southwest'] = 644,
      ['west'] = 2553
    },
    ['name'] = "终南山口",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2555,
    ['desc'] = "这是一条宽阔笔直的官道，足可容得下十马并驰。往东通向函谷关，往西则直达长安城。北边有一条小路通往山里。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2556,
      ['west'] = 2554
    },
    ['name'] = "大官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2556,
    ['links'] = {
      ['east'] = 2557,
      ['west'] = 2555
    },
    ['name'] = "函谷关",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2557,
    ['links'] = {
      ['eastup'] = 1392,
      ['west'] = 2556
    },
    ['name'] = "关洛道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2558,
    ['links'] = {
      ['north'] = 2559,
      ['south'] = 2544,
      ['up'] = 3017
    },
    ['name'] = "云来客栈",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2559,
    ['desc'] = "这是客店后的马厩，常年供应新鲜草料。扬州民风淳朴，马夫们会把马牵到马厩好生照看，将它们喂饱饮足，再洗刷得干乾净净，一直伺候到客人上路。马厩中堆放著几堆草料，正中有一口泔槽。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2558
    },
    ['name'] = "马厩",
    ['npcs'] = { "大车", "dache", "大青马", "daqingma", "小马驹", "xiaoma", "红马", "hongma", "马夫", "mafu", "黄骠马", "huangbiaoma" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2560,
    ['links'] = {
      ['east'] = 2561,
      ['north'] = 2544
    },
    ['name'] = "碑林",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2561,
    ['links'] = {
      ['east'] = 2565,
      ['north'] = 2545,
      ['southeast'] = 2564,
      ['southwest'] = 2562,
      ['west'] = 2560
    },
    ['name'] = "枣巷",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2562,
    ['links'] = {
      ['northeast'] = 2561
    },
    ['name'] = "清馨茶馆",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2563,
    ['desc'] = "你从听雨居的活动机关中掉到了一艘小舟上，船上的船夫对你说：“坐稳了”，咱们这就到曼佗罗山庄去。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      [''] = 2924,
      ['out'] = 2074
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2564,
    ['links'] = {
      ['northwest'] = 2561
    },
    ['name'] = "东岳庙",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2565,
    ['desc'] = "你正走在长安南大街上，北边是一个热闹的广场，人声鼎沸，东边不时地传来金属撞击声，和西边安静的小巷形成鲜明的对比。",
    ['exits'] = { { "north", "west", "east", "south" } },
    ['links'] = {
      ['east'] = 2566,
      ['north'] = 2546,
      ['south'] = 2567,
      ['west'] = 2561
    },
    ['name'] = "南大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2566,
    ['desc'] = "这是一家简陋的打铁铺，中心摆着一个火炉，炉火把四周照得一片通红，你一走进去就感到浑身火热。墙角堆满了已完工和未完工的菜刀、铁锤、铁棍、匕首、盔甲等物。一位铁匠满头大汗挥舞着铁锤，专心致志地在打铁。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2565
    },
    ['name'] = "打铁铺",
    ['npcs'] = { "铁匠", "tiejiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2567,
    ['desc'] = "你正走在长安南大街上，南大街乃是城里的繁华地段，几个客商正将货物贩往杂货铺。往南可以看到南门，东边则是个热闹的杂货铺。",
    ['exits'] = { { "north", "west", "east", "south" } },
    ['links'] = {
      ['east'] = 2569,
      ['north'] = 2565,
      ['south'] = 2570,
      ['west'] = 2568
    },
    ['name'] = "南大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2568,
    ['desc'] = "这里是长安驿站。由于各个城市进出长安的物资传送都要通过这里，因此驿站里人群进进出出，一片忙碌的景象。站前竖着一溜石桩，绑着一些驿马和大车，几个车夫正在四处招揽生意。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2567
    },
    ['name'] = "驿站",
    ['npcs'] = { "大车", "dache", "大青马", "daqingma", "小马驹", "xiaoma", "红马", "hongma", "马夫", "mafu", "黄骠马", "huangbiaoma" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2569,
    ['links'] = {
      ['west'] = 2567
    },
    ['name'] = "南北行",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2570,
    ['links'] = {
      ['north'] = 2567,
      ['south'] = 2572,
      ['up'] = 2571
    },
    ['name'] = "永宁门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2571,
    ['links'] = {
      ['down'] = 2570
    },
    ['name'] = "奎星楼",
    ['npcs'] = { "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2572,
    ['desc'] = "这是一条青石铺就的宽阔笔直的官道，道旁种满了路树，足可容得下十马并驰。往东南通向大雁塔，往西南通向小雁塔。往北则直达长安城。",
    ['exits'] = { { "southeast", "north", "southwest" } },
    ['links'] = {
      ['north'] = 2570,
      ['southeast'] = 2573,
      ['southwest'] = 2574
    },
    ['name'] = "大官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2573,
    ['links'] = {
      ['northwest'] = 2572
    },
    ['name'] = "大雁塔",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2574,
    ['links'] = {
      ['northeast'] = 2572
    },
    ['name'] = "小雁塔",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2575,
    ['desc'] = "鼓楼建于明洪武一十三年。青条石为基，青砖为楼，稳重厚实。门楼内安放大鼓一张，相传当年天子在此击鼓点将，连洛阳都能听到。楼前檐下悬挂蓝底金字木匾(bian)，和城中心的钟楼遥相呼应。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2545
    },
    ['name'] = "鼓楼",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2576,
    ['desc'] = "你正走在长安北大街上。西边是一家钱庄，可以听到叮叮当当的金银声音。东边个兵营，长安守军驻扎在内，不时传来操练之声。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2578,
      ['north'] = 2579,
      ['south'] = 2546,
      ['west'] = 2577
    },
    ['name'] = "北大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2577,
    ['links'] = {
      ['east'] = 2576
    },
    ['name'] = "相记钱庄",
    ['npcs'] = { "蔡老板", "cailaoban" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2578,
    ['desc'] = "这里是长安守军驻扎地，一对官兵正在操练。你最好赶紧走开，不然被随便安个罪名关进大牢可不是好玩的。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2576
    },
    ['name'] = "兵营",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2579,
    ['desc'] = "你正走在长安北大街上。东边是个酒楼，往北就是城门了。西面一群喇嘛进进出出，原来是个喇嘛庙。里面不知道供的是什么佛爷。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2581,
      ['north'] = 2583,
      ['south'] = 2576,
      ['west'] = 2580
    },
    ['name'] = "北大街",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2580,
    ['links'] = {
      ['east'] = 2579,
      ['west'] = 2839
    },
    ['name'] = "万安寺",
    ['npcs'] = { "鹤笔翁", "hebiweng" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2581,
    ['links'] = {
      ['down'] = 2582,
      ['west'] = 2579
    },
    ['name'] = "谪仙楼",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2582,
    ['links'] = {
      ['up'] = 2581
    },
    ['name'] = "地窖",
    ['npcs'] = { "朱元璋", "zhuyuanzhang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2583,
    ['links'] = {
      ['north'] = 2584,
      ['south'] = 2579
    },
    ['name'] = "安远门",
    ['npcs'] = { "官兵", "guanbing", "武将", "wujiang" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2584,
    ['desc'] = "这是一条青石铺就的宽阔笔直的官道，道旁种满了路树，足可容得下十马并驰。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2583
    },
    ['name'] = "大官道",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2585,
    ['links'] = {
      ['north'] = 2548
    },
    ['name'] = "关中书院",
    ['npcs'] = { "冯从吾", "fengcongwu" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2586,
    ['links'] = {
      ['south'] = 2548,
      ['up'] = 2847
    },
    ['name'] = "长安乐坊",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2587,
    ['links'] = {
      ['north'] = 2549
    },
    ['name'] = "小铺子",
    ['npcs'] = { "大嫂", "dasao" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2588,
    ['links'] = {
      ['south'] = 2549
    },
    ['name'] = "花场",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2589,
    ['links'] = {
      ['an stone;down'] = 2590,
      ['out'] = 1445
    },
    ['name'] = "石棺里",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2590,
    ['desc'] = "这是一个终年不见天日的甬道，因此阴暗潮湿地令人难以忍受。地上四处可见各种毒虫的尸体和残血，十分腐臭难闻。",
    ['exits'] = { { "west", "up", "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2594,
      ['north'] = 2592,
      ['south'] = 2593,
      ['up'] = 2589,
      ['west'] = 2591
    },
    ['name'] = "甬道",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2591,
    ['desc'] = "这是一个极小的石房，看起来只容得下几个人。正前方的石壁上挂有星宿老仙的画像(hua)，画像前放了两个蒲团(hassock)。看来这里似乎是星宿派修练武功的秘地。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2590
    },
    ['name'] = "小石房",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2592,
    ['desc'] = "这是一个极小的石房，看起来只容得下几个人。正前方的石壁上挂有星宿老仙的画像(hua)，画像前放了两个蒲团(hassock)。看来这里似乎是星宿派修练武功的秘地。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2590
    },
    ['name'] = "小石房",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2593,
    ['desc'] = "这是一个极小的石房，看起来只容得下几个人。正前方的石壁上挂有星宿老仙的画像(hua)，画像前放了两个蒲团(hassock)。看来这里似乎是星宿派修练武功的秘地。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2590
    },
    ['name'] = "小石房",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2594,
    ['desc'] = "这是一个极小的石房，看起来只容得下几个人。正前方的石壁上挂有星宿老仙的画像(hua)，画像前放了两个蒲团(hassock)。看来这里似乎是星宿派修练武功的秘地。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2590
    },
    ['name'] = "小石房",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2595,
    ['desc'] = "这里是星宿海旁边的森林，高大的松树几乎把所有的光线都遮掩住了。地上到处都是残枝败叶，每踏出一步都会发出吱吱的声响，远处不时传来一阵阵枭鸣，使人毛骨悚然。",
    ['esc'] = 1440,
    ['exits'] = { { "north", "northeast", "northwest", "south" } },
    ['links'] = {
      ['north'] = 2597,
      ['northeast'] = 2598,
      ['northwest'] = 2596,
      ['south'] = 1440
    },
    ['name'] = "星宿密林",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2596,
    ['desc'] = "这里是星宿海旁边的森林，高大的松树几乎把所有的光线都遮掩住了。地上到处都是残枝败叶，每踏出一步都会发出吱吱的声响，远处不时传来一阵阵枭鸣，使人毛骨悚然。",
    ['esc'] = 2595,
    ['exits'] = { { "east", "southeast" } },
    ['links'] = {
      ['east'] = 2595,
      ['southeast'] = 2599
    },
    ['name'] = "星宿密林",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2597,
    ['desc'] = "这里是星宿海旁边的森林，高大的松树几乎把所有的光线都遮掩住了。地上到处都是残枝败叶，每踏出一步都会发出吱吱的声响，远处不时传来一阵阵枭鸣，使人毛骨悚然。",
    ['esc'] = 2595,
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 2595,
      ['west'] = 2596
    },
    ['name'] = "星宿密林",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2598,
    ['desc'] = "这里是星宿海旁边的森林，高大的松树几乎把所有的光线都遮掩住了。地上到处都是残枝败叶，每踏出一步都会发出吱吱的声响，远处不时传来一阵阵枭鸣，使人毛骨悚然。",
    ['esc'] = 2595,
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2599,
      ['west'] = 1458
    },
    ['name'] = "星宿密林",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2599,
    ['desc'] = "这里是星宿海旁边的森林，高大的松树几乎把所有的光线都遮掩住了。地上到处都是残枝败叶，每踏出一步都会发出吱吱的声响，远处不时传来一阵阵枭鸣，使人毛骨悚然。",
    ['exits'] = { { "east", "southeast" }, { "northeast", "southwest" }, { "east", "northeast" }, { "east", "southwest" } },
    ['links'] = {
      ['east'] = 2599,
      ['northeast'] = 2599,
      ['southeast'] = 2599,
      ['southwest'] = 2599
    },
    ['name'] = "星宿密林",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2600,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3018,
      ['north'] = 2600,
      ['south'] = 1403,
      ['west'] = 2600
    },
    ['name'] = "沙漠",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 2601,
    ['links'] = {
      ['swim down'] = 2481,
      ['swim up'] = 2602
    },
    ['name'] = "水底通道",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2602,
    ['links'] = {
      ['pa up'] = 2603,
      ['swim down'] = 2601
    },
    ['name'] = "水潭表面",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2603,
    ['items'] = { "鹅卵石", "eluanshi" },
    ['links'] = {
      ['get eluan shi;jump tan'] = 2602,
      ['north'] = 2929
    },
    ['name'] = "水潭岸边",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2604,
    ['links'] = {
      ['east'] = 2605,
      ['northup'] = 2655,
      ['southup'] = 2614,
      ['west'] = 2482
    },
    ['name'] = "白虎内门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2605,
    ['desc'] = "这是一条宽阔的青石街道，向东西两头延伸。西面是白虎内门，东边是一个大十字街口，只见人来人往，络绎不绝。南边是大校场。北面是襄阳城的西兵营，隐隐能听见里面传来的宋兵的操练声。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2606,
      ['north'] = 2656,
      ['south'] = 2657,
      ['west'] = 2604
    },
    ['name'] = "西大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2606,
    ['desc'] = "这儿是很大的十字街口，北边是西内大街，南面是一座彩楼，楼前高高的挂着一方大匾，上面用正楷写着“聚义馆”，落款“朱子柳”。东边通向中央广场，西面可达白虎门。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2607,
      ['north'] = 2658,
      ['south'] = 2681,
      ['west'] = 2605
    },
    ['name'] = "西大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2607,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。西边是一个大十字街口。东面是襄阳的中央广场，北边是人称郭大侠郭靖的府邸大门，不时地有人从那里进进出出。南面是一家当铺，听说里面常能买到你所需的东西。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2608,
      ['north'] = 2691,
      ['south'] = 2690,
      ['west'] = 2606
    },
    ['name'] = "西大街",
    ['npcs'] = { "穷汉", "poorman" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2608,
    ['desc'] = "这里是襄阳的中央广场，铺着青石地面。东面通向青龙门，西面通向白虎门，南面直达朱雀门，远远地你可看到北面是襄阳安抚使衙门。近年来蒙古大军屡次攻打襄阳，官府为防止蒙古奸细混杂进来，已经不允许人们在此聚集。只见一队官兵在此往来巡逻，你还是快离开吧。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2609,
      ['north'] = 2698,
      ['south'] = 2709,
      ['west'] = 2607
    },
    ['name'] = "中央广场",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2609,
    ['desc'] = "这是一条宽阔的青石板街道，向东西两头延伸。东边是一个大十字街口。西面是襄阳的中央广场，北边是襄阳守城大将王坚的府邸大门，只见那儿守备森严，闲杂人等一般是不能接近的。南面飘来一缕缕的药香，噢，原来是一家药铺。",
    ['exits'] = { { "north", "west", "south", "east", "southeast" } },
    ['links'] = {
      ['east'] = 2610,
      ['north'] = 2700,
      ['south'] = 2703,
      ['southeast'] = 1120,
      ['west'] = 2608
    },
    ['name'] = "东大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2610,
    ['desc'] = "这儿是很大的十字街口，北边是东内大街，南面是一条街道，听说有钱人一般都住在里面，东面通向襄阳城的青龙门，向西可到达中央广场。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2611,
      ['north'] = 2679,
      ['south'] = 2704,
      ['west'] = 2609
    },
    ['name'] = "东大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2611,
    ['desc'] = "这是一条宽阔的青石街道，向东西两头延伸。东面是青龙内门，南边是木匠铺，锯木声、刨木声声声入耳。北面是襄阳城的东兵营，隐隐能听见里面传来宋兵的操练声。西边是一个十字街口，只见人来人往、络绎不绝。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2612,
      ['north'] = 2708,
      ['south'] = 2707,
      ['west'] = 2610
    },
    ['name'] = "东大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2612,
    ['links'] = {
      ['east'] = 2613,
      ['northup'] = 2634,
      ['southup'] = 2633,
      ['west'] = 2611
    },
    ['name'] = "青龙内门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2613,
    ['links'] = {
      ['west'] = 2612
    },
    ['name'] = "青龙外门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2614,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2604,
      ['southup'] = 2615
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2615,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2614,
      ['southup'] = 2616
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2616,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2615,
      ['southup'] = 2617
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2617,
    ['desc'] = "这里是襄阳的西城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "northdown", "southeast" } },
    ['links'] = {
      ['northdown'] = 2616,
      ['southeast'] = 2618
    },
    ['name'] = "西城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2618,
    ['desc'] = "这里是襄阳的南城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "eastdown", "northwest" } },
    ['links'] = {
      ['eastdown'] = 2619,
      ['northwest'] = 2617
    },
    ['name'] = "南城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2619,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2620,
      ['westup'] = 2618
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2620,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2621,
      ['westup'] = 2619
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2621,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2622,
      ['westup'] = 2620
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2622,
    ['links'] = {
      ['eastup'] = 2626,
      ['north'] = 2715,
      ['south'] = 2623,
      ['westup'] = 2621
    },
    ['name'] = "朱雀内门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2623,
    ['links'] = {
      ['east'] = 2625,
      ['north'] = 2622,
      ['south'] = 2483,
      ['west'] = 2624
    },
    ['name'] = "朱雀外门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2624,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，这里几十里都没了人烟。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2623
    },
    ['name'] = "草地",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2625,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，这里几十里都没了人烟。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2623
    },
    ['name'] = "草地",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2626,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2627,
      ['westdown'] = 2622
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2627,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2628,
      ['westdown'] = 2626
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2628,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2629,
      ['westdown'] = 2627
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2629,
    ['desc'] = "这里是襄阳的南城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "northeast", "westdown" } },
    ['links'] = {
      ['northeast'] = 2630,
      ['westdown'] = 2628
    },
    ['name'] = "南城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2630,
    ['desc'] = "这里是襄阳的东城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "northdown", "southwest" } },
    ['links'] = {
      ['northdown'] = 2631,
      ['southwest'] = 2629
    },
    ['name'] = "东城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2631,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2632,
      ['southup'] = 2630
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2632,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2633,
      ['southup'] = 2631
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2633,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2612,
      ['southup'] = 2632
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2634,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2635,
      ['southdown'] = 2612
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2635,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2636,
      ['southdown'] = 2634
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2636,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2637,
      ['southdown'] = 2635
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2637,
    ['desc'] = "这里是襄阳的东城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "northwest", "southdown" } },
    ['links'] = {
      ['northwest'] = 2638,
      ['southdown'] = 2636
    },
    ['name'] = "东城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2638,
    ['desc'] = "这里是襄阳的北城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "southeast", "westdown" } },
    ['links'] = {
      ['southeast'] = 2637,
      ['westdown'] = 2639
    },
    ['name'] = "北城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2639,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2638,
      ['westdown'] = 2640
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2640,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2639,
      ['westdown'] = 2641
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2641,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2640,
      ['westdown'] = 2642
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2642,
    ['links'] = {
      ['eastup'] = 2641,
      ['north'] = 2643,
      ['south'] = 2669,
      ['westup'] = 2648
    },
    ['name'] = "玄武内门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2643,
    ['links'] = {
      ['east'] = 2645,
      ['north'] = 2512,
      ['south'] = 2642,
      ['west'] = 2644
    },
    ['name'] = "玄武外门",
    ['npcs'] = { "裨将", "pijiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2644,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，蒙古兵驰骋来去，以为牧场，尘土飞扬，甚是嚣张。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2643
    },
    ['name'] = "草地",
    ['npcs'] = { "蒙古兵", "menggubing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2645,
    ['desc'] = "这是襄阳城外的草地。蒙古兵进犯以来，这里的百姓全进城了，蒙古兵驰骋来去，以为牧场，尘土飞扬，甚是嚣张。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 2646,
      ['west'] = 2643
    },
    ['name'] = "草地",
    ['npcs'] = { "蒙古兵", "menggubing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2646,
    ['links'] = {
      ['northeast'] = 2647,
      ['south'] = 2645
    },
    ['name'] = "山间小路",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2647,
    ['links'] = {
      ['look boat;jump boat'] = 3093,
      ['southwest'] = 2646
    },
    ['name'] = "小溪边",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2648,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2642,
      ['westup'] = 2649
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2649,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2648,
      ['westup'] = 2650
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2650,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "eastdown", "westup" } },
    ['links'] = {
      ['eastdown'] = 2649,
      ['westup'] = 2651
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2651,
    ['desc'] = "这里是襄阳的北城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "eastdown", "southwest" } },
    ['links'] = {
      ['eastdown'] = 2650,
      ['southwest'] = 2652
    },
    ['name'] = "北城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2652,
    ['desc'] = "这里是襄阳的西城头。一些宋兵正在城头巡逻，一个牙将正在这儿负责接受各种守城材料，一些弓箭手正拈弓搭箭紧盯着城下的动静。",
    ['exits'] = { { "northeast", "southdown" } },
    ['links'] = {
      ['northeast'] = 2651,
      ['southdown'] = 2653
    },
    ['name'] = "西城头",
    ['npcs'] = { "牙将", "yajiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2653,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2652,
      ['southdown'] = 2654
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2654,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2653,
      ['southdown'] = 2655
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2655,
    ['desc'] = "这是登向城头的石阶，因为城墙很高，所以很陡。石阶两侧有可供拉车上下的斜坡道。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2654,
      ['southdown'] = 2604
    },
    ['name'] = "石阶",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2656,
    ['desc'] = "这里是兵营，密密麻麻到处都是官兵，有的在武将的指挥下列队操练，有的独自在练功，有的坐着、躺着正在休息。南墙下坐着主帅，不动声色地寻视着四周。看到你进来，他们全都向你瞪大眼睛盯着你。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2605
    },
    ['name'] = "兵营",
    ['npcs'] = { "佐将", "zuojiang", "偏将", "pianjiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2657,
    ['desc'] = "这是襄阳守军用来校阅军士的地方。只见校场正中巍巍搭着一座高台，台南排列着千余张椅子板凳。台前竖着两根旗杆，旗杆顶上有着硕大的旗斗。校场里聚集着数百个四袋以上的丐帮弟子。他们都是来竞选新任丐帮帮主的。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2605
    },
    ['name'] = "大校场",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2658,
    ['desc'] = "这是一条青石铺就的大街。隐隐地能望见南面是一座很高的彩楼，东面是一堵盖着红色琉璃瓦的高墙，里面是郭府大院。西面是襄阳城老字号的客店，北面是青石铺的大街。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2660,
      ['south'] = 2606,
      ['west'] = 2659
    },
    ['name'] = "西内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2659,
    ['links'] = {
      ['east'] = 2658
    },
    ['name'] = "襄阳客栈",
    ['npcs'] = { "武敦儒", "wudunru" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2660,
    ['desc'] = "这是一条青石铺就的大街。北面是十字街口。隐隐地能望见南面是一座很高的彩楼，东面是一堵盖着红色琉璃瓦的高墙，里面是郭府大院。西面是襄阳城内新开的一家书店，听说里面能买到很好的书。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2662,
      ['south'] = 2658,
      ['west'] = 2661
    },
    ['name'] = "西内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2661,
    ['links'] = {
      ['east'] = 2660
    },
    ['name'] = "书店",
    ['npcs'] = { "书店老板", "shudianlaoban" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2662,
    ['desc'] = "因为这儿是十字街口，所以非常热闹。小商小贩们在向行人吆喝着，兜售他们的商品。虽然襄阳饱受蒙古军侵扰，但这儿看不出人们有丝毫的紧张，好象他们已司空见惯、习以为常了。北面和西面是胡同，许多襄阳城的老百姓住在里面，东面和南面是青石铺就的大街。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2666,
      ['north'] = 2665,
      ['south'] = 2660,
      ['west'] = 2663
    },
    ['name'] = "大街口",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2663,
    ['desc'] = "这里是襄阳城内老百姓的居住区。只见胡同两边是有些小店面，有米行、小杂货铺等。一些居民从这里进进出出。",
    ['exits'] = { { "east" }, { "east", "enter" } },
    ['links'] = {
      ['east'] = 2662
    },
    ['name'] = "胡同",
    ['npcs'] = { "男孩", "boy", "小孩", "kid" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2664,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      [''] = 2922,
      ['out'] = 2049
    },
    ['name'] = "小舟",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2665,
    ['desc'] = "这里是襄阳城内老百姓的居住区。只见胡同两边是有些小店面，有米行、小杂货铺等。一些居民从这里进进出出。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2662
    },
    ['name'] = "胡同",
    ['npcs'] = { "女孩", "girl" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2666,
    ['desc'] = "这是一条用青石铺就的大道。只见北面是一条铺面很大的杂货铺，听说里面能买到许多东西。向东就是丁字街口，西面也是一个大街口，你好象看到一条大街通向南面。南面是一堵上盖红色琉璃瓦的高墙，里面是襄阳安抚使吕文德安排给他的布衣客卿、人称郭大侠郭靖的府邸。",
    ['exits'] = { { "north", "east", "west" } },
    ['links'] = {
      ['east'] = 2668,
      ['north'] = 2667,
      ['west'] = 2662
    },
    ['name'] = "北内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2667,
    ['links'] = {
      ['south'] = 2666
    },
    ['name'] = "新罗坊",
    ['npcs'] = { "高丽商", "gaolishang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2668,
    ['links'] = {
      ['east'] = 2672,
      ['north'] = 2669,
      ['west'] = 2666
    },
    ['name'] = "丁字街口",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2669,
    ['desc'] = "这是一条宽阔的青石街道，向南北两头延伸。北面是玄武内门，南边显得很繁忙。东边是一茶馆，一面上书“茶”的招幡在风中轻轻地摇曳着，一股股茶香扑面而来。西面是襄阳城的北兵营，隐隐能听见里面传来的操练声。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2671,
      ['north'] = 2642,
      ['south'] = 2668,
      ['west'] = 2670
    },
    ['name'] = "北大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2670,
    ['desc'] = "这里是兵营，密密麻麻到处都是官兵，有的在武将的指挥下列队操练，有的独自在练功，有的坐着、躺着正在休息。南墙下坐着主帅，不动声色地寻视着四周。看到你进来，他们全都向你瞪大眼睛盯着你。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2669
    },
    ['name'] = "兵营",
    ['npcs'] = { "佐将", "zuojiang", "偏将", "pianjiang", "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2671,
    ['desc'] = "你一走进来，就闻到一股茶香沁入心脾，精神为之一爽。几张八仙桌一字排开，坐满了客人，或高声谈论战局，或交头接耳元兵势大。你要想打听什么，恐怕不是时候。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2669
    },
    ['name'] = "茶馆",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2672,
    ['desc'] = "这是一条用青石铺就的大道。只见北面不时的有马车飞奔而出，噢，北面是车行。向西就是丁字街口，东面也是一个大街口，你好象看到一条大街通向南面。南面是一堵上盖红色琉璃瓦的高墙，里面是襄阳守城大将王坚的府邸。",
    ['exits'] = { { "north", "east", "west" } },
    ['links'] = {
      ['east'] = 2674,
      ['north'] = 2673,
      ['west'] = 2668
    },
    ['name'] = "北内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2673,
    ['desc'] = "这里是襄阳城内唯一一家车马行。你可花钱租辆马车到各个地方去，能节约不少体力。近来因为郭夫人----黄蓉正在组织人力四处搜集防城材料，马夫积极响应，免费提供推车来运送各种防城材料。西边马厩雨檐下的烂木柱上钉着一块破木牌(paizi)。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2672
    },
    ['name'] = "马厩",
    ['npcs'] = { "大青马", "daqingma", "大车", "dache", "马夫", "mafu", "小马驹", "xiaoma", "红马", "hongma", "黄骠马", "huangbiaoma", "草料", "cao" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2674,
    ['desc'] = "因为这儿是十字街口，所以非常热闹。小商小贩们在向行人吆喝着，兜售他们的商品。虽然襄阳饱受蒙古军侵扰，但这儿看不出人们有丝毫的紧张，好象他们已司空见惯、习以为常了。北面和东面是小弄，许多襄阳城的老百姓住在里面，南面和西面是青石铺就的大街。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2676,
      ['north'] = 2675,
      ['south'] = 2677,
      ['west'] = 2672
    },
    ['name'] = "大街口",
    ['npcs'] = { "小孩", "kid" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2675,
    ['desc'] = "这里是襄阳城内老百姓的居住区。只见小弄两边是有些小店面，有米行、小杂货铺等。一些居民从这里进进出出。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2674
    },
    ['name'] = "胡同",
    ['npcs'] = { "男孩", "boy", "女孩", "girl" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2676,
    ['desc'] = "这里是襄阳城内老百姓的居住区。只见小弄两边是有些小店面，有米行、小杂货铺等。一些居民从这里进进出出。",
    ['exits'] = { { "west" }, { "west", "gate" } },
    ['links'] = {
      ['west'] = 2674
    },
    ['name'] = "胡同",
    ['npcs'] = { "小孩", "kid" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2677,
    ['desc'] = "这是一条青石铺就的大街。西面是一堵盖着红色琉璃瓦的高墙，里面是襄阳守城大将王坚的府邸大院。东面是忠烈祠，因为十余年来，为保卫襄阳、抵抗蒙古军的侵略而牺牲的人特别多，前往上香祭奠的人络绎不绝。北面是一个十字街道，只见人来人往，非常热闹，南面是用青石铺的街道。",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2678,
      ['north'] = 2674,
      ['south'] = 2679
    },
    ['name'] = "东内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2678,
    ['links'] = {
      ['west'] = 2677
    },
    ['name'] = "忠烈祠",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2679,
    ['desc'] = "这是一条青石铺就的大街。西面是一堵盖着红色琉璃瓦的高墙，里面是襄阳守城大将王坚的府邸大院。东面是是一座镖局，北面是用青石铺的大街道。南面是一个大的十字街道，只见人来人往，非常热闹。",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 2680,
      ['north'] = 2677,
      ['south'] = 2610
    },
    ['name'] = "东内大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2680,
    ['desc'] = "你来到一座结构宏伟的建筑前，左右石坛上各插着一根两丈多高的旗杆，杆上青旗飘扬。右首旗子用金线绣着一头张牙舞爪的狮子，狮子上头有一只蝙蝠飞翔。左首旗子上写着“福威镖局襄阳分号”八个黑字，银钩铁划，刚劲非凡。入口排着两条长凳，几名镖头坐着把守。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2679
    },
    ['name'] = "福威镖局",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2681,
    ['desc'] = "这里是襄阳安抚使按照郭靖、黄蓉的意思建的用来安置各地前来效力的义士的地方。南面是一条长长的通廊，东西两边是练武场。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2683,
      ['north'] = 2606,
      ['south'] = 2684,
      ['west'] = 2682
    },
    ['name'] = "大院",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2682,
    ['desc'] = "这里是聚义馆中用来练功的地方。有几个人正在专心致致地练武，有几个手持兵器，在互相拆招。身法灵动，犹如穿花蝴蝶一般，你不禁看花了眼，别的人则坐在地上的蒲团上苦练内力。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2681
    },
    ['name'] = "练功场",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2683,
    ['desc'] = "这里是聚义馆中用来练功的地方。有几个人正在专心致致地练武，有几个手持兵器，在互相拆招。身法灵动，犹如穿花蝴蝶一般，你不禁看花了眼，别的人则坐在地上的蒲团上苦练内力。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2681
    },
    ['name'] = "练功场",
    ['npcs'] = { "木人", "muren" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2684,
    ['links'] = {
      ['north'] = 2681,
      ['south'] = 2685
    },
    ['name'] = "水上走廊",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2685,
    ['desc'] = "这是聚义馆的大花园。园内种着各种各样的花草，清风吹来，你能闻到股股花香。园内东西两侧各有一排厢房，北面是一湖池水，水上架着走廊，直通西大街。南面是馆内厨房，东南方向有一间物品房。",
    ['exits'] = { { "southeast", "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2686,
      ['north'] = 2684,
      ['south'] = 2688,
      ['southeast'] = 2689,
      ['west'] = 2687
    },
    ['name'] = "花园",
    ['npcs'] = { "郭芙", "guofu" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2686,
    ['links'] = {
      ['west'] = 2685
    },
    ['name'] = "女客房",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2687,
    ['links'] = {
      ['east'] = 2685
    },
    ['name'] = "男客房",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2688,
    ['desc'] = "这儿是聚义馆的厨房，一般只有白天有几个烧饭师傅在烧火做饭，供应（serve）伙食，到了晚上就看你的运气了。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2685
    },
    ['name'] = "厨房",
    ['npcs'] = { "烧饭师傅", "shaofanshifu" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2689,
    ['links'] = {
      ['northwest'] = 2685
    },
    ['name'] = "物品房",
    ['npcs'] = { "武修文", "wuxiuwen" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2690,
    ['desc'] = "这是家远近闻名的当铺，三开间的门面，一块写着『邱航当铺』四个金字的黑匾，足足七尺高的紫檀木的柜台被磨得光可照人，你一进去就有一种压抑和悲怅的感觉，柜台后的老板邱航头也不抬的只顾拨拉着算盘，柜台上方挂着一块花木牌子(paizi) 。据街坊们说铁面当铺给的价还不算最坏，并且从不问货的来处，除了活人什么都收，所以生意很不错。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2607
    },
    ['name'] = "当铺",
    ['npcs'] = { "邱航", "qiuhang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2691,
    ['links'] = {
      ['north'] = 2692,
      ['south'] = 2607
    },
    ['name'] = "郭府大门",
    ['npcs'] = { "家丁", "jiading" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2692,
    ['links'] = {
      ['north'] = 2693,
      ['south'] = 2691
    },
    ['name'] = "郭府大院",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2693,
    ['links'] = {
      ['north'] = 2694,
      ['south'] = 2692
    },
    ['name'] = "郭府客厅",
    ['npcs'] = { "耶律齐", "yelvqi" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2694,
    ['links'] = {
      ['east'] = 2696,
      ['north'] = 2697,
      ['south'] = 2693,
      ['west'] = 2695
    },
    ['name'] = "郭府后花园",
    ['npcs'] = { "葡萄", "putao" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2695,
    ['desc'] = "这里是郭府客人们的住处，整整齐齐的一排平房。门的左右两边各是一张床，床上的被褥被叠得整整齐齐。床头正对的地方摆着一张桌子，旁边还放着一张椅子。桌上整齐地放着文房四宝，旁边还放着几本书。地上摆着一盆牡丹花，一丝清香萦绕房中。因为郭靖是当今的大英雄，所以江湖上有不少豪杰每年都来拜访他。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2694
    },
    ['name'] = "客房",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2696,
    ['desc'] = "这里就是郭靖和黄蓉的卧室。屋子里的陈设很简单。门的左边有一张软床。床上的被褥被叠得整整齐齐。床头正对的地方摆着一张梳妆台。桌上摆着一个光亮的铜镜，铜镜旁边的花瓶里，有一束百合花，正在散发出淡淡的幽香。里边放着两张木椅，中间是一茶几，上面摆着一盆山茶花。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2694
    },
    ['name'] = "卧室",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2697,
    ['desc'] = "这是郭靖的书房。右边是书架，上面陈列着道家和儒家的一些典籍，却没有一本与武学有关的书。左边靠窗的地方摆着一张木桌，上面放着笔墨纸砚，边上放着几本书，摆放得整整齐齐，搽拭得一尘不染，阁里到处被打扫得一尘不染，窗明几净，可以看到外面松竹掩映，时有微风入户，门后桌上还燃着一炉檀香，氲氲的香气轻轻横散，使人俗念尽消，心情完全平静下来。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2694
    },
    ['name'] = "书房",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2698,
    ['links'] = {
      ['north'] = 2699,
      ['south'] = 2608
    },
    ['name'] = "安抚府牌楼",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2699,
    ['links'] = {
      ['south'] = 2698
    },
    ['name'] = "安抚使衙门",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2700,
    ['esc'] = 2609,
    ['links'] = {
      ['hit song bing;north'] = 2701,
      ['south'] = 2609
    },
    ['name'] = "将军府大门",
    ['npcs'] = { "宋兵", "songbing" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2701,
    ['desc'] = "这里是将军府的大院，只见大理石铺就的地面一尘不染，两个衣着光鲜的小丫鬟认真的在擦洗两边的栏杆和柱子，不时有值班的卫士走过来。向里望去，可以看到将军府的大堂。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2702,
      ['south'] = 2700
    },
    ['name'] = "将军府大院",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2702,
    ['links'] = {
      ['south'] = 2701
    },
    ['name'] = "将军府大堂",
    ['npcs'] = { "王坚", "wangjian", "佐将", "zuojiang", "偏将", "pianjiang", "裨将", "pijiang", "牙将", "yajiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2703,
    ['desc'] = "药铺不大，却异常的整洁；正面是柜台，柜台后面是个大柜子几百个小抽屉上一一用红纸标着药材的名称；靠近屋顶的墙上悬着一块黑底金字的匾额，写着“妙手回春”。地下几个伙计正在分拣刚刚收购来的草药。东边一张小矮桌儿，上面放着笔墨纸砚，桌后坐着一位老郎中。一股刺鼻药味充满了整个房间。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2609
    },
    ['name'] = "药铺",
    ['npcs'] = { "药铺伙计", "yaopuhuoji" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2704,
    ['desc'] = "这里是襄阳城内有钱人的居住区。街道两旁是一些豪华的住宅，虽然襄阳历经战乱，但还有许多有钱人没搬走，为坚守襄阳城出钱出力。",
    ['exits'] = { { "north", "west", "east" } },
    ['links'] = {
      ['east'] = 2706,
      ['north'] = 2610,
      ['west'] = 2705
    },
    ['name'] = "街道",
    ['npcs'] = { "穷汉", "poorman" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2705,
    ['desc'] = "这是一家比较有钱人的住房，房子主人正在家里忙这忙那，看见你进来，急忙站起身向你打招呼。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2704
    },
    ['name'] = "民居",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2706,
    ['desc'] = "这是一家比较有钱人的住房，房子主人正在家里忙这忙那，看见你进来，急忙站起身向你打招呼。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2704
    },
    ['name'] = "民居",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2707,
    ['links'] = {
      ['north'] = 2611
    },
    ['name'] = "木匠铺",
    ['npcs'] = { "木匠", "mujiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2708,
    ['desc'] = "这里是兵营，密密麻麻到处都是官兵，有的在武将的指挥下列队操练，有的独自在练功，有的坐着、躺着正在休息。南墙下坐着主帅，不动声色地寻视着四周。看到你进来，他们全都向你瞪大眼睛盯着你。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2611
    },
    ['name'] = "兵营",
    ['npcs'] = { "偏将", "pianjiang", "宋兵", "songbing", "佐将", "zuojiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2709,
    ['desc'] = "这是一条宽阔的青石板街道，向南北两头延伸。南边就是朱雀门，北面是中央广场，西面是钱庄，东面是襄阳城内的唯一一家学堂。虽然襄阳战火不断，你仍能听到学堂里传来学生们朗朗地读书声。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2711,
      ['north'] = 2608,
      ['south'] = 2712,
      ['west'] = 2710
    },
    ['name'] = "南大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2710,
    ['desc'] = "这里是襄阳的钱庄，因为这里商业相当发达，各地的商号都和这里有银钱来往。钱庄里有很多人在存取钱，也有人在兑换银两。看着这么多的钱财滚来滚去，真是让人眼馋啊。但眼下大敌当前，全城一致抵御元兵支援大侠郭靖和郭夫人。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2709
    },
    ['name'] = "钱庄",
    ['npcs'] = { "罗老板", "luolaoban" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2711,
    ['desc'] = "这里是襄阳的学堂，窗明几净，一尘不染。一位庄重严肃的老先生坐在太师椅上讲学。在他的两侧坐满了求学的学生。一张古意盎然的书案放在老先生的前面，案上摆着几本翻开了的线装书籍。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2709
    },
    ['name'] = "学堂",
    ['npcs'] = { "老先生", "laoxiansheng" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2712,
    ['desc'] = "这里是襄阳城里的繁华地段，虽然久经战火，但在郭靖等人的保卫下，襄阳的老百姓过着非常安安稳稳的生活。西边是襄阳城内最大的一家赌场。东边是一座两层的楼阁，挂着“酒”的招帘，门额上悬挂一方横匾，上书“觅香楼”三字。一阵阵酒肉香味扑鼻而来。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 2714,
      ['north'] = 2709,
      ['south'] = 2715,
      ['west'] = 2713
    },
    ['name'] = "南大街",
    ['npcs'] = { "流氓", "liumang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2713,
    ['desc'] = "这里本是襄阳最大的赌场。可是大战当前，为免守军军心动摇、军纪败坏，郭大侠早已下令关闭了赌场。门可罗雀的大院，可以想象当时的规模，闲置破败的赌具，也不知道在无声地诉说什么。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2712
    },
    ['name'] = "赌场",
    ['npcs'] = { "万兽山庄探子", "wanshoutanzi" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2714,
    ['links'] = {
      ['west'] = 2712
    },
    ['name'] = "觅香楼",
    ['npcs'] = { "店小二", "xiaoer" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2715,
    ['desc'] = "这里是襄阳城南大街的南头。南面就是朱雀内门，北边非常热闹。东边是为襄阳城守军打制铠甲武器的兵器铺。十余年来，由于蒙古军的侵犯，叮叮当当的打铁声音就一直响个不停。西面是襄阳城的南兵营，隐隐能听见里面传来的兵士们的操练声。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 2717,
      ['north'] = 2712,
      ['south'] = 2622,
      ['west'] = 2716
    },
    ['name'] = "南大街",
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2716,
    ['desc'] = "这里是兵营，密密麻麻到处都是官兵，有的在武将的指挥下列队操练，有的独自在练功，有的坐着、躺着正在休息。南墙下坐着主帅，不动声色地寻视着四周。看到你进来，他们全都向你瞪大眼睛盯着你。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2715
    },
    ['name'] = "兵营",
    ['npcs'] = { "偏将", "pianjiang", "宋兵", "songbing", "佐将", "zuojiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2717,
    ['desc'] = "这里原来是一家极其简陋的铁匠铺。近年来蒙古大军屡次进犯襄阳，这家铁匠铺被官府征用，作为官办作坊。目前规模很大，一般用来为襄阳守军打造铠甲、兵器等，近来因襄阳需筹备守城物资，奉郭夫人之命也生产一些铁钎、铁锤、伐木斧头等。只见几十个铁匠正叮叮当当地忙个不停。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2715
    },
    ['name'] = "铁匠铺",
    ['npcs'] = { "铁匠", "tiejiang" },
    ['zone'] = "湖北襄阳"
  },
{
    ['room_id'] = 2718,
    ['links'] = {
      ['north'] = 2719
    },
    ['name'] = "后山小径",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2719,
    ['links'] = {
      ['northeast'] = 2720,
      ['south'] = 2718
    },
    ['name'] = "桃谷",
    ['npcs'] = { "桃根仙", "taogenxian", "桃干仙", "taoganxian", "桃枝仙", "taozhixian", "桃花仙", "taohuaxian", "桃叶仙", "taoyexian", "桃实仙", "taoshixian" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2720,
    ['links'] = {
      ['enter'] = 2721,
      ['northwest'] = 851,
      ['southwest'] = 2719
    },
    ['name'] = "木屋前的小径",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2721,
    ['desc'] = "一所摆设简单的小木屋。室内有一个香炉，墙上挂着一炳长剑。当中坐着一位老者，穿著虽然朴素，却令人不由得心生敬仰。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 2720
    },
    ['name'] = "小木屋",
    ['npcs'] = { "风清扬", "fengqingyang" },
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2722,
    ['desc'] = "这是华山悬崖下的一片平台。放眼望去，只见白骨充斥、长剑散乱，整个平台一片混乱，令人毛骨耸然、难以立足。仔细一看，石壁和地上等无一处完整，到处都布满了剑痕。平台最里边还可看到一块腐朽不堪的匾额，隐隐约约可见上面写著「剑气冲霄」几个大字。看起来似乎是二十几年前剑宗和气宗相残争掌门之地。",
    ['links'] = {
      ['climb up'] = 889
    },
    ['name'] = "平台",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2723,
    ['desc'] = "这是个阴暗的密室，墙上的油灯发出昏暗的黄光。，隐约发现两边的汉白玉墙壁上刻着一些奇形怪状的符号(fuhao)。",
    ['exits'] = { { "up", "west", "east", "south" } },
    ['links'] = {
      ['east'] = 2204,
      ['south'] = 2205,
      ['up'] = 2167,
      ['west'] = 2203
    },
    ['name'] = "密室",
    ['zone'] = "灵鹫宫"
  },
{
    ['room_id'] = 2724,
    ['desc'] = "这是一品堂的密室，平时只有堂主一个人可以进来。密室不大却陈设豪华，地上铺着猩红的新疆纯羊毛手织地毯，四个角落里点着牛油巨烛，一张宽大的软床放在屋中央，粉色的纱帐罩在床的上方。床边的矮几上摆着的新疆的马奶子葡萄看上去晶莹剔透，靠墙有张大理石制的桌子，一缕甜香从桌上的青铜香炉里飘了过来。",
    ['exits'] = { { "east" }, {} },
    ['links'] = {
      ['open door;east'] = 1977
    },
    ['name'] = "密室",
    ['npcs'] = { "段延庆", "duanyanqing" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 2725,
    ['links'] = {
      ['southdown'] = 2472
    },
    ['name'] = "塔院",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2726,
    ['links'] = {
      ['eastdown'] = 2425,
      ['north'] = 2727
    },
    ['name'] = "青石小径",
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2727,
    ['links'] = {
      ['northup'] = 2728,
      ['south'] = 2726
    },
    ['name'] = "山脚下",
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2728,
    ['desc'] = "这一片树林树木茂密，遮天蔽日，有如树海，无边无际。黑暗中就会有什么鬼魅突如其来，将你攫去似的。你面对着这一片广阔无边、阴沉黑暗的树林不由一阵胆寒，看来还是赶快退出去的好。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 1967,
      ['southdown'] = 2727
    },
    ['name'] = "密林",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2729,
    ['desc'] = "你的眼前突然一亮，原来你已经走出了大森林，踏上一条蜿蜒而上的青石阶。石阶两旁虽然仍郁郁葱葱地布满了树木，但已经不象方才密林中那样阴森恐怖，仰头望去，山顶上白墙绿瓦一座山庄一经清晰可见。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2730,
      ['south'] = 1967
    },
    ['name'] = "石阶",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2730,
    ['links'] = {
      ['north'] = 2731,
      ['south'] = 2729
    },
    ['name'] = "万兽山庄",
    ['npcs'] = { "猛虎", "menghu" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2731,
    ['links'] = {
      ['east'] = 2733,
      ['north'] = 2734,
      ['south'] = 2730,
      ['west'] = 2732
    },
    ['name'] = "山庄前厅",
    ['npcs'] = { "管家", "guanjia", "史孟捷", "shimengjie" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2732,
    ['links'] = {
      ['east'] = 2731
    },
    ['name'] = "膳堂",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2733,
    ['desc'] = "万兽山庄弟子练功之所，房间的一侧放着兵器架(jia)，上面摆着各种兵器。几个弟子正比划着什么，切磋着武艺。在另一侧放着几本书，你可以过去翻看。",
    ['exits'] = { { "west" } },
    ['items'] = { "《钩法要诀》", "goufayaojue", "《棍法要诀》", "gunfayaojue", "《笔法要诀》", "bifayaojue", "《杖法要诀》", "zhangfayaojue" },
    ['links'] = {
      ['west'] = 2731
    },
    ['name'] = "练功房",
    ['npcs'] = { "万兽山庄弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2734,
    ['links'] = {
      ['east'] = 2738,
      ['north'] = 2739,
      ['south'] = 2731,
      ['west'] = 2735
    },
    ['name'] = "山庄正厅",
    ['npcs'] = { "猛虎", "menghu", "史伯威", "shibowei" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2735,
    ['links'] = {
      ['east'] = 2734,
      ['north'] = 2736
    },
    ['name'] = "驯兽场",
    ['npcs'] = { "史季强", "shijiqiang", "万兽山庄弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2736,
    ['desc'] = "这是万兽山庄所驯养的野兽栖息的林子。往南便是山庄驯兽场，北面通向山庄后面的峭壁。",
    ['exits'] = { { "south", "north" } },
    ['links'] = {
      ['north'] = 2737,
      ['south'] = 2735
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2737,
    ['links'] = {
      ['south'] = 2736
    },
    ['name'] = "庄后绝壁",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2738,
    ['desc'] = "这是山庄三庄主金甲狮王史叔刚养伤的地方，屋内布置简单，西侧靠窗的地方放着一张床，是史叔刚调养休息的地方，房间一角有一个药炉，一个小僮守在一旁正在为负伤的三庄主煎药。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2734
    },
    ['name'] = "密室",
    ['npcs'] = { "小僮", "xiaotong", "史叔刚", "shishugang" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2739,
    ['desc'] = "后厅的面积相当大，是二庄主管见子史仲猛授徒之所，后厅四侧的墙壁上绘着虎豹狮象猴五种动物嬉戏搏斗的图形，栩栩如生，几个山庄的弟子正聚精会神地看着图形琢磨着什么。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2740,
      ['south'] = 2734
    },
    ['name'] = "后厅",
    ['npcs'] = { "史仲猛", "shizhongmeng" },
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2740,
    ['desc'] = "这是万兽山庄弟子休息的地方，窗上挂着厚重的窗帘，屋内的光线昏暗，屋内依次摆着若干卧榻，几个同门正在榻上休息。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2739
    },
    ['name'] = "卧室",
    ['tags'] = { "nojob" },
    ['zone'] = "万兽山庄"
  },
{
    ['room_id'] = 2741,
    ['desc'] = "这是平定州郊外的树林，树林里时常有很多野兽出没。林边有两三个猎人正骑着马，背负长弓，泼刺刺的纵马疾驰，追赶着野兔。一些日月神教的弟子正在那里喊着号子伐木。",
    ['exits'] = { { "south", "east" } },
    ['links'] = {
      ['east'] = 2742,
      ['south'] = 2398
    },
    ['name'] = "树林",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2742,
    ['links'] = {
      ['northeast'] = 2743,
      ['west'] = 2741
    },
    ['name'] = "黑木林边",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2743,
    ['desc'] = "这是条石路，路边左首的山石殷红如血，右边是一片长滩，水流湍急，那便是有名的猩猩滩。往南边去是一片黑压压的树林。",
    ['exits'] = { { "east", "northwest", "south" } },
    ['links'] = {
      ['east'] = 2744,
      ['northwest'] = 2745,
      ['south'] = 2742
    },
    ['name'] = "石路",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2744,
    ['links'] = {
      ['west'] = 2743
    },
    ['name'] = "天香堂",
    ['npcs'] = { "桑三娘", "sangsanniang", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2745,
    ['desc'] = "这是条石路，路边左首的山石殷红如血，右边是一片长滩，水流湍急，那便是有名的猩猩滩。前面远处似乎有一条狭小的石道。",
    ['exits'] = { { "southeast", "northwest" } },
    ['links'] = {
      ['northwest'] = 2746,
      ['southeast'] = 2743
    },
    ['name'] = "石路",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2746,
    ['desc'] = "这是条狭窄弯曲的石道，道路两边石壁如墙，中间仅有一道宽约五尺的石道。",
    ['exits'] = { { "east", "north", "southeast" } },
    ['links'] = {
      ['east'] = 2747,
      ['north'] = 2748,
      ['southeast'] = 2745
    },
    ['name'] = "石道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2747,
    ['links'] = {
      ['west'] = 2746
    },
    ['name'] = "玄武堂",
    ['npcs'] = { "秦伟邦", "qinweibang", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2748,
    ['desc'] = "这是条狭窄弯曲的石道，道路两边石壁如墙，中间仅有一道宽约五尺的石道。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 2750,
      ['south'] = 2746,
      ['west'] = 2749
    },
    ['name'] = "石道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2749,
    ['links'] = {
      ['east'] = 2748
    },
    ['name'] = "朱雀堂",
    ['npcs'] = { "鲍大楚", "baodachu", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2750,
    ['links'] = {
      ['south'] = 2748,
      ['yell boat;enter'] = 3101
    },
    ['name'] = "水滩南岸",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2751,
    ['links'] = {
      ['eastup'] = 2752,
      ['yell boat;enter'] = 3101
    },
    ['name'] = "水滩北岸",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2752,
    ['desc'] = "这是条阴暗的山道，旁边树木高大，道路极是陡峭。",
    ['exits'] = { { "northup", "westdown" } },
    ['links'] = {
      ['northup'] = 2753,
      ['westdown'] = 2751
    },
    ['name'] = "山道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2753,
    ['desc'] = "这是条阴暗的山道，旁边树木高大，道路极是陡峭。",
    ['exits'] = { { "eastup", "southdown", "west" } },
    ['links'] = {
      ['eastup'] = 2760,
      ['southdown'] = 2752,
      ['west'] = 2754
    },
    ['name'] = "山道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2754,
    ['desc'] = "这里是一处山谷，上面种植着草坪。南面是『日月神教』的青龙堂。向西有一条上山的石道。",
    ['exits'] = { { "east", "southup" } },
    ['links'] = {
      ['east'] = 2753,
      ['southup'] = 2755
    },
    ['name'] = "山谷",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2755,
    ['links'] = {
      ['northdown'] = 2754,
      ['south'] = 2756
    },
    ['name'] = "青龙堂厅",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2756,
    ['desc'] = "这里是非常气派的长廊。两边站着数十个刀斧手，警卫森严，透着腾腾杀气。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2755,
      ['south'] = 2757
    },
    ['name'] = "长廊",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2757,
    ['desc'] = "这里是非常气派的长廊。但是却没什么人在这里，南边是青龙堂的大厅。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2756,
      ['south'] = 2758
    },
    ['name'] = "长廊",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2758,
    ['links'] = {
      ['east'] = 2759,
      ['north'] = 2757
    },
    ['name'] = "青龙堂大厅",
    ['npcs'] = { "贾布", "jiabu", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2759,
    ['desc'] = "窗明几净，摆设简单。靠墙设有几张木床，近门处放着一张桌子。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2758
    },
    ['name'] = "休息室",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2760,
    ['desc'] = "这条山道转折弯曲而上，地势极险，道旁便是万丈深谷。",
    ['exits'] = { { "northup", "south", "westdown" } },
    ['links'] = {
      ['northup'] = 2767,
      ['south'] = 2761,
      ['westdown'] = 2753
    },
    ['name'] = "山道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2761,
    ['links'] = {
      ['north'] = 2760,
      ['west'] = 2762
    },
    ['name'] = "白虎堂厅",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2762,
    ['desc'] = "这里是白虎堂的长廊。两边一片狼藉，看样子刚被洗劫一场，遍地横尸，惨不忍睹。",
    ['exits'] = { { "east", "south" } },
    ['links'] = {
      ['east'] = 2761,
      ['south'] = 2763
    },
    ['name'] = "长廊",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2763,
    ['desc'] = "这里是白虎堂的长廊。两边一片狼藉，看样子刚被洗劫一场，遍地横尸，惨不忍赌。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2762,
      ['south'] = 2764
    },
    ['name'] = "长廊",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2764,
    ['links'] = {
      ['north'] = 2763,
      ['south'] = 2765
    },
    ['name'] = "白虎堂",
    ['npcs'] = { "上官云", "shangguanyun", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2765,
    ['links'] = {
      ['east'] = 2766,
      ['north'] = 2764
    },
    ['name'] = "池塘",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2766,
    ['desc'] = "这是圣姑堂的厨房，一位美丽侍女满脸堆笑。整个房间菜香胭脂香迷漫。墙上贴着一张醒目的启事(note)。",
    ['exits'] = { { "west" } },
    ['items'] = { "蛇肉", "sherou", "香茶", "tea" },
    ['links'] = {
      ['west'] = 2765
    },
    ['name'] = "厨房",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2767,
    ['desc'] = "这条山道转折弯曲而上，地势极险，道旁便是万丈深谷。",
    ['exits'] = { { "north", "southdown" } },
    ['links'] = {
      ['north'] = 2768,
      ['southdown'] = 2760
    },
    ['name'] = "山道",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2768,
    ['links'] = {
      ['north'] = 2776,
      ['northeast'] = 2778,
      ['northwest'] = 2769,
      ['south'] = 2767
    },
    ['name'] = "日月神教总坛",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2769,
    ['links'] = {
      ['south'] = 2770,
      ['southeast'] = 2768
    },
    ['name'] = "风雷堂厅",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2770,
    ['desc'] = "你走在一片草地。草地西边似乎香气四逸，往东边望，那里好象是一个小花园。",
    ['exits'] = { { "north", "east", "west", "south" } },
    ['links'] = {
      ['east'] = 2771,
      ['north'] = 2769,
      ['south'] = 2773,
      ['west'] = 2772
    },
    ['name'] = "草地",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2771,
    ['desc'] = "这是一个极精致的小花园。园中，红梅绿竹，青松翠柏，布置得颇具匠心，往西去是一片青草地。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2770
    },
    ['name'] = "花园",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2772,
    ['desc'] = "你走在一条阴暗的林间小道上，两旁是阴森森的树林。一阵这是风雷堂的厨房，一位美丽侍女满脸堆笑。整个房间菜香胭脂香迷漫。墙上贴着一张醒目的启事(note)。",
    ['exits'] = { { "east" } },
    ['items'] = { "香茶", "tea", "蛇肉", "sherou" },
    ['links'] = {
      ['east'] = 2770
    },
    ['name'] = "厨房",
    ['npcs'] = { "侍女", "shinv" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2773,
    ['desc'] = "你走在一片草地。草地东边有一片墓地。",
    ['exits'] = { { "north", "east", "south" } },
    ['links'] = {
      ['east'] = 2774,
      ['north'] = 2770,
      ['south'] = 2775
    },
    ['name'] = "草地",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2774,
    ['links'] = {
      ['west'] = 2773
    },
    ['name'] = "墓地",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2775,
    ['links'] = {
      ['north'] = 2773
    },
    ['name'] = "风雷堂",
    ['npcs'] = { "童百熊", "tongbaixiong", "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2776,
    ['links'] = {
      ['north'] = 2777,
      ['south'] = 2768
    },
    ['name'] = "後厅",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2777,
    ['links'] = {
      ['south'] = 2776
    },
    ['name'] = "刑堂",
    ['npcs'] = { "日月神教卫士", "rysjweishi" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2778,
    ['desc'] = "这是上崖的石级，上面有一道铁门。铁闸之前，有日月教教众把守，检查腰牌。",
    ['exits'] = { { "northup", "southwest" } },
    ['links'] = {
      ['northup'] = 2779,
      ['southwest'] = 2768
    },
    ['name'] = "石级",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2779,
    ['desc'] = "这是上崖的石级，上面有一道铁门。铁闸之前，有日月教教众把守，检查腰牌。",
    ['exits'] = { { "eastup", "southdown" } },
    ['links'] = {
      ['eastup'] = 2780,
      ['southdown'] = 2778
    },
    ['name'] = "石级",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2780,
    ['desc'] = "这是上崖的石级，上面有一道铁门。铁闸之前，有日月教教众把守，检查腰牌。",
    ['exits'] = { { "eastup", "westdown" } },
    ['links'] = {
      ['eastup'] = 2781,
      ['westdown'] = 2779
    },
    ['name'] = "石级",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2781,
    ['desc'] = "这里是一道大石门，只见两旁刻着两行大字，右首是“文成武得”，左首是“仁义英明”，横额上刻着“日月光明”四个大红字。",
    ['exits'] = { { "westdown", "north" } },
    ['links'] = {
      ['north'] = 2782,
      ['westdown'] = 2780
    },
    ['name'] = "石门",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2782,
    ['links'] = {
      ['knock lou;enter'] = 3103,
      ['south'] = 2781
    },
    ['name'] = "断崖",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2783,
    ['desc'] = "这里便是黑木崖顶了，悬崖下的万仞深谷被云烟缭绕，看不清尽头。崖顶地上放着一只大竹篓，悬崖下端有绞索绞盘，可以将竹篓绞下去。",
    ['exits'] = { { "north" }, { "north", "enter" } },
    ['links'] = {
      ['knock lou;enter'] = 3103,
      ['north'] = 2784
    },
    ['name'] = "崖顶",
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2784,
    ['links'] = {
      ['north'] = 2785,
      ['south'] = 2783
    },
    ['name'] = "成德殿",
    ['npcs'] = { "杨莲亭", "yanglianting", "紫衫侍者", "zishanshizhe" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2785,
    ['links'] = {
      ['south'] = 2784
    },
    ['name'] = "成德殿后厅",
    ['npcs'] = { "紫衫侍者", "zishanshizhe" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 2786,
    ['links'] = {
      ['east'] = 2787,
      ['west'] = 1179
    },
    ['name'] = "长堤",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2787,
    ['links'] = {
      ['open door;north'] = 2788,
      ['west'] = 2786
    },
    ['name'] = "梅庄大门",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2788,
    ['links'] = {
      ['east'] = 2790,
      ['north'] = 2791,
      ['open door;south'] = 2787,
      ['west'] = 2789
    },
    ['name'] = "梅庄前厅",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2789,
    ['links'] = {
      ['east'] = 2788
    },
    ['name'] = "酒室",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2790,
    ['desc'] = "只见好大一间房中，除了一张石几、两只软椅之外，空荡荡地一无所有。床脚摆着一张床(bed)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2788
    },
    ['name'] = "棋室",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2791,
    ['desc'] = "回廊西面一个月洞门(door)，门额上写着「琴心」两字，以蓝色琉璃砌成，笔致苍劲，门下一条清幽的花径，花径鹅卵石上生满青苔。屋前屋後七八株苍松夭矫高挺，遮得四下里阴沉沉的。",
    ['exits'] = { { "south", "east" }, { "south", "east", "west" } },
    ['links'] = {
      ['east'] = 2792,
      ['open door;west'] = 2793,
      ['south'] = 2788
    },
    ['name'] = "回廊",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2792,
    ['links'] = {
      ['west'] = 2791
    },
    ['name'] = "书室",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2793,
    ['links'] = {
      ['open door;east'] = 2791
    },
    ['name'] = "琴室",
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 2794,
    ['links'] = {
      ['northeast'] = 2795,
      ['tui boat;jump boat'] = 3094
    },
    ['name'] = "独峰岭",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2795,
    ['links'] = {
      ['east'] = 2796,
      ['northup'] = 2797,
      ['southwest'] = 2794
    },
    ['name'] = "观澜亭",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2796,
    ['links'] = {
      ['west'] = 2795
    },
    ['name'] = "梅雨瀑",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2797,
    ['links'] = {
      ['southdown'] = 2795,
      ['westdown'] = 2798
    },
    ['name'] = "响琴榭",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2798,
    ['links'] = {
      ['eastup'] = 2797,
      ['west'] = 2799
    },
    ['name'] = "飞云岩",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2799,
    ['links'] = {
      ['east'] = 2798,
      ['northup'] = 2826
    },
    ['name'] = "山径",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2800,
    ['links'] = {
      ['eastup'] = 2206,
      ['westdown'] = 2801
    },
    ['name'] = "浯溪",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2801,
    ['links'] = {
      ['eastup'] = 2800,
      ['northup'] = 2802,
      ['south'] = 2807,
      ['westup'] = 2808
    },
    ['name'] = "松堂",
    ['npcs'] = { "绿衣僮儿", "luyitonger" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2802,
    ['desc'] = "着是一条陡峭的山路，向后山蜿蜒而去。",
    ['exits'] = { { "northup", "southdown" } },
    ['links'] = {
      ['northup'] = 2803,
      ['southdown'] = 2801
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2803,
    ['desc'] = "着是一条陡峭的山路，向后山蜿蜒而去。",
    ['exits'] = { { "northup", "southdown", "westup" } },
    ['links'] = {
      ['northup'] = 2804,
      ['southdown'] = 2802,
      ['westup'] = 2805
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2804,
    ['links'] = {
      ['southdown'] = 2803
    },
    ['name'] = "厉鬼峰",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2805,
    ['desc'] = "着是一条陡峭的山路，向后山蜿蜒而去。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 2803,
      ['northup'] = 2806
    },
    ['name'] = "山路",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2806,
    ['links'] = {
      ['look 崖;jump qiaobi'] = 606,
      ['southdown'] = 2805
    },
    ['name'] = "断肠崖",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2807,
    ['links'] = {
      ['north'] = 2801
    },
    ['name'] = "青芝院",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2808,
    ['desc'] = "对于走惯了泥土路的人来说，眼前这条青石板倒是很有意思，又湿又滑。在每块石板的间隙之中，长满了绿色的青苔。一只白鹤施施然地独足立于青石板上，不时地用嘴梳理着自己的毛羽，神情煞是可爱。北面隐约看出是一座大石屋。",
    ['exits'] = { { "eastdown", "north " } },
    ['links'] = {
      ['eastdown'] = 2801,
      ['north'] = 2809
    },
    ['name'] = "青石板路",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2809,
    ['links'] = {
      ['kill fan yiweng;north'] = 2810,
      ['south'] = 2808
    },
    ['name'] = "大石屋",
    ['npcs'] = { "樊一翁", "fanyiweng", "绿衣僮儿", "luyitonger" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2810,
    ['links'] = {
      ['kill gongsun zhi;north'] = 2811,
      ['south'] = 2809
    },
    ['name'] = "三清轩",
    ['npcs'] = { "公孙止", "gongsunzhi", "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2811,
    ['desc'] = "这是后堂，借客人在这里歇息，南方一排屏风遮住了视线，绕过屏风就是一条密道直通大厅了。北面是一条长廊，直通往后花园。",
    ['exits'] = { { "south", "north " } },
    ['links'] = {
      ['north'] = 2812,
      ['south'] = 2810
    },
    ['name'] = "后堂",
    ['npcs'] = { "绿衣小僮", "luyixiaotong" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2812,
    ['desc'] = "这是条幽静的长廊，两边均设着红色雕花扶栏，再配以白色的粉墙，显得十分素雅。尤其是挂在长廊檐下的水晶风玲，在微风的轻抚之下，洒出一阵阵细碎悦耳的玲声，令人遐思纷飞。此廊北通向花园，南通向后堂。",
    ['exits'] = { { "south", "north", "east", "west " } },
    ['links'] = {
      ['east'] = 2814,
      ['north'] = 2813,
      ['south'] = 2811,
      ['west'] = 2820
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2813,
    ['desc'] = "这里是花园，种满了情花树(flower)，西北方是一个小池塘，眼下正值六月，池塘内荷花都绽开了花朵，几只青蛙趴在荷叶上“呱呱”地叫个不停。西南方一座假山（hill），南面是一条长廊。",
    ['exits'] = { { "south " } },
    ['links'] = {
      ['south'] = 2812
    },
    ['name'] = "花园",
    ['npcs'] = { "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2814,
    ['desc'] = "步入东厢长廊，扑面而来的就是一股药草的气味，原来是从北面的丹房散发出来的，那是主人最喜爱的地方，平时很少有人敢擅入。南面传来阵阵的吆喝声，这便是绝情谷弟子练功房了。",
    ['exits'] = { { "west", "north", "south", "east " } },
    ['links'] = {
      ['east'] = 2817,
      ['north'] = 2815,
      ['south'] = 2816,
      ['west'] = 2812
    },
    ['name'] = "东厢长廊",
    ['npcs'] = { "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2815,
    ['links'] = {
      ['south'] = 2814
    },
    ['name'] = "丹房",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2816,
    ['desc'] = "这里是练功房，地上放着几张蒲团，几名绝情谷弟子在这里吐纳练功，练功房的四个角上各放着一只香炉，房内弥漫着一股淡淡的香气。",
    ['exits'] = { { "north " } },
    ['links'] = {
      ['north'] = 2814
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2817,
    ['desc'] = "这是东厢走廊尽头，东面通向书房，一般外派弟子到这里就止步，没有公孙谷主的命令，外派弟子不能进书房。",
    ['exits'] = { { "west", "north", "east " } },
    ['links'] = {
      ['east'] = 2819,
      ['north'] = 2818,
      ['west'] = 2814
    },
    ['name'] = "东厢长廊",
    ['npcs'] = { "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2818,
    ['links'] = {
      ['south'] = 2817
    },
    ['name'] = "囚室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2819,
    ['desc'] = "房内整齐地排着几排书架，这里是公孙止的书房，左边的书架上排列着一些基本武功的书籍。右边的书架上排列着一些诗词。东首放着一张桌子，走近一看，桌上放着一些公孙谷主写的诗词。书房出去是东厢长廊。",
    ['exits'] = { { "west " } },
    ['links'] = {
      ['west'] = 2817
    },
    ['name'] = "书房",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2820,
    ['desc'] = "西厢长廊短而精致，其右是景色秀丽的花圃，所种植的奇花异草更是惹人喜爱，引得蜂蜂蝶蝶都围着花儿忙个不停。其左是供休息的小巧座椅，配有精致的雕花扶手，整条廊子充满了勃勃生机。它的南北二侧是休息室。",
    ['exits'] = { { "east", "south", "north", "west " } },
    ['links'] = {
      ['east'] = 2812,
      ['north'] = 2822,
      ['south'] = 2821,
      ['west'] = 2823
    },
    ['name'] = "西厢长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2821,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。这是女弟子休息室，房里别无他物，只有中间放着几张收拾得舒舒服服的大床，床上还有一些棉被，看着就让人想睡觉。",
    ['exits'] = { { "north " } },
    ['links'] = {
      ['north'] = 2820
    },
    ['name'] = "休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2822,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。这是男弟子休息室，房里别无他物，只有中间放着几张收拾得舒舒服服的大床，床上还有一些棉被，看着就让人想睡觉。",
    ['exits'] = { { "south " } },
    ['links'] = {
      ['south'] = 2820
    },
    ['name'] = "休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2823,
    ['desc'] = "转过几个弯后，已到西厢长廊的尽头。相对廊子的细窄而言，尽头的大水池令人顿觉豁然开朗，池子极大，周围圈以古色古香的砖瓦，再配以飘逸的柳条，有种仙境的意味。池中豢养的鱼儿浑身金灿灿的，活跃非常。池子的北面是剑室，南面是芝房，散发出一股泥土的清香。",
    ['exits'] = { { "east", "north", "south " } },
    ['links'] = {
      ['east'] = 2820,
      ['north'] = 2824,
      ['south'] = 2825
    },
    ['name'] = "西厢长廊",
    ['npcs'] = { "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2824,
    ['links'] = {
      ['south'] = 2823
    },
    ['name'] = "剑室",
    ['npcs'] = { "绿衣弟子", "lvyidizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2825,
    ['links'] = {
      ['north'] = 2823
    },
    ['name'] = "芝房",
    ['npcs'] = { "公孙绿萼", "gongsunlve" },
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2826,
    ['links'] = {
      ['northdown'] = 2206,
      ['southdown'] = 2799
    },
    ['name'] = "山顶平地",
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2827,
    ['desc'] = "你走进王家大院，院里栽着几丛老梅，枝干甚是虬劲。院角门内小庭院内，少不了身在洛阳的标志：几盆挺名贵的牡丹。院子中停了不少车马，每一匹牲口都是鞍辔鲜明。“金刀王家”在洛阳的声势果是不凡。",
    ['exits'] = { { "west", "north", "out" } },
    ['links'] = {
      ['north'] = 2829,
      ['out'] = 2496,
      ['west'] = 2828
    },
    ['name'] = "大院",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2828,
    ['links'] = {
      ['east'] = 2827
    },
    ['name'] = "小庭院",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2829,
    ['desc'] = "一进大堂门，只见梁上悬着一块黑漆大匾，写着“见义勇为”四个金字，下面落款是河南省的巡抚某人。看来王家的势力非只武功上的名声而来的。这里也是王家迎宾欢宴的地方，檐下栏边，均装饰的十分华贵。",
    ['exits'] = { { "south", "west", "north" } },
    ['links'] = {
      ['north'] = 2831,
      ['south'] = 2827,
      ['west'] = 2830
    },
    ['name'] = "大堂",
    ['npcs'] = { "王元霸", "wangyuanba" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2830,
    ['links'] = {
      ['east'] = 2829,
      ['north'] = 2832
    },
    ['name'] = "帐房",
    ['npcs'] = { "钢刀", "blade", "易师爷", "yishiye" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2831,
    ['desc'] = "你走进王家花厅，才领会到在洛阳，怎样才叫姹紫嫣红，什么样才叫春色无边。花厅中，小小花径纵横蜿蜒，草色连壁。花厅中央是个石亭，那里就是王家闲来讲经论武之所。",
    ['exits'] = { { "south", "west", "north" } },
    ['links'] = {
      ['north'] = 2833,
      ['south'] = 2829,
      ['west'] = 2832
    },
    ['name'] = "花厅",
    ['npcs'] = { "王仲强", "wangzhongqiang" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2832,
    ['desc'] = "这里是王家的厢房。进门处是一扇雕花门，门扇上镂空雕着三国故事：一边是千里走单骑，正合王家绝技。一边是定军山老黄忠，也是个刀显威风的场面。房内一张大床，堆着枕席，甚是精洁。房角小几上摆着茶具，壁上挂着一口单刀。",
    ['exits'] = { { "south", "east" } },
    ['links'] = {
      ['east'] = 2831,
      ['south'] = 2830
    },
    ['name'] = "厢房",
    ['npcs'] = { "王家俊", "wangjiajun" },
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2833,
    ['links'] = {
      ['south'] = 2831
    },
    ['name'] = "练武厅",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2834,
    ['desc'] = "大路往北方延伸。两旁并没有什么特别的景致可以吸引你驻足。南面隐隐约约的可以看到马鬃山。北面通往一座山庄。",
    ['exits'] = { { "north", "southup" } },
    ['links'] = {
      ['north'] = 2835,
      ['southup'] = 1358
    },
    ['name'] = "大路",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2835,
    ['links'] = {
      ['north'] = 2836,
      ['south'] = 2834
    },
    ['name'] = "绿柳山庄",
    ['npcs'] = { "王八衰", "wangbashuai", "郑七灭", "zhengqimie" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2836,
    ['links'] = {
      ['east'] = 2837,
      ['south'] = 2835
    },
    ['name'] = "庭院",
    ['npcs'] = { "钱二败", "qianerbai", "赵一伤", "zhaoyishang" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2837,
    ['desc'] = "园中山石古拙，溪池清澈，花卉不多，却甚是雅致。料想这花园的主人实非庸夫俗流，胸中大有丘壑。",
    ['exits'] = { { "west", "east" } },
    ['links'] = {
      ['east'] = 2838,
      ['west'] = 2836
    },
    ['name'] = "花园",
    ['npcs'] = { "李四摧", "lisicui", "孙三毁", "sunsanhui" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2838,
    ['links'] = {
      ['west'] = 2837
    },
    ['name'] = "水阁",
    ['npcs'] = { "吴六破", "wuliupo", "周五输", "zhouwushu" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2839,
    ['links'] = {
      ['east'] = 2580,
      ['up'] = 2840
    },
    ['name'] = "高塔",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2840,
    ['desc'] = "为四神坐像，各有表情，衣褶隆起，筋节毕现，肌肉暴起，极富立体感。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 2839,
      ['up'] = 2841
    },
    ['name'] = "第二层",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2841,
    ['desc'] = "雕绕绫坐像四座，坐像间之四面各雕佛及菩萨一组。识者谓北面多臂观音，南面为地藏菩萨。合神佛面目和蔼，雕刻精细，造形优美。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 2840,
      ['up'] = 2842
    },
    ['name'] = "第三层",
    ['npcs'] = { "鹿杖客", "luzhangke" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2842,
    ['desc'] = "雕有八坐佛，四隅略大，其中东、南两佛面目驳落，容不可辨。坐佛莲花座皆有梵文佛经。经文尾处刻有“慈济和尚--大理人”字样。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 2841,
      ['up'] = 2843
    },
    ['name'] = "第四层",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2843,
    ['desc'] = "球状，无人像，四角挂有黄铜铸灵鹫。四只灵鹫，口角噙有一枚两头有孔的铜管，管内有金属簧片，鹫口、鹫颈、鹫腹皆是空心。每当劲风吹来，经鹫嘴内铜管，在鹫腹内空气回旋荡扬，便发出悦耳的鸣叫。不但平增灵鹫的神密气氛，亦可想见能工巧匠们的精湛技艺。",
    ['exits'] = { { "down", "up" } },
    ['links'] = {
      ['down'] = 2842,
      ['up'] = 2844
    },
    ['name'] = "第五层",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2844,
    ['desc'] = "这里是经幢的顶部，圆弧形顶篷，向徵天穹。上面刻有诸天神佛，飞天力士等。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 2843
    },
    ['name'] = "第六层",
    ['npcs'] = { "乌旺阿普", "wuwangapu" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2845,
    ['links'] = {
      ['north'] = 3063
    },
    ['name'] = "娘缳玉洞",
    ['npcs'] = { "王语嫣", "wangyuyan" },
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2846,
    ['links'] = {
      ['east'] = 2532
    },
    ['name'] = "内进",
    ['zone'] = "河南洛阳"
  },
{
    ['room_id'] = 2847,
    ['links'] = {
      ['down'] = 2586,
      ['east'] = 2849,
      ['north'] = 2851,
      ['south'] = 2850,
      ['up'] = 2852,
      ['west'] = 2848
    },
    ['name'] = "长安二楼",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2848,
    ['links'] = {
      ['east'] = 2847
    },
    ['name'] = "押签房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2849,
    ['links'] = {
      ['west'] = 2847
    },
    ['name'] = "骨骰房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2850,
    ['links'] = {
      ['north'] = 2847
    },
    ['name'] = "赛龟房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2851,
    ['links'] = {
      ['south'] = 2847
    },
    ['name'] = "斗鸡房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2852,
    ['links'] = {
      ['down'] = 2847,
      ['east'] = 2854,
      ['south'] = 2855,
      ['up'] = 2856,
      ['west'] = 2853
    },
    ['name'] = "乐府诗社",
    ['npcs'] = { "茶博士", "chaboshi" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2853,
    ['links'] = {
      ['east'] = 2852
    },
    ['name'] = "骰子房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2854,
    ['desc'] = "屋中间摆着一张看起来相当结实的大方桌 (table)，桌边围着四把靠背木椅。东面墙上有一块大牌子 (paizi)，西面墙上有一块小牌子(score)。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2852
    },
    ['name'] = "拱猪房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2855,
    ['links'] = {
      ['north'] = 2852
    },
    ['name'] = "押牌房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2856,
    ['links'] = {
      ['down'] = 2852,
      ['east'] = 2858,
      ['north'] = 2860,
      ['south'] = 2859,
      ['west'] = 2857
    },
    ['name'] = "聚义厅",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2857,
    ['links'] = {
      ['east'] = 2856
    },
    ['name'] = "方城沙场",
    ['npcs'] = { "麻童", "matong" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2858,
    ['links'] = {
      ['west'] = 2856
    },
    ['name'] = "适情雅趣屋",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2859,
    ['links'] = {
      ['north'] = 2856
    },
    ['name'] = "入神坐照室",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2860,
    ['desc'] = "这间房子是专门为了拱猪用而设的，整间屋子都是用不去皮的松树搭成。一张石桌 (table)周围摆着四个石礅，桌面镶了一块大理石，摸上去极为光滑。四壁挂着长明灯，把屋子照得有如白昼。墙角里烧了一炉不知名的香，似乎颇有提神之效。香炉旁边挂着张告示(gaoshi)，上面写着这里的规矩；桌上有张小纸条(note)，上面草草的记着拱猪成绩。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2856
    },
    ['name'] = "拱猪房",
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2861,
    ['items'] = { "硝磺石", "xiaohuangshi" },
    ['links'] = {
      ['eastup'] = 490,
      ['southup'] = 601,
      ['westup'] = 2862
    },
    ['name'] = "雅南山",
    ['npcs'] = { "秃鹰", "eagle", "老虎", "laohu" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2862,
    ['desc'] = "渐行渐西，天气一天冷似一天，西域昆仑派势力雄强，沿途倒并无什么强盗，只是黄沙扑面，寒风透骨，却也着实难熬。",
    ['exits'] = { { "eastdown", "west" } },
    ['links'] = {
      ['eastdown'] = 2861,
      ['west'] = 2863
    },
    ['name'] = "西域山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2863,
    ['desc'] = "渐行渐西，天气一天冷似一天，西域昆仑派势力雄强，沿途倒并无什么强盗，只是黄沙扑面，寒风透骨，却也着实难熬。",
    ['exits'] = { { "east", "westup" } },
    ['links'] = {
      ['east'] = 2862,
      ['westup'] = 2864
    },
    ['name'] = "西域山路",
    ['npcs'] = { "狼", "lang", "小贩", "xiaofan" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2864,
    ['desc'] = "渐行渐西，天气一天冷似一天，西域昆仑派势力雄强，沿途倒并无什么强盗，只是黄沙扑面，寒风透骨，却也着实难熬。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 2863,
      ['southup'] = 2865
    },
    ['name'] = "西域山路",
    ['npcs'] = { "秃鹰", "eagle" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2865,
    ['links'] = {
      ['northdown'] = 2864,
      ['west'] = 2866
    },
    ['name'] = "巴颜喀拉山",
    ['npcs'] = { "大石头", "dashitou" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2866,
    ['links'] = {
      ['east'] = 2865,
      ['northwest'] = 2867
    },
    ['name'] = "可可西里山",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2867,
    ['links'] = {
      ['southeast'] = 2866,
      ['west'] = 2868
    },
    ['name'] = "昆仑山垭口",
    ['npcs'] = { "秃鹰", "eagle", "黑熊", "heixiong" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2868,
    ['links'] = {
      ['east'] = 2867,
      ['northup'] = 2869
    },
    ['name'] = "昆仑山麓",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2869,
    ['links'] = {
      ['eastup'] = 2870,
      ['southdown'] = 2868
    },
    ['name'] = "昆仑派山门",
    ['npcs'] = { "蒋涛", "jiangtao", "昆仑派第十六代弟子", "昆仑派弟子", "昆仑派女弟子", "dizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2870,
    ['desc'] = "这里已经是昆仑派的地方了，路边花草满地，就算是寒冬季节，这里却仍然生机勃勃，到处传来鸟兽的叫声，前面山上就是昆仑派的居所了，北面是来的时候的山门。",
    ['exits'] = { { "southup", "westdown" } },
    ['links'] = {
      ['southup'] = 2871,
      ['westdown'] = 2869
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2871,
    ['desc'] = "这是一条盘山的路，路边花草满地，路面似乎很久没有修整了，显得有些破旧，但是从遗留的痕迹依稀可以看出当年的辉煌。北面是山下，南面山上是昆仑派的所在。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2870,
      ['southup'] = 2872
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2872,
    ['desc'] = "这是一条盘山的路，山间穿来鸟鸣兽叫，路面似乎很久没有修整了，显得有些破旧，但是从遗留的痕迹依稀可以看出当年的辉煌。北面是山下，南面山上是昆仑派的所在。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 2871,
      ['southup'] = 2873
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2873,
    ['desc'] = "前面传来刀剑相碰的声音，快到了，你不由得加快了脚步，远远望去，似乎是个大广场，围着不少人在练武。",
    ['exits'] = { { "northdown", "south", "southeast", "southwest" } },
    ['links'] = {
      ['northdown'] = 2872,
      ['south'] = 2876,
      ['southeast'] = 2875,
      ['southwest'] = 2874
    },
    ['name'] = "山路",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2874,
    ['links'] = {
      ['east'] = 2876,
      ['northeast'] = 2873
    },
    ['name'] = "广场西",
    ['npcs'] = { "詹春", "zhanchun", "昆仑派第十六代弟子", "昆仑派女弟子", "dizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2875,
    ['links'] = {
      ['northwest'] = 2873,
      ['west'] = 2876
    },
    ['name'] = "广场东",
    ['npcs'] = { "卫四娘", "weisiniang", "昆仑派第十六代弟子", "昆仑派女弟子", "dizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2876,
    ['desc'] = "这里是一个平平开阔的大广场，广场上有昆仑派的弟子在习武，前面不远处是一个巨大的石屏风，后面就是昆仑派的前厅了，西面和东面仍然是广场。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2875,
      ['north'] = 2873,
      ['south'] = 2877,
      ['west'] = 2874
    },
    ['name'] = "广场",
    ['npcs'] = { "高则成", "gaozecheng", "昆仑派第十六代弟子", "昆仑派弟子", "dizi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2877,
    ['links'] = {
      ['north'] = 2876,
      ['south'] = 2878
    },
    ['name'] = "石屏风",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2878,
    ['desc'] = "这里是座大厅，高檐大瓦，十分的简朴壮阔，厅内摆几张高背方椅，一张八仙桌，看来是接待客人的地方，西面和东面也是客厅，供客人歇息，南面一条长廊通向后面。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2881,
      ['kill xihua zi;south'] = 2883,
      ['north'] = 2877,
      ['west'] = 2879
    },
    ['name'] = "前厅",
    ['npcs'] = { "西华子", "xihuazi" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2879,
    ['desc'] = "这是一条长廊，连接前厅和客房，不断看见各种打扮的江湖人士走过，看过廊外，是一片青色的树林，幽静雅致，只听见不断传来的鸟鸣声。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2878,
      ['west'] = 2880
    },
    ['name'] = "长廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2880,
    ['desc'] = "这里是客厅，里面简单，只有几张床，供疲惫的客人们歇息，屋子里烤着火，暖烘烘的。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2879
    },
    ['name'] = "客厅",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2881,
    ['desc'] = "这是一条长廊，连接前厅和客房，不断看见各种打扮的江湖人士走过，看过廊外，是一片青色的树林，幽静雅致，只听见不断传来的鸟鸣声。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 2882,
      ['west'] = 2878
    },
    ['name'] = "长廊",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2882,
    ['desc'] = "这里是客厅，里面简单，只有一些椅子和桌子，桌子上摆着写茶和点心供客人食用。不少的江湖人士不远千里来到这里往往先到这里歇息片刻，恢复一下。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2881
    },
    ['name'] = "客厅",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2883,
    ['desc'] = "这是一条铺的十分平整的石板路，路面被打扫得干干净净，南面过去是个花圆，传来阵阵花香，西面是静修室，东面传来些读书声，想必那里是书房了。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2885,
      ['north'] = 2878,
      ['south'] = 2886,
      ['west'] = 2884
    },
    ['name'] = "石路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2884,
    ['desc'] = "这里是静修室，地下顺序地放着几个蒲团，正中烧着几柱香，轻烟袅袅升起。几位昆仑派弟子正盘膝坐在上面打坐静修。",
    ['exits'] = { { "east" } },
    ['items'] = { "瑶琴", "yaoqin" },
    ['links'] = {
      ['east'] = 2883
    },
    ['name'] = "静修室",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2885,
    ['desc'] = "这里是书房，靠墙一排大书架，摆放着很多的书籍，昆仑三圣何足道以琴棋剑而号称以「三圣」，故昆仑派一直引以为荣，鼓励弟子学琴棋艺。",
    ['exits'] = { { "west" } },
    ['items'] = { "围棋", "weiqi" },
    ['links'] = {
      ['west'] = 2883
    },
    ['name'] = "书房",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2886,
    ['desc'] = "这是一条铺的十分平整的石板路，路面被打扫的干干净净南面过去是个花圆，传来阵阵花香，西面是静修室，东面传来些读书声，看来那里是书房了。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2883,
      ['south'] = 2887
    },
    ['name'] = "花园",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2887,
    ['desc'] = "这是一条长廊，连接三圣堂和花园，不断看见各种打扮的江湖人士走过，看过廊外，是一片青色的树林，幽静雅致，只听见不断传来的鸟鸣声。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2889,
      ['north'] = 2886,
      ['south'] = 2893,
      ['west'] = 2888
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2888,
    ['desc'] = "这里是演武堂，地下凌乱地放着几个蒲团，正中烧着几柱香，轻烟袅袅升起。几位昆仑派弟子正盘膝坐在上面打坐。",
    ['exits'] = { { "east" } },
    ['items'] = { "竹刀", "zhudao", "竹剑", "zhujian" },
    ['links'] = {
      ['east'] = 2887
    },
    ['name'] = "演武堂",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2889,
    ['desc'] = "这是一条长廊，幽静雅致，只听见不断传来的鸟鸣声。西边通往三圣堂和花园，长廊南北各有一个休息室，分别供男女弟子休息，东边是厨房。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2891,
      ['north'] = 2890,
      ['south'] = 2892,
      ['west'] = 2887
    },
    ['name'] = "长廊",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2890,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。房里放着几张收拾得舒舒服服的木床，看着就让人想睡觉。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2889
    },
    ['name'] = "男弟子休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2891,
    ['desc'] = "这里是昆仑派弟子用餐的地方。由于天长日久，墙壁都被烟熏黑了。屋里摆着几张桌椅，几位昆仑派的弟子正在这里大吃大喝，行酒猜拳。",
    ['exits'] = { { "west" } },
    ['items'] = { "米饭", "rice", "粗磁大碗", "wan" },
    ['links'] = {
      ['west'] = 2889
    },
    ['name'] = "厨房",
    ['npcs'] = { "仆人", "puren" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2892,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。房里放着几张收拾得舒舒服服的木床，看着就让人想睡觉。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2889
    },
    ['name'] = "女弟子休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2893,
    ['desc'] = "昆仑山三圣堂乃『昆仑三圣』何足道所建，原为了修身养性，读书练功。随着昆仑派日益壮大，名声远播，这里便成了昆仑派聚众议事，接待各路江湖英雄的地方。「昆仑三圣」也只好另觅安静所在了。",
    ['exits'] = { { "south", "north", "east" } },
    ['links'] = {
      ['north'] = 2887,
      ['south'] = 2903,
      ['west'] = 2894
    },
    ['name'] = "三圣堂",
    ['npcs'] = { "班淑娴", "banshuxian" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2894,
    ['desc'] = "九曲廊前后共有九进，曲曲折折地盘旋在水面。一路穿花度柳，抚石依泉，落花浮荡，水色溶溶。两边垂柳杂着桃杏藤蔓绕柱。白石为栏，飞楼插空，转折处皆由小亭相接。",
    ['exits'] = { { "east", "northwest", "southwest", "west" } },
    ['links'] = {
      ['east'] = 2893,
      ['northwest'] = 2896,
      ['southwest'] = 2897,
      ['west'] = 2895
    },
    ['name'] = "九曲廊",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2895,
    ['desc'] = "这儿便是『铁琴先生』何太冲的居处。房间陈设颇为精巧，物品与中土所见别是不同。几个昆仑派弟子守在这里，个个深有忧色。东边通往三圣堂，西边通往卧室。",
    ['exits'] = { { "east" }, { "east", "west" } },
    ['links'] = {
      ['east'] = 2894
    },
    ['name'] = "铁琴居",
    ['npcs'] = { "何太冲", "hetaichong", "昆仑派弟子", "昆仑派第十六代弟子", "dizi" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2896,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "northwest", "southeast", "southwest" } },
    ['links'] = {
      ['northwest'] = 2900,
      ['southeast'] = 2894,
      ['southwest'] = 2902
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2897,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "northeast", "south", "west" } },
    ['links'] = {
      ['northeast'] = 2894,
      ['south'] = 2899,
      ['west'] = 2898
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2898,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 2897
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2899,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "north" } },
    ['links'] = {
      ['north'] = 2897
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2900,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "southeast", "southwest" } },
    ['links'] = {
      ['northwest'] = 2901,
      ['southeast'] = 2896
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2901,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "northeast", "southeast" } },
    ['links'] = {
      ['southeast'] = 2900
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2902,
    ['desc'] = "昆仑派花了极大力气整顿这个山坳，派遣弟子东至江南，西至天竺，搬移奇花异树前来种植。",
    ['exits'] = { { "northeast", "northwest" } },
    ['links'] = {
      ['northeast'] = 2896,
      ['northwest'] = 2901
    },
    ['name'] = "花圃",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2903,
    ['desc'] = "九曲廊前后共有九进，曲曲折折地盘旋在水面。一路穿花度柳，抚石依泉，落花浮荡，水色溶溶。两边垂柳杂着桃杏藤蔓绕柱。白石为栏，飞楼插空，转折处皆由小亭相接。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2893,
      ['south'] = 2904
    },
    ['name'] = "九曲廊",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2904,
    ['desc'] = "这里是一片蜿蜒无尽的翠绿的树林，密密的云杉像撑天的巨伞，重重叠叠的枝丫，只漏下斑斑点点细碎的日影。林子里十分幽静，连鸟雀也少飞来，只偶尔能听到远处的几声鸟鸣。",
    ['exits'] = { { "east", "enter", "north", "south", "west" } },
    ['links'] = {
      ['east;south;south'] = 2914,
      ['enter'] = 2905,
      ['north'] = 2903,
      ['south'] = 2908,
      ['west;north;west'] = 2910
    },
    ['name'] = "云杉林",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2905,
    ['links'] = {
      ['out'] = 2903,
      ['up'] = 2906
    },
    ['name'] = "苦寒楼一层",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2906,
    ['links'] = {
      ['down'] = 2905,
      ['up'] = 2907
    },
    ['name'] = "苦寒楼二层",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2907,
    ['links'] = {
      ['down'] = 2906
    },
    ['name'] = "苦寒楼三层",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2908,
    ['desc'] = "这里是一片蜿蜒无尽的翠绿的树林，密密的云杉像撑天的巨伞，重重叠叠的枝丫，只漏下斑斑点点细碎的日影。林子里十分幽静，连鸟雀也少飞来，只偶尔能听到远处的几声鸟鸣。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2908,
      ['north'] = 2908,
      ['south'] = 2908,
      ['west'] = 2908
    },
    ['name'] = "云杉林",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2909,
    ['links'] = {
      ['north'] = 3293,
      ['south'] = 2329
    },
    ['name'] = "太和门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2910,
    ['links'] = {
      ['east;south;east'] = 2904
    },
    ['name'] = "葱岭谷",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2911,
    ['links'] = {
      ['east'] = 2329,
      ['west'] = 3279
    },
    ['name'] = "熙和门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2912,
    ['links'] = {
      ['east'] = 3269,
      ['west'] = 2329
    },
    ['name'] = "协和门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2913,
    ['links'] = {
      ['north'] = 3270,
      ['southeast'] = 2329
    },
    ['name'] = "贞度门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 2914,
    ['desc'] = "行出数里路，忽见绿油油的好大一片竹林(bamboo)，林中栖息着各种鸟儿，啼声婉转，多少添了点喜气，林子中有一条小路通往后山。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north;north;west'] = 2904,
      ['southeast'] = 2915
    },
    ['name'] = "云杉林",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2915,
    ['links'] = {
      ['climb'] = 2917,
      ['northwest'] = 2914,
      ['southup'] = 2916
    },
    ['name'] = "扶峰山",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2916,
    ['links'] = {
      ['northdown'] = 2915
    },
    ['name'] = "白牛山",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2917,
    ['links'] = {
      ['down'] = 2915,
      ['play qin'] = 2918
    },
    ['name'] = "三圣坳",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2918,
    ['links'] = {
      ['south'] = 2917
    },
    ['name'] = "惊神峰",
    ['npcs'] = { "何足道", "hezudao" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 2919,
    ['links'] = {
      ['south'] = 1814
    },
    ['name'] = "蛇谷",
    ['tags'] = { "nojob" },
    ['zone'] = "西域白驼山"
  },
{
    ['room_id'] = 2920,
    ['desc'] = "这是一条小路，十分的荒凉，北边可以看到胡家山庄，而南面是关外白河。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3188,
      ['south'] = 1489
    },
    ['name'] = "小路",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 2921,
    ['links'] = {
      ['northwest'] = 2545
    },
    ['name'] = "飞马镖局",
    ['npcs'] = { "马行空", "maxingkong" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 2922,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名老船夫手持长竹篙，正在船尾吃力地撑着船。你放眼望去，湖面上的美丽景色使你浮想连篇。",
    ['links'] = {
      [''] = 2664,
      ['out'] = 2049
    },
    ['name'] = "小舟",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2923,
    ['links'] = {
      ['east'] = 2062
    },
    ['name'] = "女休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2924,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名老船夫手持长竹篙，正在船尾吃力地撑着船。你放眼望去，湖面上的美丽景色使你浮想连篇。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      [''] = 2925,
      ['out'] = 2074
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2925,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      [''] = 2926,
      ['out'] = 2074
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2926,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 2074
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 2927,
    ['desc'] = "你深入矿洞内部，洞内深窈无比，洞中叉洞多如迷宫，怪异莫测。地上凹凸不平，散落着不少的石块，远处似乎有几个人正在用铁锹使劲的挖着，但是离得太远，洞内黝黑无底，太黑了实在看不清楚。只有叮叮的声响不时从远处传来。。",
    ['exits'] = { { "east", "north", "out", "south", "west" } },
    ['links'] = {
      ['east'] = 2928,
      ['north'] = 2928,
      ['out'] = 2417,
      ['south'] = 2928,
      ['west'] = 2928
    },
    ['name'] = "矿洞",
    ['tags'] = { "nojob" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2928,
    ['desc'] = "你深入矿洞内部，洞内深窈无比，洞中叉洞多如迷宫，怪异莫测。地上凹凸不平，散落着不少的石块，远处似乎有几个人正在用铁锹使劲的挖着，但是离得太远，洞内黝黑无底，太黑了实在看不清楚。只有叮叮的声响不时从远处传来。。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2928,
      ['north'] = 2928,
      ['south'] = 2928,
      ['west'] = 2928
    },
    ['name'] = "矿洞",
    ['tags'] = { "nojob" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 2929,
    ['items'] = { "野果", "yeguo" },
    ['links'] = {
      ['enter'] = 2930,
      ['south'] = 2603
    },
    ['name'] = "谷中小路",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2930,
    ['links'] = {
      ['east'] = 2932,
      ['north'] = 2931,
      ['out'] = 2929
    },
    ['name'] = "中堂",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2931,
    ['desc'] = "举步入内，一瞥眼间，只见屋中陈设简陋，但洁净异常，堂上只一桌一几，此外便无别物，桌几放置竟与古墓石室中的桌椅一模一样。只是古墓中用具大都石制，此处的却由粗木搭成。但见室右有榻。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 2930
    },
    ['name'] = "卧室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2932,
    ['links'] = {
      ['east'] = 2933,
      ['west'] = 2930
    },
    ['name'] = "小室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2933,
    ['links'] = {
      ['west'] = 2932
    },
    ['name'] = "大室",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 2934,
    ['desc'] = "甬道边伏着一具骷髅，骷髅身上的衣着已腐朽成为尘土，身旁放着两柄大斧。又见石壁上都是利斧砍过的一片片切痕，原来这条孔道竟是这骷髅生前用利斧砍出来的！不远处又有两具骷髅，一具倚壁而坐，一具蜷成一团。甬道向左边伸延过去。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['left'] = 1954,
      ['strike wall;out'] = 896
    },
    ['name'] = "甬道无",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 2935,
    ['desc'] = "你攀在悬崖上，这悬崖高达数十丈，高耸接云，有些地方直如墙壁一般陡峭，悬崖四面都是险岩怪石，越往上就越难攀，四面光溜溜的崖陡如壁，寸草不生。望下一瞧，只吓得魂飞魄散。原来上来时一步步的硬挺，想从原路下去时，本来的落脚之点已给凸出的岩石挡住，再也摸索不到，若是涌身向下一跳，势必碰在山石上撞死。几只巨大的黑雕盘旋在空中。",
    ['exits'] = { {} },
    ['links'] = {
      ['climb down'] = 1404,
      ['climb up'] = 3003
    },
    ['name'] = "悬崖",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 2936,
    ['desc'] = "┏━┓                              ┏━┓┃拳┃ 这里是擂台(leitai)下面，只见 ┃脚┃┃  ┃ 人头沥动，大家都在密切注视著 ┃  ┃┃打┃ 擂台上的动静。擂台是由长白山 ┃踢┃┃  ┃ 运来的上等松木搭制而成，高约 ┃  ┃┃南┃ 一丈，方圆三十多丈，十分的宽 ┃北┃┃  ┃ 阔结实。                     ┃  ┃┃山┃                              ┃海┃┃  ┃                              ┃  ┃┃猛┃ 擂台两侧各有一根高大的圆木， ┃蛟┃┃  ┃ 竖著一些牌匾(info)，上边则挂 ┃  ┃┃虎┃ 著一幅对联儿。               ┃龙┃┗━┛                              ┗━┛",
    ['esc'] = 90,
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 90,
      ['west'] = 91
    },
    ['name'] = "擂台下",
    ['tags'] = { "safe" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 2937,
    ['links'] = {
      ['east'] = 2938,
      ['westup'] = 2947
    },
    ['name'] = "路径",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2938,
    ['links'] = {
      ['east'] = 2939,
      ['northup'] = 2940,
      ['west'] = 2937
    },
    ['name'] = "蝴蝶谷",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2939,
    ['links'] = {
      ['greet hu;east'] = 2942,
      ['north'] = 2941,
      ['south'] = 2946,
      ['west'] = 2938
    },
    ['name'] = "药圃",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2940,
    ['desc'] = "这里是一处小山坡，四周长满绿草，环顾四野，只见四处都是都是鲜花蝴蝶。你大力的深呼吸一口气，只觉空气清新至极，令你精神一爽。",
    ['exits'] = { { "southdown" } },
    ['links'] = {
      ['southdown'] = 2938
    },
    ['name'] = "山坡",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2941,
    ['links'] = {
      ['south'] = 2939
    },
    ['name'] = "草堂",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2942,
    ['links'] = {
      ['east'] = 2945,
      ['north'] = 2943,
      ['open door;west'] = 2939
    },
    ['name'] = "茅屋大厅",
    ['npcs'] = { "胡青牛", "huqingniu" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2943,
    ['desc'] = "这里是胡青牛配药炼药的地方，屋子正中放了一只炼药炉，一个僮儿正不停的加药、鼓火、添水，炉中不停的冒出腾腾水雾，并散发着浓浓的药气。",
    ['exits'] = { { "south", "east" } },
    ['links'] = {
      ['east'] = 2944,
      ['south'] = 2942
    },
    ['name'] = "药房",
    ['npcs'] = { "僮儿", "tonger" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2944,
    ['links'] = {
      ['west'] = 2943
    },
    ['name'] = "储物室",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2945,
    ['desc'] = "这里便是胡青牛的寝室。房中有一张桌子，桌上有一支蜡烛。房间的尽头有一张床，枕头被褥整整齐齐的铺在床上。旁边还有一个小柜。西面是大厅。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 2942
    },
    ['name'] = "寝室",
    ['npcs'] = { "王难姑", "wangnangu" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2946,
    ['links'] = {
      ['north'] = 2939
    },
    ['name'] = "凉棚",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2947,
    ['desc'] = "沿途山路崎岖，越来越是难走。四周阴阴沉沉的，怪的吓人。只见西边是个树林，东边时不时飞来些蝴蝶，不知它们是不是迷了路。",
    ['exits'] = { { "westup", "eastdown" } },
    ['links'] = {
      ['eastdown'] = 2937,
      ['westup'] = 1713
    },
    ['name'] = "山路",
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 2948,
    ['links'] = {
      ['north'] = 2949,
      ['northeast'] = 2957,
      ['south'] = 1933
    },
    ['name'] = "北吊桥",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2949,
    ['desc'] = "这是一片松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2950,
      ['south'] = 2948
    },
    ['name'] = "密林",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2950,
    ['links'] = {
      ['northeast'] = 2952,
      ['northwest'] = 2951,
      ['south'] = 2949,
      ['southeast'] = 2957,
      ['southwest'] = 2956
    },
    ['name'] = "蒙古军营前",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2951,
    ['links'] = {
      ['east'] = 2952,
      ['north'] = 2953,
      ['southeast'] = 2950
    },
    ['name'] = "前卫左营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2952,
    ['links'] = {
      ['north'] = 2954,
      ['southwest'] = 2950,
      ['west'] = 2951
    },
    ['name'] = "前卫右营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2953,
    ['links'] = {
      ['east'] = 2954,
      ['northeast'] = 2955,
      ['south'] = 2951
    },
    ['name'] = "飞骑左营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2954,
    ['links'] = {
      ['northwest'] = 2955,
      ['south'] = 2952,
      ['west'] = 2953
    },
    ['name'] = "飞骑右营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2955,
    ['links'] = {
      ['northeast'] = 2408,
      ['northwest'] = 2409,
      ['southeast'] = 2954,
      ['southwest'] = 2953
    },
    ['name'] = "中军帐",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang", "蒙古元帅", "mengguyuanshuai" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2956,
    ['desc'] = "这是一片松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。",
    ['exits'] = { { "northeast", "southeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 2950,
      ['southwest'] = 2961
    },
    ['name'] = "密林",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2957,
    ['desc'] = "这是一片松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。",
    ['exits'] = { { "northwest", "southeast", "southwest" } },
    ['links'] = {
      ['northwest'] = 2950,
      ['southeast'] = 2967
    },
    ['name'] = "密林",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2958,
    ['links'] = {
      ['east'] = 1858,
      ['west'] = 2959
    },
    ['name'] = "西吊桥",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2959,
    ['desc'] = "南阳城郊的一处小径。虽然地方偏远，但看样子似乎常有人在此地来回走动，小径两旁的花草看得出是常遭人踩踏。往东边一直走，就可以到达南阳城了。",
    ['exits'] = { { "east", "west", "north" } },
    ['links'] = {
      ['east'] = 2958,
      ['north'] = 2961,
      ['west'] = 2960
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2960,
    ['desc'] = "南阳城郊的一处小径。虽然地方偏远，但看样子似乎常有人在此地来回走动，小径两旁的花草看得出是常遭人踩踏。西边和北边似乎听到有人对话的声音和马低低的嘶鸣。",
    ['exits'] = { { "east", "northeast" } },
    ['links'] = {
      ['east'] = 2959,
      ['northeast'] = 2961
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2961,
    ['desc'] = "松树林到了这里似乎逐渐稀疏了。前方可以看到一抹蜿蜒的小径，不知通往何处。小径看来似乎常有人行走，路旁的花草处处可发现遭人践踏的痕迹。",
    ['exits'] = { { "south", "north", "northeast", "west", "southwest" } },
    ['links'] = {
      ['north'] = 2963,
      ['northeast'] = 2956,
      ['south'] = 2959,
      ['southwest'] = 2960,
      ['west'] = 2962
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2962,
    ['links'] = {
      ['east'] = 2961,
      ['northeast'] = 2963
    },
    ['name'] = "左卫营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2963,
    ['links'] = {
      ['south'] = 2961,
      ['southwest'] = 2962
    },
    ['name'] = "左翼中将营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2964,
    ['links'] = {
      ['east'] = 2965,
      ['west'] = 1916
    },
    ['name'] = "东吊桥",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2965,
    ['desc'] = "南阳城郊的一处小径。虽然地方偏远，但看样子似乎常有人在此地来回走动，小径两旁的花草看得出是常遭人踩踏。往西边一直走，就可以到达南阳城了。",
    ['exits'] = { { "east", "north", "west" } },
    ['links'] = {
      ['east'] = 2966,
      ['north'] = 2967,
      ['west'] = 2964
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2966,
    ['desc'] = "南阳城郊的一处小径。虽然地方偏远，但看样子似乎常有人在此地来回走动，小径两旁的花草看得出是常遭人踩踏。往西边一直走，就可以到达南阳城了。",
    ['exits'] = { { "northwest", "west" } },
    ['links'] = {
      ['northwest'] = 2967,
      ['west'] = 2965
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2967,
    ['desc'] = "南阳城郊的一处小径。虽然地方偏远，但看样子似乎常有人在此地来回走动，小径两旁的花草看得出是常遭人踩踏。东边和北边似乎听到有人对话的声音和马低低的嘶鸣。的",
    ['exits'] = { { "south", "north", "east", "southeast", "northwest" } },
    ['links'] = {
      ['east'] = 2968,
      ['north'] = 2969,
      ['northwest'] = 2957,
      ['south'] = 2965,
      ['southeast'] = 2966
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2968,
    ['links'] = {
      ['northwest'] = 2969,
      ['west'] = 2967
    },
    ['name'] = "右卫营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2969,
    ['links'] = {
      ['south'] = 2967,
      ['southeast'] = 2968
    },
    ['name'] = "右翼中将营",
    ['npcs'] = { "百夫长", "baifuzhang", "千夫长", "qianfuzhang" },
    ['tags'] = { "nojob" },
    ['zone'] = "南阳"
  },
{
    ['room_id'] = 2970,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2970,
      ['north'] = 2971,
      ['south'] = 1115,
      ['west'] = 2970
    },
    ['name'] = "青竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2971,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2971,
      ['north'] = 2971,
      ['south'] = 1115,
      ['west'] = 2972
    },
    ['name'] = "青竹林",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2972,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2972,
      ['north'] = 2973,
      ['south'] = 1115,
      ['west'] = 2972
    },
    ['name'] = "青竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2973,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2974,
      ['north'] = 2973,
      ['south'] = 1115,
      ['west'] = 2973
    },
    ['name'] = "青竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2974,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2974,
      ['north'] = 2974,
      ['south'] = 1115,
      ['west'] = 2975
    },
    ['name'] = "青竹林",
    ['tags'] = { "nojob" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2975,
    ['desc'] = "这是一片茂密的青竹林，一走进来，你仿佛迷失了方向。",
    ['esc'] = 1115,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2975,
      ['north'] = 1116,
      ['south'] = 1115,
      ['west'] = 2975
    },
    ['name'] = "青竹林",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 2976,
    ['desc'] = "这是松林深处，暗无天日，朦胧中只感觉到左右前后到处都是树影。地上有一两个死人骷髅，发着绿荧荧的磷光。你惊骇之间，一脚踩在钢针般的松针上！",
    ['esc'] = 2978,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3206,
      ['south'] = 2978
    },
    ['name'] = "松林",
    ['npcs'] = { "红松树", "pine" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 2977,
    ['desc'] = "这是松林深处，暗无天日，朦胧中只感觉到左右前后到处都是树影。地上有一两个死人骷髅，发着绿荧荧的磷光。你惊骇之间，一脚踩在钢针般的松针上！",
    ['esc'] = 2979,
    ['exits'] = { { "north", "south" } },
    ['items'] = { "野松果", "guo" },
    ['links'] = {
      ['north'] = 2979,
      ['south'] = 3206
    },
    ['name'] = "松林",
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 2978,
    ['desc'] = "这是山脚松林中的小路，两边长满参天的红松树，只能看见一线天空。路旁有道士在奋力砍(chop)树。北面通向密林深处，南边可回大道。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 2976,
      ['south'] = 721
    },
    ['name'] = "松林小路",
    ['npcs'] = { "伐木道士", "famudaoshi", "红松树", "pine" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 2979,
    ['desc'] = "这是山脚松林中的小路，两边长满参天的红松树，只能看见一线天空。路旁有道士在奋力砍(chop)树。南边通向密林深处，北边可回大道。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 721,
      ['south'] = 2977
    },
    ['name'] = "松林小路",
    ['npcs'] = { "伐木道士", "famudaoshi", "红松树", "pine" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 2980,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['esc'] = 1359,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2981,
      ['north'] = 3205,
      ['south'] = 3205,
      ['west'] = 1359
    },
    ['name'] = "羊肠小路",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2981,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['esc'] = 2980,
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3205,
      ['north'] = 2982,
      ['south'] = 3205,
      ['west'] = 2980
    },
    ['name'] = "羊肠小路",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2982,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3205,
      ['north'] = 2983,
      ['south'] = 3205,
      ['west'] = 3205
    },
    ['name'] = "羊肠小路",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2983,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3207,
      ['north'] = 3205,
      ['south'] = 3205,
      ['west'] = 3205
    },
    ['name'] = "羊肠小路",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2984,
    ['desc'] = "这是一大片青草平原，无边无际的延伸出去，与天相接，草地上几百只白羊在奔跑吃草。草原西端一座高山参天而起，耸入云霄，从山腰起全是皑皑白雪，山腰以下却生满苍翠树木。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2985,
      ['north'] = 1828,
      ['south'] = 2986,
      ['west'] = 2984
    },
    ['name'] = "大草原",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2985,
    ['desc'] = "这是一大片青草平原，无边无际的延伸出去，与天相接，草地上几百只白羊在奔跑吃草。草原西端一座高山参天而起，耸入云霄，从山腰起全是皑皑白雪，山腰以下却生满苍翠树木。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1829,
      ['north'] = 1828,
      ['south'] = 2986,
      ['west'] = 2984
    },
    ['name'] = "大草原",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2986,
    ['desc'] = "这是一大片青草平原，无边无际的延伸出去，与天相接，草地上几百只白羊在奔跑吃草。草原西端一座高山参天而起，耸入云霄，从山腰起全是皑皑白雪，山腰以下却生满苍翠树木。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1828,
      ['north'] = 2984,
      ['south'] = 2984,
      ['west'] = 2009
    },
    ['name'] = "大草原",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2987,
    ['links'] = {
      ['west'] = 2476
    },
    ['name'] = "小舍",
    ['zone'] = "中岳嵩山"
  },
{
    ['room_id'] = 2988,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2988,
      ['go1327'] = 1327,
      ['north'] = 1827,
      ['south'] = 2990,
      ['west'] = 2989
    },
    ['name'] = "大沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2989,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2989,
      ['go1327'] = 1327,
      ['north'] = 2988,
      ['south'] = 1827,
      ['west'] = 2990
    },
    ['name'] = "大沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2990,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2990,
      ['go1327'] = 1327,
      ['go1826'] = 1826,
      ['north'] = 2989,
      ['south'] = 2988,
      ['west'] = 1827
    },
    ['name'] = "大沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 2991,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "north", "west", "south", "east" } },
    ['links'] = {
      ['east'] = 2991,
      ['north'] = 2992,
      ['south'] = 1360,
      ['west'] = 2991
    },
    ['name'] = "戈壁",
    ['npcs'] = { "沙虫", "shachong" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2992,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2994,
      ['north;north;north;north;north;north'] = 2996,
      ['south'] = 2995,
      ['south;south;south;south;south;south'] = 2991,
      ['west'] = 2993
    },
    ['name'] = "戈壁",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2993,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2994,
      ['south;south;south;south;south;south'] = 2991,
      ['west'] = 2992
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2994,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2993,
      ['south;south;south;south;south;south'] = 2991,
      ['west'] = 2992
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2995,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['south;south;south;south;south'] = 2991
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2996,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2997,
      ['south'] = 2994,
      ['west'] = 2993
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2997,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。永昌的驻军时有来此打个沙兔、沙狼什么的。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2998,
      ['south'] = 2994,
      ['west'] = 2993
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2998,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边。这里尽是黄沙石砾，没有一点生气，蒙古语称为夏拉。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2999,
      ['north;north;north'] = 3002,
      ['south'] = 3001,
      ['west'] = 3000
    },
    ['name'] = "夏拉",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 2999,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边。这里尽是黄沙石砾，没有一点生气，蒙古语称为夏拉。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3000,
      ['north;north;north'] = 3002,
      ['south;south;south'] = 2997,
      ['west'] = 3000
    },
    ['name'] = "夏拉",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3000,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边。这里尽是黄沙石砾，没有一点生气，蒙古语称为夏拉。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2998,
      ['north'] = 2999
    },
    ['name'] = "夏拉",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3001,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边。这里尽是黄沙石砾，没有一点生气，蒙古语称为夏拉。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2999,
      ['north'] = 2999,
      ['south;south;south'] = 2997,
      ['west'] = 3000
    },
    ['name'] = "夏拉",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3002,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3016,
      ['north'] = 2998,
      ['south'] = 3000,
      ['west'] = 2998
    },
    ['name'] = "戈壁",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3003,
    ['desc'] = "你攀在悬崖上，悬崖四面都是险岩怪石，越往上就越难攀，四面光溜溜的崖陡如壁，寸草不生。望下一瞧，只吓得魂飞魄散。原来上来时一步步的硬挺，想从原路下去时，本来的落脚之点已给凸出的岩石挡住，再也摸索不到，若是涌身向下一跳，势必碰在山石上撞死。几只巨大的黑雕盘旋在空中。",
    ['exits'] = { {} },
    ['links'] = {
      ['climb down'] = 2935,
      ['climb up'] = 3244
    },
    ['name'] = "悬崖",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 3004,
    ['desc'] = "这里是一遍流沙。抬眼望去，黄茫茫一片沙漠，似无尽头，直连天边，一不留神踏入，就石牛入海，消失得无影无踪了，蒙古语称为爱力生。",
    ['exits'] = { { "north", "south", "west", "east" }, { "north", "west" } },
    ['links'] = {
      ['sand1090'] = 1090,
      ['sand3004'] = 3004
    },
    ['name'] = "爱力生",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3005,
    ['desc'] = "此处地势与大漠的其余地方截然不同，遍地黄沙中混着粗大石砾，丘壑处处，乱岩嶙嶙，十分的崎岖难行。一眼望去，山道竟有十数条之多，不知哪一条才是正路。",
    ['exits'] = { { "east", "northeast", "northwest", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3005,
      ['northeast'] = 3005,
      ['northwest'] = 3005,
      ['southeast'] = 3005,
      ['southwest'] = 3005,
      ['west'] = 3005
    },
    ['name'] = "乱石岔路",
    ['tags'] = { "nojob" },
    ['zone'] = "白玉峰"
  },
{
    ['room_id'] = 3006,
    ['desc'] = "这就是浩瀚的塔克拉马干大沙漠，一走进来，你仿佛迷失了方向。你感到口内十分焦渴，还是快些离开吧。",
    ['esc'] = 1979,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3006,
      ['north'] = 3006,
      ['northeast'] = 1979,
      ['northwest'] = 3006,
      ['south'] = 3006,
      ['southeast'] = 3006,
      ['southwest'] = 3007,
      ['west'] = 3006
    },
    ['name'] = "南疆沙漠",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3007,
    ['desc'] = "这就是浩瀚的塔克拉马干大沙漠，一走进来，你仿佛迷失了方向。你感到口内十分焦渴，还是快些离开吧。",
    ['esc'] = 1979,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3007,
      ['north'] = 3007,
      ['northeast'] = 1979,
      ['northwest'] = 3007,
      ['south'] = 3007,
      ['southeast'] = 3008,
      ['southwest'] = 3007,
      ['west'] = 3007
    },
    ['name'] = "南疆沙漠",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3008,
    ['desc'] = "这就是浩瀚的塔克拉马干大沙漠，一走进来，你仿佛迷失了方向。你感到口内十分焦渴，还是快些离开吧。",
    ['esc'] = 3009,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3008,
      ['north'] = 3008,
      ['northeast'] = 3009,
      ['northwest'] = 3008,
      ['south'] = 3008,
      ['southeast'] = 3008,
      ['southwest'] = 3008,
      ['west'] = 3008
    },
    ['name'] = "南疆沙漠",
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3009,
    ['esc'] = 1328,
    ['items'] = { "哈密瓜", "hamigua" },
    ['links'] = {
      ['northeast'] = 1328,
      ['southwest'] = 3008
    },
    ['name'] = "沙漠绿洲",
    ['npcs'] = { "小毛驴", "donkey" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3010,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['esc'] = 1979,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3010,
      ['north'] = 3010,
      ['northeast'] = 1979,
      ['northwest'] = 3010,
      ['south'] = 3010,
      ['southeast'] = 3010,
      ['southwest'] = 3011,
      ['west'] = 3010
    },
    ['name'] = "大沙漠",
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3011,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['esc'] = 3010,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3011,
      ['north'] = 3011,
      ['northeast'] = 3010,
      ['northwest'] = 3011,
      ['south'] = 3011,
      ['southeast'] = 3011,
      ['southwest'] = 3011,
      ['west'] = 3012
    },
    ['name'] = "大沙漠",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3012,
    ['desc'] = "这是一片一望无际的大沙漠。你一进来就迷失了方向。看来要走出这块沙漠并非易事。",
    ['esc'] = 1978,
    ['exits'] = { { "east", "north", "northeast", "northwest", "south", "southeast", "southwest", "west" } },
    ['links'] = {
      ['east'] = 3011,
      ['north'] = 3012,
      ['northeast'] = 3012,
      ['northwest'] = 3012,
      ['south'] = 3012,
      ['southeast'] = 1978,
      ['southwest'] = 3012,
      ['west'] = 3012
    },
    ['name'] = "大沙漠",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3013,
    ['desc'] = "一望无际的大草原上，成群的牛羊。稀稀落落有几处蒙古包。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3013,
      ['north'] = 3014,
      ['south'] = 3016,
      ['west'] = 3013
    },
    ['name'] = "蒙古大草原",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3014,
    ['desc'] = "一望无际的大草原上，成群的牛羊。稀稀落落有几处蒙古包。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3013,
      ['north'] = 1788,
      ['south'] = 3013,
      ['west'] = 3013
    },
    ['name'] = "蒙古大草原",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3015,
    ['desc'] = "突然一阵清新的草风向你迎面吹来，终於走出了戈璧，出现在你眼前的是一片一望无际的大草原。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 3014,
      ['south'] = 3016,
      ['west'] = 3013
    },
    ['name'] = "蒙古大草原",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3016,
    ['desc'] = "抬眼望去，黄茫茫一片沙漠，似无尽头, 直连天边，本处沙土质潮，地下尚有藏水，眼中仍可见些许枯黄沙草。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 2998,
      ['north'] = 3015,
      ['south'] = 2998,
      ['west'] = 2998
    },
    ['name'] = "戈壁",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3017,
    ['desc'] = "你正走在客店二楼的走廊上，可以听到从客房里不时地呼呼的打酣声，一阵高过一阵。不时有睡意朦胧的旅客进进出出，到楼下的掌柜处付了钱再上来睡觉。",
    ['exits'] = { { "down", "enter" } },
    ['links'] = {
      ['down'] = 2558,
      ['enter'] = 3380
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "长安城"
  },
{
    ['room_id'] = 3018,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3019,
      ['north'] = 3018,
      ['south'] = 3020,
      ['west'] = 2600
    },
    ['name'] = "沙漠",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3019,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3022,
      ['north'] = 3019,
      ['south'] = 3022,
      ['west'] = 3021
    },
    ['name'] = "沙漠",
    ['tags'] = {},
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3020,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。你身前的沙丘下有一个洞穴。",
    ['exits'] = { { "north", "south", "west", "east", "enter" } },
    ['links'] = {
      ['east'] = 3020,
      ['enter'] = 3024,
      ['north'] = 3018,
      ['south'] = 3020,
      ['west'] = 3025
    },
    ['name'] = "沙漠",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3021,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3022,
      ['north'] = 3019,
      ['south'] = 3022,
      ['west'] = 3021
    },
    ['name'] = "沙漠",
    ['tags'] = {},
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3022,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3023,
      ['north'] = 3022,
      ['south'] = 3022,
      ['west'] = 3018
    },
    ['name'] = "沙漠",
    ['tags'] = {},
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 3023,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 1404,
      ['north'] = 3023,
      ['south'] = 3023,
      ['west'] = 3022
    },
    ['name'] = "沙漠",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 3024,
    ['desc'] = "这是沙漠中天然形成的一个石洞，洞中光线昏暗，但却十分干燥，地下铺者几堆稻草，似乎是供人睡卧之用，静心凝听，洞中仿佛有阵阵水声。洞的一角放着数堆人头骨(skulls)。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 3020
    },
    ['name'] = "石洞",
    ['npcs'] = { "陈玄风", "chenxuanfeng", "梅超风", "meichaofeng" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3025,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3020,
      ['north'] = 3026,
      ['south'] = 3025,
      ['west'] = 3025
    },
    ['name'] = "沙漠",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3026,
    ['desc'] = "这是一片没边际的沙漠，到处是近百米高的巨大沙丘。你一走进来就仿佛迷了路。",
    ['exits'] = { { "east", "north", "south", "west" } },
    ['links'] = {
      ['east'] = 3026,
      ['north'] = 1362,
      ['south'] = 3025,
      ['west'] = 3026
    },
    ['name'] = "沙漠",
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3027,
    ['desc'] = "这里象是一个地窖，可能是药铺收藏珍贵药物的地方。东首一个大架子(shelf)，放着药材和无数小瓷瓶。地上有一只炼药炉，空气中尽是药味。西首有一张椅子(chair)。",
    ['exits'] = { { "up" }, {} },
    ['links'] = {
      ['zhuan ball;up'] = 5
    },
    ['name'] = "密室",
    ['tags'] = { "nojob" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 3028,
    ['desc'] = "这里是北海的西门，木制的门框被漆成了大红色。虽然经过长期的雨打风吹，颜色却仍旧十分鲜艳。看的出是有人专门维护的。门上没有显著的标志，但门口站着几个卫士在聊天。东面远远可以看见团城上飘扬的旗帜。",
    ['exits'] = { { "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3029,
      ['north'] = 3211,
      ['west'] = 2337
    },
    ['name'] = "西门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3029,
    ['links'] = {
      ['east'] = 3212,
      ['west'] = 3028
    },
    ['name'] = "衍祥门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3030,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 2048
    },
    ['name'] = "渡船",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 3031,
    ['desc'] = "一叶小舟，最多也就能载七、八个人。一名六十多岁的老艄公手持长竹篙，正在船尾吃力地撑着船。",
    ['esc'] = 2074,
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 2074
    },
    ['name'] = "小舟",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 3032,
    ['desc'] = "这是一艘很普通的渔船，几名渔夫摆弄着帆篷，篙桨，绳索，和船尾木舵。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out1274'] = 1274,
      ['out1758'] = 1758,
      ['out3123'] = 3123
    },
    ['name'] = "海船",
    ['tags'] = { "nojob" }
  },
{
    ['room_id'] = 3033,
    ['desc'] = "这是一艘很普通的渔船，几名渔夫摆弄着帆篷，篙桨，绳索，和船尾木舵。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out1546'] = 1546,
      ['out1760'] = 1760,
      ['out2208'] = 2208,
      ['out3105'] = 3105
    },
    ['name'] = "海船",
    ['tags'] = { "nojob" }
  },
{
    ['room_id'] = 3034,
    ['desc'] = "这是一艘很普通的渔船，几名渔夫摆弄着帆篷，篙桨，绳索，和船尾木舵。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 67
    },
    ['name'] = "海船",
    ['tags'] = { "nojob" }
  },
{
    ['room_id'] = 3035,
    ['desc'] = "这是一艘很普通的渔船，几名渔夫摆弄着帆篷，篙桨，绳索，和船尾木舵。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 65
    },
    ['name'] = "海船",
    ['tags'] = { "nojob" }
  },
{
    ['room_id'] = 3036,
    ['links'] = {
      ['east'] = 1507,
      ['west'] = 1508
    },
    ['name'] = "冰面",
    ['tags'] = { "nojob" },
    ['zone'] = "关外长白山"
  },
{
    ['room_id'] = 3037,
    ['desc'] = "一只结实的江船，主要穿梭南阳和皖境两地。只见船帆吃足了风，全速地向目的地前进。",
    ['links'] = {
      ['out1531'] = 1531,
      ['out1708'] = 1708
    },
    ['name'] = "江船",
    ['tags'] = { "nojob" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 3038,
    ['desc'] = "这是一片樱桃园，树上开满了樱桃花。西边是小姐闺房，墙上有一个窗户，一扇窗子(window)大敞着。",
    ['exits'] = { { "south", "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3063,
      ['jump window'] = 2111,
      ['north'] = 3038,
      ['south'] = 2845,
      ['west'] = 3038
    },
    ['name'] = "樱桃园",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 3039,
    ['links'] = {
      ['1'] = 3060,
      ['2'] = 3057,
      ['3'] = 3054,
      ['4'] = 3051,
      ['5'] = 3048,
      ['6'] = 3045,
      ['7'] = 3042,
      ['8'] = 3040,
      ['up'] = 1983
    },
    ['name'] = "树洞下",
    ['npcs'] = { "传功长老", "丐帮九袋长老", "梁长老", "liangzhanglao" },
    ['zone'] = "丐帮秘道"
  },
{
    ['room_id'] = 3040,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 3039,
      ['southwest'] = 3041
    },
    ['name'] = "暗道",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3041,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "out" } },
    ['links'] = {
      ['northeast'] = 3040,
      ['out'] = 2008
    },
    ['name'] = "暗道",
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3042,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "east", "southwest" } },
    ['links'] = {
      ['east'] = 3039,
      ['southwest'] = 3043
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3043,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "west" } },
    ['links'] = {
      ['northeast'] = 3042,
      ['west'] = 3044
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3044,
    ['links'] = {
      ['east'] = 3043,
      ['up'] = 615
    },
    ['name'] = "井底密洞",
    ['npcs'] = { "丐帮三袋弟子", "莫不收", "mobushou" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3045,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northwest", "southeast" } },
    ['links'] = {
      ['northwest'] = 3039,
      ['southeast'] = 3046
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3046,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northwest", "south" } },
    ['links'] = {
      ['northwest'] = 3045,
      ['south'] = 3047
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3047,
    ['desc'] = "暗道上方连着泉州南门旁的一所破旧的土地庙。平时人烟罕至，是以丐帮选此为根据地之一。",
    ['exits'] = { { "north", "up" } },
    ['links'] = {
      ['north'] = 3046,
      ['up'] = 80
    },
    ['name'] = "暗道",
    ['npcs'] = { "丐帮四袋弟子", "快活三", "kuaihuosan" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3048,
    ['desc'] = "这是丐帮极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3039,
      ['southwest'] = 3049
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3049,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3048,
      ['southwest'] = 3050
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3050,
    ['links'] = {
      ['northeast'] = 3049,
      ['out'] = 633
    },
    ['name'] = "土匪窝边",
    ['npcs'] = { "丐帮八袋弟子", "黎生", "lisheng" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3051,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3039,
      ['west'] = 3052
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3052,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3051,
      ['west'] = 3053
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3053,
    ['links'] = {
      ['east'] = 3052,
      ['west'] = 1327
    },
    ['name'] = "沙丘小洞",
    ['npcs'] = { "丐帮八袋弟子", "余洪兴", "yuhongxing" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3054,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3055,
      ['southwest'] = 3039
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3055,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3056,
      ['southwest'] = 3054
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3056,
    ['links'] = {
      ['southwest'] = 3055,
      ['up'] = 1520
    },
    ['name'] = "屋角边",
    ['npcs'] = { "丐帮七袋弟子", "何不净", "hebujing" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3057,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3058,
      ['southwest'] = 3039
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3058,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "northeast", "southwest" } },
    ['links'] = {
      ['northeast'] = 3059,
      ['southwest'] = 3057
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3059,
    ['links'] = {
      ['southwest'] = 3058,
      ['up'] = 1116
    },
    ['name'] = "破庙密室",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3060,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3061,
      ['south'] = 3039
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3061,
    ['desc'] = "这是丐帮 极其秘密的地下通道，乃用丐帮几辈人之心血掘成。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3062,
      ['south'] = 3060
    },
    ['name'] = "暗道",
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3062,
    ['links'] = {
      ['south'] = 3061,
      ['up'] = 813
    },
    ['name'] = "谷场槐树边",
    ['npcs'] = { "丐帮七袋弟子", "马俱为", "majuwei" },
    ['zone'] = "丐帮所在地"
  },
{
    ['room_id'] = 3063,
    ['desc'] = "这是一片樱桃园，树上开满了樱桃花。",
    ['exits'] = { { "south", "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3064,
      ['north'] = 3063,
      ['south'] = 2845,
      ['west'] = 3038
    },
    ['name'] = "樱桃园",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 3064,
    ['desc'] = "这是一片樱桃园，树上开满了樱桃花。",
    ['exits'] = { { "south", "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3064,
      ['north'] = 3064,
      ['south'] = 3064,
      ['west'] = 3063
    },
    ['name'] = "樱桃园",
    ['tags'] = { "nojob" },
    ['zone'] = "姑苏燕子坞"
  },
{
    ['room_id'] = 3065,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 1795,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3066,
      ['north'] = 3074,
      ['south'] = 3074,
      ['west'] = 1795
    },
    ['name'] = "松树林",
    ['tags'] = {},
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3066,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3065,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3065,
      ['north'] = 3074,
      ['south'] = 3067,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3067,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3068,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3068,
      ['north'] = 3066,
      ['south'] = 3074,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3068,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3067,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3074,
      ['north'] = 3069,
      ['south'] = 3067,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3069,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3068,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3068,
      ['north'] = 3070,
      ['south'] = 3074,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3070,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3069,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3071,
      ['north'] = 3069,
      ['south'] = 3074,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3071,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 3070,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3070,
      ['north'] = 3074,
      ['south'] = 3074,
      ['west'] = 3072
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3072,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['esc'] = 1792,
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3074,
      ['north'] = 3074,
      ['south'] = 1792,
      ['west'] = 3071
    },
    ['name'] = "松树林",
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3073,
    ['desc'] = "这里黑沉沉的，即无一丝光亮，也无半分声息。黑暗中依稀可以看到身边似乎有几个人影，看到你转过头去，他们立刻屏住呼吸，紧张地瞪着你。四壁摸上去冰凉，且极硬，似乎都是钢铁铸成，只有南北面各有一道小门，门上开了个巴掌大的洞，象是送饭用的。脚边有一堆东西踢上去克剌剌地散了开来，细看却是一具白得发亮的枯骨。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 3075
    },
    ['name'] = "监狱",
    ['npcs'] = { "清缘比丘", "qingyuanbiqiu" },
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3074,
    ['desc'] = "你眼前骤然一黑，朦胧中，只见左右前后，到处都是铺天盖地的松树林。几十丈高的大松树簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。尺把厚的松针积在地上，一脚踩下去，半天拔不出来。你似乎迷失了方向，象没头苍蝇般到处乱闯。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3074,
      ['north'] = 3074,
      ['south'] = 3074,
      ['west'] = 3074
    },
    ['name'] = "松树林",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3075,
    ['desc'] = "这里黑沉沉的，即无一丝光亮，也无半分声息。黑暗中依稀可以看到身边似乎有几个人影，看到你转过头去，他们立刻屏住呼吸，紧张地瞪着你。四壁摸上去冰凉，且极硬，似乎都是钢铁铸成，只有南北面各有一道小门，门上开了个巴掌大的洞，象是送饭用的。脚边有一堆东西踢上去克剌剌地散了开来，细看却是一具白得发亮的枯骨。",
    ['exits'] = { { "north" }, { "south", "north" } },
    ['links'] = {
      ['give 10 silver to yu zu;south'] = 3076,
      ['north'] = 3073
    },
    ['name'] = "监狱",
    ['npcs'] = { "狱卒", "yuzu" },
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3076,
    ['desc'] = "这是一个阴暗潮湿的地道，四壁用粗糙的片岩垒垛而成，一颗颗水珠沿着墙壁滚下来，溅在地上。也许是因为长时间无人通行的缘故，整个地道弥漫着一股腐尸般的恶臭。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 3077
    },
    ['name'] = "暗道",
    ['npcs'] = { "老鼠", "laoshu" },
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3077,
    ['desc'] = "这里是五行洞的入口。四面黑沉沉的，巨石削凿成的墙壁上镶嵌了几颗鹅蛋大小的珠子，放出蒙蒙的黄光。就是这样，也只能照射到几丈远的地方。地上湿漉漉的，脚边不时会踢到断裂的枯骨，发出的脆响声在甬道内回响，使你从心底里冒出一股凌凌的寒意。四周歧路重重，迷茫难辨。你不知道该往哪里迈步。",
    ['exits'] = { { "south", "north" } },
    ['links'] = {
      ['north'] = 3076,
      ['south'] = 3083
    },
    ['name'] = "五行洞入口",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3078,
    ['desc'] = "这是五行洞。这里地面相对比较干燥些，四壁由宽厚的木板严严实实的地封了起来，叩上去发出沉闷的笃笃声，看来不是实心的就是有几尺厚，没有斧凿等利器休想劈开它们。不过你还是想下手试一试，希望能从这里打开缺口。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {},
    ['name'] = "五行洞",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3079,
    ['desc'] = "这是五行洞。一进这里，你就陷在齐腰深的水里，脚底是厚厚的淤泥，一踩上去就松松地散开，还带出一大串气泡冒出水面。最可怖的是水面上不时飘过来一两具浸得发肿的浮尸，几只老鼠在上面爬上爬下，把尸体咬得面木全非。四壁用粗糙的片岩垒垛而成，一颗颗水珠沿着墙壁滚下来，溅在水中．",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {},
    ['name'] = "五行洞",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3080,
    ['desc'] = "这是五行洞。进来顿觉一股热浪扑面而来，冲得你差点晕了过去。四周一片通红，地面上冒着丝丝白气，脚底剧烈的炙痛使你几乎立脚不住。热风带着隆隆巨响冲击着耳鼓，令你觉得置身洪炉之中，全身的水分都在被一滴滴地烤干。墙角上几具枯柴般的干尸就证明了这一点。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {},
    ['name'] = "五行洞",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3081,
    ['desc'] = "这是五行洞。四周一片亮晶晶的，定睛细看，却是无数锋利的刀尖从墙上，地上，顶上，四面八方向你伸过来，稍不留神就会自己撞到刀尖上去。刀光眩目，更添彻骨寒意。几具血淋淋的断肢残骸挂在刀尖上，看来已经有些时日了。墙壁黑乎乎的，似是钢铁铸成。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {},
    ['name'] = "五行洞",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3082,
    ['desc'] = "这是五行洞。地面是泥洼地，踩上去凹凸不平。四壁也都是土墙筑成，摸上去相当干燥，时而还会掉下一大块灰土来。从墙角还能看到一些老鼠洞。地面有时会隆起一长条，似乎有什么东西从土下钻了过去。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {},
    ['name'] = "五行洞",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3083,
    ['desc'] = "这是一个阴暗潮湿的地道，四壁用粗糙的片岩垒垛而成，一颗颗水珠沿着墙壁滚下来，溅在地上。也许是因为长时间无人通行的缘故，整个地道弥漫着一股腐尸般的恶臭。旁边一面墙(wall)上的青苔似乎有点剥落。",
    ['exits'] = { { "up" }, { "up", "down" } },
    ['links'] = {
      ['tui wall;down'] = 3084,
      ['up'] = 1675
    },
    ['name'] = "暗道",
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3084,
    ['links'] = {
      ['up'] = 3083
    },
    ['name'] = "秘室",
    ['npcs'] = { "圆真大师", "yuanzhendashi" },
    ['tags'] = { "nojob" },
    ['zone'] = "嵩山少林"
  },
{
    ['room_id'] = 3085,
    ['desc'] = "树上枝密叶茂，树干上长满青苔。树叶上爬着些有毒的昆虫，在阳光照不到的地方蠕动。林间各种各样的鸟儿在欢快地啼鸣。一些生活在树上的动物上蹿下跳忽左忽右地在林子里活动。",
    ['exits'] = { {} },
    ['links'] = {
      ['pa xia'] = 1309
    },
    ['name'] = "树上",
    ['tags'] = { "nojob" },
    ['zone'] = "扬州郊外"
  },
{
    ['room_id'] = 3086,
    ['links'] = {
      ['north'] = 3087,
      ['out'] = 1089
    },
    ['name'] = "密径",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3087,
    ['links'] = {
      ['enter'] = 3088,
      ['kneel cave;enter;use fire;kneel grave;out;west'] = 3089,
      ['south'] = 3086
    },
    ['name'] = "洞前平地",
    ['npcs'] = { "神雕", "shendiao" },
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3088,
    ['links'] = {},
    ['name'] = "大山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3089,
    ['desc'] = "一条里许长的小径，远处有座峭壁，风景甚佳。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3087,
      ['west'] = 3090
    },
    ['name'] = "小径",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3090,
    ['links'] = {
      ['climb up'] = 3091,
      ['east'] = 3089
    },
    ['name'] = "峭壁下",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3091,
    ['desc'] = "你攀在峭壁上稍作休息。抬头一望，估略尚有十余丈方能到达峭壁上的平台，心里不禁筹躇着应否继续往上爬。",
    ['links'] = {
      ['climb down'] = 3090,
      ['climb up'] = 3092
    },
    ['name'] = "峭壁",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3092,
    ['desc'] = "平台大石上「剑冢」两个大字之旁，尚有两行字体较小的石刻(shike)。另有一个由许多石块堆成的大坟(grave)。这坟背向山谷，俯仰空阔，占尽形势，想见堆成此坟的前辈文武全才，抱负非常！",
    ['links'] = {
      ['climb down'] = 3091
    },
    ['name'] = "平台",
    ['tags'] = { "nojob" },
    ['zone'] = "山东泰山"
  },
{
    ['room_id'] = 3093,
    ['desc'] = "你正身处一叶扁舟之内，舟内狭小异常，最多也就能载二、三个人。你双手扳桨，慢慢地溯溪上行。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 2794
    },
    ['name'] = "小舟",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 3094,
    ['desc'] = "你正身处一叶扁舟之内，舟内狭小异常，最多也就能载二、三个人。你双手扳桨，慢慢地顺溪而下。",
    ['exits'] = { { "out" }, {} },
    ['links'] = {
      ['out'] = 2647
    },
    ['name'] = "小舟",
    ['tags'] = { "nojob" },
    ['zone'] = "绝情谷"
  },
{
    ['room_id'] = 3095,
    ['desc'] = "这是峨嵋山金顶华藏庵外的一片小树林。林中没有路，但地上依稀有些足迹，似乎刚有人走过。北面有一扇小窗。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['jump window'] = 366,
      ['south'] = 3096
    },
    ['name'] = "小树林",
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 3096,
    ['desc'] = "这是峨嵋山金顶华藏庵外的一片小树林。林中没有路，但地上依稀有些足迹，似乎刚有人走过。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3095,
      ['south'] = 3097
    },
    ['name'] = "小树林",
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 3097,
    ['desc'] = "这是峨嵋山金顶华藏庵外的一片小树林。林中没有路，但地上依稀有些足迹，似乎刚有人走过。",
    ['exits'] = { { "north", "southeast" } },
    ['links'] = {
      ['north'] = 3096,
      ['southeast'] = 3098
    },
    ['name'] = "小树林",
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 3098,
    ['desc'] = "这是峨嵋山金顶华藏庵外的一片小树林。北边是峨嵋派女弟子们的寝宫的窗户，窗下好像蹲着一个人。",
    ['exits'] = { { "north", "northwest" } },
    ['links'] = {
      ['northwest'] = 3097
    },
    ['name'] = "小树林",
    ['npcs'] = { "宋青书", "songqingshu" },
    ['tags'] = { "nojob" },
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 3099,
    ['links'] = {
      ['open door;north'] = 370
    },
    ['name'] = "华藏庵休息室",
    ['zone'] = "四川峨嵋"
  },
{
    ['room_id'] = 3100,
    ['links'] = {
      ['up'] = 1849
    },
    ['name'] = "木筏上",
    ['tags'] = { "nojob" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3101,
    ['links'] = {
      ['out2750'] = 2750,
      ['out2751'] = 2751
    },
    ['name'] = "小船",
    ['tags'] = { "nojob" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 3102,
    ['links'] = {
      ['down'] = 1454
    },
    ['name'] = "灵山",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3103,
    ['links'] = {
      ['out2782'] = 2782,
      ['out2783'] = 2783
    },
    ['name'] = "大竹篓",
    ['tags'] = { "nojob" },
    ['zone'] = "黑木崖"
  },
{
    ['room_id'] = 3104,
    ['items'] = { "桃子", "taozi" },
    ['links'] = {
      ['fly bank'] = 1742
    },
    ['name'] = "试剑亭",
    ['npcs'] = { "桃树", "taoshu" },
    ['tags'] = { "nojob" },
    ['zone'] = "东海桃花岛"
  },
{
    ['room_id'] = 3105,
    ['desc'] = "这是北极附近的一个大岛屿，周围一片青绿草地，岛屿西部都是尖石嶙峋的山峰，奇形怪样，莫可名状。岛东却是一片望不到尽头的平野，乃火山灰倾入大海而成。此处虽处北极，但火山万年不灭，岛上气侯便和长白山、黑龙江一带相似。岛的西部有一山顶有一山顶正在帽出黑烟。南部有几块浮冰(fubing)正向南漂流。往北便是一片片大绿野。",
    ['exits'] = { { "north", "west", "east" }, { "north", "west", "east", "enter" } },
    ['links'] = {
      ['east'] = 3108,
      ['jump fubing'] = 3120,
      ['north'] = 3109,
      ['west'] = 3106,
      ['yell chuan;enter'] = 3033
    },
    ['name'] = "冰火岛",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3106,
    ['desc'] = "这是冰火岛西部的山峰地带，奇形怪状的山峰随处可见，且遍地燧石。此处大概是火山溶岩喷发后，凝结而成，因而形状如此诡异．再往前走就是一座正冒着烟的火山了。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3105,
      ['west'] = 3107
    },
    ['name'] = "冰火岛",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3107,
    ['links'] = {
      ['east'] = 3106
    },
    ['name'] = "火山脚下 ",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3108,
    ['desc'] = "这是岛屿东部的一个大平原，远处高山玄冰白雪，平野上却极目青绿，苍松翠柏，高大异常，更有诸般奇花异树，皆为中土所无。平野上一群梅花鹿正幽闲的吃草，毫不惧人。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 3105
    },
    ['name'] = "冰火岛",
    ['npcs'] = { "梅花鹿", "meihualu" },
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3109,
    ['desc'] = "这里是岛上的一大片树林，除了低丘高树之外，尽是青草奇花。草丛之中，偶而惊起一些叫不出名目的大鸟小兽，看来也皆无害于人。西北角上有一座石山，山脚下露出一个石洞。",
    ['exits'] = { { "south", "east", "northwest" } },
    ['links'] = {
      ['east'] = 3110,
      ['northwest'] = 3116,
      ['south'] = 3105
    },
    ['name'] = "冰火岛",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3110,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 3111,
      ['west'] = 3109
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3111,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木(tree)簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "north", "south", "northeast", "northwest" } },
    ['links'] = {
      ['north'] = 3112,
      ['northeast'] = 3114,
      ['northwest'] = 3113,
      ['south'] = 3110
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3112,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木(tree)簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3114,
      ['north'] = 3115,
      ['south'] = 3111,
      ['west'] = 3113
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3113,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木(tree)簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "east", "northeast", "southeast" } },
    ['links'] = {
      ['east'] = 3112,
      ['southeast'] = 3111
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3114,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木(tree)簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "west", "northwest", "southwest" } },
    ['links'] = {
      ['northwest'] = 3115,
      ['southwest'] = 3111,
      ['west'] = 3112
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3115,
    ['desc'] = "这是一片厚厚的丛林。几十丈高的古木(tree)簇在一块，密实的枝叶象一蓬蓬巨伞般伸向天空，把阳光遮得丝毫也无。由于丛林厉时年代很久，又罕有人至，所以动植物种类很多，飞禽走兽应有尽有。偶尔会有吃肉兽出来伤人。你一走进这这觉得阴阴森林的，你的感觉告诉你，要尽快离开这里，不能有丝毫停留",
    ['exits'] = { { "south", "southwest", "southeast" } },
    ['links'] = {
      ['south'] = 3112,
      ['southeast'] = 3114,
      ['southwest'] = 3113
    },
    ['name'] = "丛林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3116,
    ['desc'] = "这是岛上火山熔岩喷发自然形成的一个石峰，山脚处有一个石洞，看起来像一个不错的栖身之所，只是空气中似乎有一股异味。",
    ['exits'] = { { "southeast", "enter" } },
    ['links'] = {
      ['enter'] = 3117,
      ['southeast'] = 3109
    },
    ['name'] = "冰火岛",
    ['npcs'] = { "白熊", "baixiong" },
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3117,
    ['desc'] = "此处为一熊洞，洞内极是宽敞，有八九丈深，中间透入一线天光，宛似天窗一般。此洞以前有几条白熊在此居处，但后来张翠山夫妇杀熊而住在此处，故此陶碗、土灶、石床、粗具等一应俱全。",
    ['exits'] = { { "east", "out", "west" } },
    ['links'] = {
      ['east'] = 3119,
      ['out'] = 3116,
      ['west'] = 3118
    },
    ['name'] = "石洞",
    ['npcs'] = { "明教护教法王", "金毛狮王", "谢逊", "xiexun" },
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3118,
    ['desc'] = "此处为一小山洞，洞中凌乱的摆放着一些物品。这里有一张石床，床上铺着一张熊皮。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 3117
    },
    ['name'] = "石洞",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3119,
    ['desc'] = "这是谢逊用来储存食物和饮水的地方，地上放着几块熊肉，周围堆了许多冰块，角落里是一个石头做的大缸,你可以喝水(drink)。",
    ['exits'] = { { "west" } },
    ['items'] = { "熊肉", "xiongrou" },
    ['links'] = {
      ['west'] = 3117
    },
    ['name'] = "石洞",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3120,
    ['links'] = {
      ['jump bingshan'] = 3121,
      ['jump island'] = 3105
    },
    ['name'] = "小冰块",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3121,
    ['desc'] = "这是一块很大浮动冰山，是由万年玄冰组成。由于前面的冰山(bingshan)受到火山之热，不断的熔化，而产生吸力，把许多浮冰(fubing)不断的吸进，所以冰山是不断的靠近火山。",
    ['links'] = {
      ['jump bingshan'] = 3122,
      ['jump fubing'] = 3120
    },
    ['name'] = "冰山",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3122,
    ['desc'] = "大冰山在日光的照射下发出刺眼的光芒，显得十分奇丽，这里到处都是冰雪，冰山颇大，如陆地上之山丘，一眼望去，横百余丈，纵长几十丈，冰山上滑不留步，这时你看见前面一小浮冰(fubing)正在向北飘流。",
    ['links'] = {
      ['jump fubing'] = 3121
    },
    ['name'] = "冰山",
    ['tags'] = { "nojob" },
    ['zone'] = "海外冰火岛"
  },
{
    ['room_id'] = 3123,
    ['desc'] = "这里是全岛的最南方，一个桅强高耸的港湾，看起来是经由人工建造。由于海水慎深，可容许大型的船只停泊于此。此港港湾是各海上帮派停船歇息的最佳场所。",
    ['exits'] = { { "east", "northeast", "west", "northup" }, { "east", "northeast", "west", "northup", "enter" } },
    ['links'] = {
      ['east'] = 3125,
      ['northeast'] = 3126,
      ['northup'] = 3130,
      ['west'] = 3124
    },
    ['name'] = "港湾",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3124,
    ['links'] = {
      ['east'] = 3123
    },
    ['name'] = "沙岸",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3125,
    ['desc'] = "王盘山是个小岛，山石树木亦无可观之处。蔚蓝的天空上海鸥回旋，有如白沫浮涛。凝立岸边，只觉阵阵海风迎面吹来，不禁有栗栗之感。西首是港湾，前面不远处是海边。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 3126,
      ['west'] = 3123
    },
    ['name'] = "岸边",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3126,
    ['desc'] = "处处都是尖锐的大石块。海浪一波波的打在岩石上，形成朵朵浪花。你只见到茫茫大海，似乎无边无际。套句庄子的话“天下之水，莫大于海，万川归之，不知何时止而不溢”。",
    ['exits'] = { { "north", "south", "northeast", "southwest" } },
    ['links'] = {
      ['north'] = 3128,
      ['northeast'] = 3127,
      ['south'] = 3125,
      ['southwest'] = 3123
    },
    ['name'] = "海边",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3127,
    ['links'] = {
      ['southwest'] = 3126,
      ['west'] = 3128
    },
    ['name'] = "岩石沙洲",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3128,
    ['desc'] = "岛上的小树林。仰头，只见上方是一片浓密的树荫，不见天日。低头，脚下是杂乱的野草。因为岛上少有人烟，树林中的野生动物都不怎么怕人。",
    ['exits'] = { { "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3127,
      ['south'] = 3126,
      ['west'] = 3129
    },
    ['name'] = "树林",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3129,
    ['links'] = {
      ['east'] = 3128,
      ['enter'] = 3134,
      ['northup'] = 3131,
      ['southup'] = 3130,
      ['westup'] = 3133
    },
    ['name'] = "山谷草坪",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3130,
    ['links'] = {
      ['northdown'] = 3129,
      ['southdown'] = 3123
    },
    ['name'] = "王盘山",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3131,
    ['links'] = {
      ['southdown'] = 3129,
      ['west'] = 3132
    },
    ['name'] = "山岭",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3132,
    ['desc'] = "光秃秃的一个小山丘。这里海风太强，加上土壤贫瘠，没有植物能在这种环境下生长。眼前有数块大石(dashi)挡路，看来这里已经是岛屿的最西边了。",
    ['exits'] = { { "east" }, { "east", "northdown" } },
    ['links'] = {
      ['east'] = 3131,
      ['push dashi;northdown'] = 3135
    },
    ['name'] = "山丘",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3133,
    ['links'] = {
      ['eastdown'] = 3129
    },
    ['name'] = "淡水湖",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3134,
    ['desc'] = "洞内什么也没有。因为光线不足，颇为阴暗。山洞中间有一个较大的石头，上面看得出又被人磨平过的痕迹。可能是有人把山洞当成存放物品的地点。石头大概是被用来当成一个天然石桌吧。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 3129
    },
    ['name'] = "山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3135,
    ['links'] = {
      ['yell chuan;enter'] = 3032
    },
    ['name'] = "小港湾",
    ['tags'] = { "nojob" },
    ['zone'] = "海外"
  },
{
    ['room_id'] = 3136,
    ['desc'] = "这是酒馆碗橱之後的一座秘室，只有五六尺见方，里面放了一座铁床，一只大铁箱，但却丝毫不现得局促，空气也十分清新，闻不到一点霉味。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1278
    },
    ['name'] = "秘室",
    ['npcs'] = { "曲灵风", "qulingfeng", "桃花岛第二代弟子" },
    ['tags'] = { "nojob" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 3137,
    ['desc'] = "这是一个黑黝黝的山洞, 越往里面越是窄隘。",
    ['exits'] = { { "front", "back" } },
    ['links'] = {
      ['back'] = 3143,
      ['front'] = 3138
    },
    ['name'] = "山洞",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3138,
    ['exits'] = { { "south", "north", "east", "west", "enter" } },
    ['links'] = {
      ['east'] = 3139,
      ['enter'] = 3137,
      ['north'] = 3140,
      ['south'] = 3141,
      ['west'] = 3142
    },
    ['name'] = "翠谷",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3139,
    ['links'] = {
      ['west'] = 3138
    },
    ['name'] = "高山",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3140,
    ['desc'] = "这是一间小茅屋，家具简陋, 有一个泥土做的盆子和枯草做成的床。屋外还有一个土灶, 里面的灰都已经凝实了。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 3138
    },
    ['name'] = "茅屋",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3141,
    ['links'] = {
      ['climb wall'] = 538,
      ['north'] = 3138
    },
    ['name'] = "长岭",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3142,
    ['desc'] = "只见峭壁上有一道大瀑布冲击而下，料想是雪融而成，阳光照射下犹如一条大玉龙，极是壮丽。瀑布泻在一座清澈碧绿的深潭之中，潭水却也不见满，当是另有泄水的去路。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 3138
    },
    ['name'] = "瀑布",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3143,
    ['links'] = {
      ['search'] = 3137
    },
    ['name'] = "平台",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3144,
    ['links'] = {
      ['down'] = 491,
      ['southeast'] = 3145,
      ['west'] = 3148
    },
    ['name'] = "昆仑山区",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3145,
    ['desc'] = "小路异常难行。时而盘上高山，时而跨过深谷。一路上人烟稀少，只有一些被你惊起的飞禽走兽。",
    ['exits'] = { { "southeast", "northwest" } },
    ['links'] = {
      ['northwest'] = 3144,
      ['southeast'] = 3146
    },
    ['name'] = "崎岖小路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3146,
    ['desc'] = "小路异常难行。时而盘上高山，时而跨过深谷。一路上人烟稀少，只有一些被你惊起的飞禽走兽。",
    ['exits'] = { { "southeast", "northwest" } },
    ['links'] = {
      ['northwest'] = 3145,
      ['southeast'] = 3147
    },
    ['name'] = "崎岖小路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3147,
    ['desc'] = "小路异常难行。时而盘上高山，时而跨过深谷。一路上人烟稀少，只有一些被你惊起的飞禽走兽。",
    ['exits'] = { { "northwest" } },
    ['links'] = {
      ['northwest'] = 3146
    },
    ['name'] = "崎岖小路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3148,
    ['links'] = {
      ['east'] = 3144,
      ['westup'] = 3149
    },
    ['name'] = "玉女峰底",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3149,
    ['desc'] = "冰雪世界。这里根本就没有路。你勉强扳住一些突出来的冰块，试着找出一条路来。往下一看，不由得头晕目眩，你赶紧闭上眼睛，生怕一个不慎，摔得粉身碎骨。",
    ['exits'] = { { "eastdown", "southup" } },
    ['links'] = {
      ['eastdown'] = 3148,
      ['southup'] = 3150
    },
    ['name'] = "玉女峰",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3150,
    ['desc'] = "冰雪世界。这里根本就没有路。你勉强扳住一些突出来的冰块，试着找出一条路来。往下一看，不由得头晕目眩，你赶紧闭上眼睛，生怕一个不慎，摔得粉身碎骨。西面隐隐有一片火红透过冰层。",
    ['exits'] = { { "northdown", "southup" } },
    ['links'] = {
      ['northdown'] = 3149,
      ['southup'] = 3151
    },
    ['name'] = "玉女峰",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3151,
    ['desc'] = "冰雪世界。这里根本就没有路。你勉强扳住一些突出来的冰块，试着找出一条路来。往下一看，不由得头晕目眩，你赶紧闭上眼睛，生怕一个不慎，摔得粉身碎骨。",
    ['exits'] = { { "westup", "northdown" } },
    ['links'] = {
      ['northdown'] = 3150,
      ['westup'] = 3152
    },
    ['name'] = "玉女峰",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3152,
    ['desc'] = "冰雪世界。这里根本就没有路。你勉强扳住一些突出来的冰块，试着找出一条路来。往下一看，不由得头晕目眩，你赶紧闭上眼睛，生怕一个不慎，摔得粉身碎骨。",
    ['exits'] = { { "westup", "eastdown" } },
    ['links'] = {
      ['eastdown'] = 3151,
      ['westup'] = 3153
    },
    ['name'] = "玉女峰",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3153,
    ['desc'] = "这里靠近玉女峰顶。虽说是冰雪遍地，你并不觉得太冷。四周冰缝中长着一些洁白的雪莲。",
    ['exits'] = { { "eastdown", "northup" } },
    ['links'] = {
      ['eastdown'] = 3152,
      ['northup'] = 3154
    },
    ['name'] = "玉女峰",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3154,
    ['links'] = {
      ['east'] = 3158,
      ['north'] = 3160,
      ['southdown'] = 3153,
      ['west'] = 3155
    },
    ['name'] = "玉女峰顶",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3155,
    ['desc'] = "斜斜的一道山脊往西延伸过去。一路上积雪越来越薄，而奇形怪状的残岩碎石却越来越多。其中还有一些竟是色彩斑斓，不知是从何而来。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3154,
      ['west'] = 3156
    },
    ['name'] = "碎石路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3156,
    ['desc'] = "斜斜的一道山脊往西延伸过去。一路上积雪越来越薄，而奇形怪状的残岩碎石却越来越多。其中还有一些竟是色彩斑斓，不知是从何而来。",
    ['exits'] = { { "east", "west" } },
    ['links'] = {
      ['east'] = 3155,
      ['west'] = 3157
    },
    ['name'] = "碎石路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3157,
    ['links'] = {
      ['east'] = 3156
    },
    ['name'] = "女娲补天处",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3158,
    ['links'] = {
      ['enter'] = 3159,
      ['west'] = 3154
    },
    ['name'] = "杏林外",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3159,
    ['links'] = {
      ['out'] = 3158
    },
    ['name'] = "杏林",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3160,
    ['links'] = {
      ['east'] = 3162,
      ['north'] = 3161,
      ['south'] = 3154,
      ['west'] = 3163
    },
    ['name'] = "篱笆小院",
    ['npcs'] = { "大隋皇族", "西西公主", "xixigongzhu" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3161,
    ['desc'] = "刚入正厅，便觉一缕砭人肌体的冷香迎面袭来。正厅虽大，却只有几只椅子和一张茶几，一色均是竹制，配上淡青色云石地砖，给人一种冷冷的感觉。西首的墙上挂  着一幅水墨画房中央一盏香炉，其香幽韵而无烟，闻之令人心骨皆清。",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 3160
    },
    ['name'] = "议事厅",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3162,
    ['desc'] = "这是修炼的地方。靠南墙摆着一个书架。书架上书并不多，无非是一些修生养性的法门。",
    ['exits'] = { { "west" } },
    ['links'] = {
      ['west'] = 3160
    },
    ['name'] = "练功房",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3163,
    ['desc'] = "懒懒的阳光透过窗棂，有意无意地洒落满室，再有红蕊细枝点缀几处，整间厢房便似沐浴在晌午的光霭花气中，处处浮溢着一种恬静的感觉。屋角有一张小床，两边墙上各有一排铜钉，在阳光下泛着柔和的金色。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 3160
    },
    ['name'] = "休息室",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3164,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['esc'] = 2348,
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 2348,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3165,
      ['southwest'] = 3164,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3165,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3165,
      ['north'] = 3164,
      ['northeast'] = 3165,
      ['northwest'] = 3164,
      ['south'] = 3165,
      ['southeast'] = 3165,
      ['southwest'] = 3165,
      ['west'] = 3166
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3166,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3165,
      ['north'] = 3166,
      ['northeast'] = 3166,
      ['northwest'] = 3164,
      ['south'] = 3167,
      ['southeast'] = 3166,
      ['southwest'] = 3164,
      ['west'] = 3166
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3167,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3168,
      ['northeast'] = 3167,
      ['northwest'] = 3167,
      ['south'] = 3166,
      ['southeast'] = 3167,
      ['southwest'] = 3167,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3168,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3168,
      ['north'] = 3168,
      ['northeast'] = 3169,
      ['northwest'] = 3168,
      ['south'] = 3167,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3168
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3169,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3168,
      ['west'] = 3170
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3170,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3169,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3171,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3171,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3172,
      ['northeast'] = 3170,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3172,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northwest'] = 3172,
      ['say 青衫磊落险峰行;northeast'] = 3173,
      ['south'] = 3171,
      ['southeast'] = 3172,
      ['southwest'] = 3172,
      ['west'] = 3172
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3173,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3172,
      ['southeast'] = 3164,
      ['southwest'] = 3174,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3174,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northeast'] = 3173,
      ['northwest'] = 3175,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3175,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3176,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3174,
      ['southwest'] = 3164,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3176,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3177,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3175
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3177,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3176,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3178
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3178,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3177,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3179,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3179,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3180,
      ['northeast'] = 3178,
      ['northwest'] = 3164,
      ['south'] = 3164,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3164
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3180,
    ['desc'] = "这里是云南大理境内的无量山区。地形崎岖，荆棘丛生。根本没有道路，只有一些猎人和采药人走出来的小径。雾气大，林子黑，容易迷路。而且经常有瘴气发生，毒性很大，一中毒就没救了。不少人走进来就再也没出去，你还是小心为好。可是，你刚进来就发现不大认得清方向了！",
    ['exits'] = { { "north", "south", "east", "west", "northeast", "southeast", "northwest", "southwest" } },
    ['links'] = {
      ['east'] = 3164,
      ['north'] = 3164,
      ['northeast'] = 3164,
      ['northwest'] = 3164,
      ['south'] = 3179,
      ['southeast'] = 3164,
      ['southwest'] = 3164,
      ['west'] = 3181
    },
    ['name'] = "无量山区",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3181,
    ['esc'] = 3164,
    ['links'] = {
      ['east'] = 3180,
      ['north'] = 3164,
      ['south'] = 3164,
      ['westup'] = 3182
    },
    ['name'] = "无量山",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3182,
    ['links'] = {
      ['north'] = 3183
    },
    ['name'] = "剑湖宫广场",
    ['npcs'] = { "干光豪", "ganguanghao", "葛光佩", "geguangpei" },
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3183,
    ['links'] = {
      ['south'] = 3182
    },
    ['name'] = "剑湖宫斗剑厅",
    ['tags'] = { "nojob" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3184,
    ['links'] = {
      ['climb up'] = 906,
      ['enter'] = 3185
    },
    ['name'] = "绝壁",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 3185,
    ['desc'] = "这是山腹内的一条裂缝所形成的狭窄的甬道。十几丈远处，甬道渐高，可挺起身来行走。甬道尽头转向右边，使人无法预知甬道后是什么。",
    ['exits'] = { { "out", "right" } },
    ['links'] = {
      ['out'] = 3184,
      ['right'] = 3187
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 3186,
    ['items'] = { "金蛇锥", "jinshezhui" },
    ['links'] = {
      ['out'] = 3185
    },
    ['name'] = "山洞石室",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 3187,
    ['desc'] = "这是甬道后方。两三丈远处，地势豁然空阔，出现一个洞穴，便如是座石室。",
    ['exits'] = { { "enter", "left" } },
    ['links'] = {
      ['enter'] = 3186,
      ['left'] = 3185
    },
    ['name'] = "甬道",
    ['tags'] = { "nojob" },
    ['zone'] = "华山"
  },
{
    ['room_id'] = 3188,
    ['desc'] = "这是山间民居前的一座小院子，北面有一个小屋，而院中有一个老人正在打扫。",
    ['esc'] = 2920,
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['hit ping si;north'] = 3189,
      ['south'] = 2920
    },
    ['name'] = "小院子",
    ['npcs'] = { "胡家山庄大管家", "平阿四", "pingsi" },
    ['tags'] = { "nojob" },
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3189,
    ['links'] = {
      ['north'] = 3190,
      ['south'] = 3188
    },
    ['name'] = "小茅屋",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3190,
    ['desc'] = "这是胡家的后院，虽然不大，但是收拾得颇为整齐利落，看来是有人常用心打扫的缘故。东面隐隐的传来打斗声，西面静一些。而北面望过去是一条铺满碎石子的小路，隐隐飘来阵阵饭香。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3192,
      ['north'] = 3193,
      ['south'] = 3189,
      ['west'] = 3191
    },
    ['name'] = "后院",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3191,
    ['desc'] = "这里是静修室，屋中有一些胡家弟子在这里打坐练功。南面有一扇小门(men)，里面隐隐传来了鼾声。",
    ['esc'] = 3190,
    ['exits'] = { { "east" }, { "east", "south" }, { "east", "north" }, { "south", "north", "east" } },
    ['items'] = { "木刀", "mudao" },
    ['links'] = {
      ['east'] = 3190,
      ['push men;south'] = 3202
    },
    ['name'] = "静修室",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3192,
    ['links'] = {
      ['east'] = 3196,
      ['north'] = 3195,
      ['south'] = 3194,
      ['west'] = 3190
    },
    ['name'] = "练功室大厅",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3193,
    ['desc'] = "这是一条碎石子铺的小路，西面烟雾缭绕的，墙壁都有些发黑了，看上去有些刺眼，不过里面却飘来阵阵香气，看来是厨房。东面则是一个显得有些荒凉的小院子，似乎没什么东西。时不时有一些胡家的弟子匆匆而过，北面一条小路，通向莽莽雪山。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3198,
      ['north'] = 3199,
      ['south'] = 3190,
      ['west'] = 3197
    },
    ['name'] = "石路",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3194,
    ['links'] = {
      ['north'] = 3192
    },
    ['name'] = "南练功房",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3195,
    ['links'] = {
      ['south'] = 3192
    },
    ['name'] = "北练功房",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3196,
    ['links'] = {
      ['west'] = 3192
    },
    ['name'] = "东练功房",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3197,
    ['desc'] = "炊烟缭绕，蒸汽腾腾，香味扑鼻而来。靠墙有一个灶台，支着一口大锅，里面煮着香喷喷的米粥，旁边的一个火上蒸着白面馒头。一个老仆人聚精会神的整理着厨房里面物什。",
    ['exits'] = { { "east" } },
    ['links'] = {
      ['east'] = 3193
    },
    ['name'] = "厨房",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3198,
    ['links'] = {
      ['west'] = 3193
    },
    ['name'] = "踏雪院",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3199,
    ['desc'] = "这是一条小路，十分的荒凉，南边可以看到胡家山庄的后院，而北面隐约可以看到一座巍峨的雪峰。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3200,
      ['south'] = 3193
    },
    ['name'] = "小路",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3200,
    ['links'] = {
      ['climb'] = 3201,
      ['south'] = 3199
    },
    ['name'] = "雪路",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3201,
    ['links'] = {
      ['down'] = 3198
    },
    ['name'] = "华盖峰",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3202,
    ['desc'] = "这是间整洁的厢房，因门窗常闭着，光线很昏暗。房里别无他物，只有中间放着一张收拾得舒舒服服的大床，看着就让人想睡觉。",
    ['exits'] = { { "north" }, {} },
    ['links'] = {
      ['open door;north'] = 3191
    },
    ['name'] = "休息室",
    ['zone'] = "胡家山庄"
  },
{
    ['room_id'] = 3203,
    ['desc'] = "洞内甬道又黑又窄。走着走着突然开阔起来。只见里面是一间殿堂，四壁供的都是泥塑木雕的佛像。偶然在壁上见到几个汉文，写的是「高昌国国王」，「文泰」，「大唐贞观十三年」等等字样。墙上有一块匾(bian)悬在一座老人的塑像上方。",
    ['esc'] = 2201,
    ['exits'] = { { "enter", "out" }, { "enter" } },
    ['links'] = {
      ['enter'] = 3204,
      ['open door;out'] = 2201
    },
    ['name'] = "高昌迷宫",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3204,
    ['desc'] = "走在黑漆漆的甬道里，你不禁有些发抖。不知道什麽时候才能走到头。",
    ['exits'] = { { "enter", "out" } },
    ['links'] = {
      ['out;out;out;out;out;out;out;out;out;out;out'] = 2201
    },
    ['name'] = "高昌迷宫",
    ['tags'] = { "nojob" },
    ['zone'] = "西域"
  },
{
    ['room_id'] = 3205,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['exits'] = { { "north", "south", "east", "west" }, { "northwest", "southwest", "northeast", "southeast" } },
    ['links'] = {
      ['east'] = 3205,
      ['north'] = 3205,
      ['northeast'] = 3205,
      ['northwest'] = 3205,
      ['south'] = 3205,
      ['southeast'] = 3205,
      ['southwest'] = 3205,
      ['west'] = 3205
    },
    ['name'] = "羊肠小路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3206,
    ['desc'] = "这是松林深处，暗无天日，朦胧中只感觉到左右前后到处都是树影。地上有一两个死人骷髅，发着绿荧荧的磷光。你惊骇之间，一脚踩在钢针般的松针上！",
    ['exits'] = { { "south", "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3206,
      ['north'] = 3206,
      ['south'] = 3206,
      ['west'] = 3206
    },
    ['name'] = "松林",
    ['tags'] = { "nojob" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 3207,
    ['desc'] = "眼前是一条一条羊肠小路，地处越来越偏僻，路径越来越隐秘。",
    ['exits'] = { { "north", "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3205,
      ['north'] = 3205,
      ['south'] = 3205,
      ['west'] = 3205
    },
    ['name'] = "羊肠小路",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3208,
    ['esc'] = 3209,
    ['links'] = {
      ['enter'] = 3209,
      ['north'] = 3205
    },
    ['name'] = "丹凤坪",
    ['npcs'] = { "达尔巴", "darba" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3209,
    ['links'] = {
      ['out'] = 3208
    },
    ['name'] = "丹凤洞",
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3210,
    ['items'] = { "人参果", "renshenguo" },
    ['links'] = {
      ['east'] = 3206,
      ['west'] = 2976
    },
    ['name'] = "松中草地",
    ['npcs'] = { "蟒蛇", "Python" },
    ['tags'] = { "nojob" },
    ['zone'] = "湖北武当山"
  },
{
    ['room_id'] = 3211,
    ['desc'] = "这是一条沿着湖的小路，路西边是一片松树林，东面可以看见琼岛上的白塔。松树林里不时可以看见一只只松鼠跳来跳去。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3213,
      ['south'] = 3028
    },
    ['name'] = "小路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3212,
    ['links'] = {
      ['east'] = 3225,
      ['north'] = 3228,
      ['south'] = 3229,
      ['west'] = 3029
    },
    ['name'] = "承光殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3213,
    ['desc'] = "这是一条沿着湖的小路，路西边是一片松树林，上的白塔。松树林里不时可以看见一只只松鼠跳来跳去。东面隐隐可以看见一个亭子的一角。",
    ['exits'] = { { "south", "east", "northeast" } },
    ['links'] = {
      ['east'] = 3214,
      ['northeast'] = 3215,
      ['south'] = 3211
    },
    ['name'] = "小路",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3214,
    ['links'] = {
      ['west'] = 3213
    },
    ['name'] = "五龙亭",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3215,
    ['desc'] = "这里是一座渡口，专门负责摆渡游客去湖中心的琼岛的。渡口是用结实的木料建造的，还铺上了一层垫子。渡船也是很新的双层游船，坐起来稳稳当当的。两个船家分别坐在船头很船尾，随时准备开船了。",
    ['exits'] = { { "north", "northeast", "southwest" } },
    ['links'] = {
      ['north'] = 3216,
      ['northeast'] = 3217,
      ['southwest'] = 3213
    },
    ['name'] = "渡口",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3216,
    ['links'] = {
      ['east'] = 3217,
      ['south'] = 3215
    },
    ['name'] = "九龙壁",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3217,
    ['links'] = {
      ['northeast'] = 3218,
      ['southwest'] = 3215,
      ['west'] = 3216
    },
    ['name'] = "西天梵境",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3218,
    ['links'] = {
      ['east'] = 3219,
      ['southwest'] = 3217
    },
    ['name'] = "静清斋",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3219,
    ['links'] = {
      ['south'] = 3220,
      ['west'] = 3218
    },
    ['name'] = "后门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3220,
    ['links'] = {
      ['north'] = 3219,
      ['southeast'] = 3221,
      ['southwest'] = 3222
    },
    ['name'] = "画舫斋",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3221,
    ['links'] = {
      ['northwest'] = 3220
    },
    ['name'] = "濠濮间",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3222,
    ['desc'] = "这里是北海的东门，木制的门框被漆成了大红色。虽然经过长期的雨打风吹，颜色却仍旧十分鲜艳。看的出是有人专门维护的。门上没有显著的标志，但门口站着几个卫士在聊天。",
    ['exits'] = { { "south", "northeast" } },
    ['links'] = {
      ['northeast'] = 3220,
      ['south'] = 3223
    },
    ['name'] = "东门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3223,
    ['desc'] = "这是湖边一片小松树林，面积并不大。林中有一条小径蜿蜒曲折向西延伸开去。穿过这片松林就可以看见北海的前大门了。",
    ['exits'] = { { "north", "west" } },
    ['links'] = {
      ['north'] = 3222,
      ['west'] = 3224
    },
    ['name'] = "小树林",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3224,
    ['links'] = {
      ['east'] = 3223,
      ['southwest'] = 3225
    },
    ['name'] = "前门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3225,
    ['links'] = {
      ['north'] = 3226,
      ['northeast'] = 3224,
      ['west'] = 3212
    },
    ['name'] = "昭景门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3226,
    ['links'] = {
      ['north'] = 3227,
      ['south'] = 3225
    },
    ['name'] = "永安石桥",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3227,
    ['links'] = {
      ['northeast'] = 3237,
      ['northup'] = 3235,
      ['south'] = 3226,
      ['west'] = 3230
    },
    ['name'] = "永安寺",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3228,
    ['links'] = {
      ['south'] = 3212
    },
    ['name'] = "敬跻堂",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3229,
    ['links'] = {
      ['north'] = 3212
    },
    ['name'] = "玉瓮亭",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3230,
    ['links'] = {
      ['east'] = 3227,
      ['northup'] = 3231
    },
    ['name'] = "悦心殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3231,
    ['links'] = {
      ['northdown'] = 3232,
      ['southdown'] = 3230
    },
    ['name'] = "庆宵楼",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3232,
    ['links'] = {
      ['northeast'] = 3233,
      ['southup'] = 3231
    },
    ['name'] = "阅古楼",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3233,
    ['links'] = {
      ['northeast'] = 3234,
      ['southeast'] = 3236,
      ['southup'] = 3235,
      ['southwest'] = 3232
    },
    ['name'] = "漪澜堂",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3234,
    ['desc'] = "这里是一座渡口，专门负责摆渡游客离开琼岛去湖北面的。渡口是用结实的木料建造的，还铺上了一层垫子。渡船也是很新的双层游船，坐起来稳稳当当的。两个船家分别坐在船头很船尾，随时准备开船了。",
    ['exits'] = { { "southwest" } },
    ['links'] = {
      ['southwest'] = 3233
    },
    ['name'] = "渡口",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3235,
    ['links'] = {
      ['northdown'] = 3233,
      ['southdown'] = 3227
    },
    ['name'] = "琼岛白塔",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3236,
    ['links'] = {
      ['northwest'] = 3233,
      ['southup'] = 3237
    },
    ['name'] = "石桥",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3237,
    ['links'] = {
      ['northdown'] = 3236,
      ['southwest'] = 3227
    },
    ['name'] = "智珠殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3238,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 20
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 3239,
    ['desc'] = "这是一间很大的客房，窗外是一片青竹林，靠窗子放了十几张竹床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 325
    },
    ['name'] = "睡房",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "云南大理"
  },
{
    ['room_id'] = 3240,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 957
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "扬州"
  },
{
    ['room_id'] = 3241,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1258
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "杭州"
  },
{
    ['room_id'] = 3242,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1391
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "祈连山"
  },
{
    ['room_id'] = 3243,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 1614
    },
    ['name'] = "客店二楼",
    ['tags'] = { "nojob", "safe" },
    ['zone'] = "西夏"
  },
{
    ['room_id'] = 3244,
    ['desc'] = "你攀在悬崖上，悬崖四面都是险岩怪石，越往上就越难攀，四面光溜溜的崖陡如壁，寸草不生。望下一瞧，只吓得魂飞魄散。原来上来时一步步的硬挺，想从原路下去时，本来的落脚之点已给凸出的岩石挡住，再也摸索不到，若是涌身向下一跳，势必碰在山石上撞死。几只巨大的黑雕盘旋在空中。",
    ['exits'] = { {} },
    ['links'] = {
      ['climb down'] = 3003,
      ['climb up'] = 1422
    },
    ['name'] = "悬崖",
    ['zone'] = "终南山"
  },
{
    ['room_id'] = 3245,
    ['links'] = {
      ['north'] = 3246
    },
    ['name'] = "鬼门关"
  },
{
    ['room_id'] = 3246,
    ['links'] = {
      ['north'] = 3247,
      ['south'] = 3245
    },
    ['name'] = "奈河桥"
  },
{
    ['room_id'] = 3247,
    ['links'] = {
      ['south'] = 3246
    },
    ['name'] = "阴曹地府"
  },
{
    ['room_id'] = 3248,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第一殿"
  },
{
    ['room_id'] = 3249,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第二殿"
  },
{
    ['room_id'] = 3250,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第三殿"
  },
{
    ['room_id'] = 3251,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第四殿"
  },
{
    ['room_id'] = 3252,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第五殿"
  },
{
    ['room_id'] = 3253,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第六殿"
  },
{
    ['room_id'] = 3254,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第七殿"
  },
{
    ['room_id'] = 3255,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第八殿"
  },
{
    ['room_id'] = 3256,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第九殿"
  },
{
    ['room_id'] = 3257,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "阴司第十殿"
  },
{
    ['room_id'] = 3258,
    ['links'] = {
      ['west'] = 1854
    },
    ['name'] = "忘忧山谷",
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 3259,
    ['links'] = {
      ['north'] = 3260,
      ['southwest'] = 2329
    },
    ['name'] = "昭德门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3260,
    ['links'] = {
      ['east'] = 3261,
      ['south'] = 3259,
      ['west'] = 3293
    },
    ['name'] = "左翼门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3261,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 3283,
      ['south'] = 3262,
      ['west'] = 3260
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3262,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3261,
      ['south'] = 3263
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3263,
    ['links'] = {
      ['north'] = 3262,
      ['south'] = 3264
    },
    ['name'] = "文渊阁",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3264,
    ['links'] = {
      ['north'] = 3263,
      ['south'] = 3265
    },
    ['name'] = "主敬殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3265,
    ['links'] = {
      ['east'] = 3266,
      ['north'] = 3264,
      ['south'] = 3268,
      ['west'] = 3267
    },
    ['name'] = "文华殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3266,
    ['links'] = {
      ['west'] = 3265
    },
    ['name'] = "传心殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3267,
    ['links'] = {
      ['east'] = 3265
    },
    ['name'] = "内阁",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3268,
    ['links'] = {
      ['east'] = 3269,
      ['north'] = 3265,
      ['south'] = 3281,
      ['west'] = 2912
    },
    ['name'] = "文华门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3269,
    ['links'] = {
      ['west'] = 3268
    },
    ['name'] = "东华门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3270,
    ['links'] = {
      ['east'] = 3293,
      ['northwest'] = 3271,
      ['south'] = 2913,
      ['west'] = 3272
    },
    ['name'] = "右翼门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3271,
    ['links'] = {
      ['southeast'] = 3270
    },
    ['name'] = "弘义阁",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3272,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 3270,
      ['north'] = 3302,
      ['south'] = 3273
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3273,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3272,
      ['south'] = 3274
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3274,
    ['links'] = {
      ['north'] = 3273,
      ['south'] = 3275
    },
    ['name'] = "敬思殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3275,
    ['links'] = {
      ['north'] = 3274,
      ['south'] = 3276
    },
    ['name'] = "武英殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3276,
    ['links'] = {
      ['east'] = 3277,
      ['north'] = 3275,
      ['south'] = 3279,
      ['west'] = 3278
    },
    ['name'] = "操场",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3277,
    ['links'] = {
      ['west'] = 3276
    },
    ['name'] = "凝道殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3278,
    ['links'] = {
      ['east'] = 3276
    },
    ['name'] = "焕章殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3279,
    ['links'] = {
      ['east'] = 2911,
      ['north'] = 3276,
      ['south'] = 3281,
      ['west'] = 3280
    },
    ['name'] = "武英门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3280,
    ['links'] = {
      ['north'] = 3279
    },
    ['name'] = "灯笼库",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3281,
    ['links'] = {
      ['east'] = 3282,
      ['north'] = 3279
    },
    ['name'] = "红本库",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3282,
    ['links'] = {
      ['west'] = 3281
    },
    ['name'] = "实录库",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3283,
    ['links'] = {
      ['east'] = 3284,
      ['north'] = 3285,
      ['south'] = 3261
    },
    ['name'] = "箭亭",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3284,
    ['links'] = {
      ['west'] = 3283
    },
    ['name'] = "御茶膳房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3285,
    ['links'] = {
      ['east'] = 3368,
      ['north'] = 3286,
      ['south'] = 3283,
      ['west'] = 3287
    },
    ['name'] = "空旷广场",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3286,
    ['links'] = {
      ['south'] = 3285
    },
    ['name'] = "奉先殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3287,
    ['links'] = {
      ['east'] = 3285,
      ['west'] = 3288
    },
    ['name'] = "景运门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3288,
    ['links'] = {
      ['east'] = 3287,
      ['enter'] = 3289,
      ['north'] = 3301,
      ['south'] = 3290,
      ['west'] = 3300
    },
    ['name'] = "小广场",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3289,
    ['desc'] = "清雍正七年(1729)雍正为加强中央集权,和即时调兵遣将,特设军机房.乾隆即位后,改为总理处.三年命名军机处.军机处设军机大臣,军机章京等官职,他们在此值班,听候皇帝召见,共同密商军政要事,协助皇帝处理军政事务./*这是一排小平房,按解绍应为东头是侍卫值宿室,西头是内务大臣办事处,中间是军机处.但我不知怎样安排*/",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 3288
    },
    ['name'] = "军机处",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3290,
    ['links'] = {
      ['north'] = 3288,
      ['south'] = 3291
    },
    ['name'] = "保和殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3291,
    ['links'] = {
      ['east'] = 3298,
      ['north'] = 3290,
      ['south'] = 3292,
      ['west'] = 3295
    },
    ['name'] = "中和殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3292,
    ['links'] = {
      ['north'] = 3291,
      ['south'] = 3293
    },
    ['name'] = "太和殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3293,
    ['links'] = {
      ['east'] = 3260,
      ['north'] = 3292,
      ['northeast'] = 3297,
      ['northwest'] = 3294,
      ['south'] = 2909,
      ['west'] = 3270
    },
    ['name'] = "殿前广场",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3294,
    ['links'] = {
      ['north'] = 3295,
      ['southeast'] = 3293
    },
    ['name'] = "中右门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3295,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。东边的台阶可以通往中和殿.",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 3291,
      ['north'] = 3296,
      ['south'] = 3294
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3296,
    ['links'] = {
      ['northeast'] = 3301,
      ['south'] = 3295
    },
    ['name'] = "后右门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3297,
    ['links'] = {
      ['north'] = 3298,
      ['southwest'] = 3293
    },
    ['name'] = "中左门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3298,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。西边的台阶可以通往中和殿.",
    ['exits'] = { { "north", "south", "west" } },
    ['links'] = {
      ['north'] = 3299,
      ['south'] = 3298,
      ['west'] = 3291
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3299,
    ['links'] = {
      ['northwest'] = 3301,
      ['south'] = 3298
    },
    ['name'] = "后左门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3300,
    ['links'] = {
      ['east'] = 3288,
      ['west'] = 3305
    },
    ['name'] = "隆宗门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3301,
    ['links'] = {
      ['east'] = 3312,
      ['north'] = 3319,
      ['south'] = 3288,
      ['west'] = 3325
    },
    ['name'] = "乾清门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3302,
    ['links'] = {
      ['south'] = 3272,
      ['west'] = 3303
    },
    ['name'] = "造办处",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3303,
    ['links'] = {
      ['east'] = 3302,
      ['north'] = 3304
    },
    ['name'] = "慈宁花园",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3304,
    ['links'] = {
      ['north'] = 3305,
      ['south'] = 3303
    },
    ['name'] = "慈宁门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3305,
    ['links'] = {
      ['east'] = 3300,
      ['north'] = 3311,
      ['south'] = 3304,
      ['west'] = 3306
    },
    ['name'] = "慈宁宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3306,
    ['links'] = {
      ['east'] = 3305,
      ['north'] = 3307
    },
    ['name'] = "寿康宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3307,
    ['desc'] = "",
    ['exits'] = { { "north", "south" } },
    ['links'] = {
      ['north'] = 3308,
      ['south'] = 3306
    },
    ['name'] = "后殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3308,
    ['links'] = {
      ['north'] = 3309,
      ['south'] = 3307
    },
    ['name'] = "寿安宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3309,
    ['links'] = {
      ['north'] = 3310,
      ['south'] = 3308
    },
    ['name'] = "英华殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3310,
    ['desc'] = "这是通向出宫的神武门的通道，一侧是数丈高的围墙，另一侧则是植满花草树木，鸟语花香令人心旷神怡。",
    ['exits'] = { { "south", "east" } },
    ['links'] = {
      ['east'] = 2299,
      ['south'] = 3309
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3311,
    ['links'] = {
      ['south'] = 3305
    },
    ['name'] = "大佛堂",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3312,
    ['links'] = {
      ['east'] = 3313,
      ['west'] = 3301
    },
    ['name'] = "上书房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3313,
    ['links'] = {
      ['north'] = 3314,
      ['west'] = 3312
    },
    ['name'] = "祀孔处",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3314,
    ['links'] = {
      ['north'] = 3315,
      ['south'] = 3313
    },
    ['name'] = "御药房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3315,
    ['links'] = {
      ['east'] = 3343,
      ['north'] = 3316,
      ['south'] = 3314
    },
    ['name'] = "日精门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3316,
    ['links'] = {
      ['north'] = 3317,
      ['south'] = 3315
    },
    ['name'] = "端凝殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3317,
    ['links'] = {
      ['south'] = 3316,
      ['westup'] = 3318
    },
    ['name'] = "御茶房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3318,
    ['links'] = {
      ['eastdown'] = 3317,
      ['north'] = 3327,
      ['south'] = 3319,
      ['westdown'] = 3320
    },
    ['name'] = "乾清宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3319,
    ['links'] = {
      ['north'] = 3318,
      ['south'] = 3301
    },
    ['name'] = "玉石通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3320,
    ['links'] = {
      ['eastup'] = 3318,
      ['south'] = 3321
    },
    ['name'] = "懋勤殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3321,
    ['links'] = {
      ['north'] = 3320,
      ['south'] = 3322
    },
    ['name'] = "批本处",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3322,
    ['links'] = {
      ['north'] = 3321,
      ['south'] = 3323,
      ['west'] = 3326
    },
    ['name'] = "月化门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3323,
    ['links'] = {
      ['north'] = 3322,
      ['south'] = 3324
    },
    ['name'] = "内奏事房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3324,
    ['links'] = {
      ['east'] = 3325,
      ['north'] = 3323
    },
    ['name'] = "南书房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3325,
    ['links'] = {
      ['east'] = 3301,
      ['west'] = 3324
    },
    ['name'] = "敬事房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3326,
    ['links'] = {
      ['east'] = 3322,
      ['north'] = 3365,
      ['southeast'] = 3301,
      ['west'] = 3364
    },
    ['name'] = "内右门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3327,
    ['links'] = {
      ['east'] = 3328,
      ['north'] = 3346,
      ['south'] = 3318,
      ['west'] = 3367
    },
    ['name'] = "交泰殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3328,
    ['links'] = {
      ['east'] = 3329,
      ['west'] = 3327
    },
    ['name'] = "景和门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3329,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3330,
      ['north'] = 3334,
      ['south'] = 3342,
      ['west'] = 3328
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3330,
    ['links'] = {
      ['east'] = 3331,
      ['west'] = 3329
    },
    ['name'] = "承乾宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3331,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3337,
      ['north'] = 3332,
      ['south'] = 3339,
      ['west'] = 3330
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3332,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "south", "west", "east" } },
    ['links'] = {
      ['east'] = 3335,
      ['south'] = 3331,
      ['west'] = 3333
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3333,
    ['links'] = {
      ['east'] = 3332,
      ['west'] = 3334
    },
    ['name'] = "钟粹宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3334,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "west", "south" } },
    ['links'] = {
      ['south'] = 3329,
      ['west'] = 3333
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3335,
    ['links'] = {
      ['north'] = 3336,
      ['west'] = 3332
    },
    ['name'] = "景阳宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3336,
    ['desc'] = "供皇帝大典前静心之处,屋内被值日太监搽抹得一尘不染，光可鉴人。窗前，横陈着一张檀木紫桌，桌上齐齐地堆有一叠书，书旁一杯“碧螺春”香气撩人。桌子东边，一炉“春晓迟”不断向外吐出涩涩的幽香。使人一进屋便思躺倒。桌子西面，矗立着一排书架，书架上堆满了书.",
    ['exits'] = { { "south" } },
    ['links'] = {
      ['south'] = 3335
    },
    ['name'] = "御书房",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3337,
    ['links'] = {
      ['north'] = 3338,
      ['west'] = 3331
    },
    ['name'] = "永和宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3338,
    ['links'] = {
      ['south'] = 3337
    },
    ['name'] = "同顺斋",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3339,
    ['desc'] = "这是宫殿之间的夹道，静静的，偶尔有几个侍卫或太监走过。小鸟停在树枝，叽叽喳喳叫个不停。",
    ['exits'] = { { "north", "east", "west" } },
    ['links'] = {
      ['east'] = 3340,
      ['north'] = 3331,
      ['west'] = 3341
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3340,
    ['links'] = {
      ['west'] = 3339
    },
    ['name'] = "延禧宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3341,
    ['links'] = {
      ['east'] = 3339,
      ['south'] = 3345,
      ['west'] = 3342
    },
    ['name'] = "景仁宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3342,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "north", "south", "east" } },
    ['links'] = {
      ['east'] = 3341,
      ['north'] = 3329,
      ['south'] = 3343
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3343,
    ['links'] = {
      ['east'] = 3344,
      ['north'] = 3342,
      ['southwest'] = 3301,
      ['west'] = 3315
    },
    ['name'] = "内左门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3344,
    ['links'] = {
      ['north'] = 3345,
      ['west'] = 3343
    },
    ['name'] = "斋宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3345,
    ['links'] = {
      ['north'] = 3341,
      ['south'] = 3344
    },
    ['name'] = "诚肃殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3346,
    ['links'] = {
      ['north'] = 3347,
      ['south'] = 3327
    },
    ['name'] = "坤宁宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3347,
    ['links'] = {
      ['east'] = 3334,
      ['north'] = 3348,
      ['south'] = 3346,
      ['west'] = 3352
    },
    ['name'] = "坤宁门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3348,
    ['desc'] = "这个花园面积12000多平方米，但由于园艺大师们的精心构思，安排得主次分明。特色是以参天古柏，嶙峋山石，红墙黄瓦为主调，使得整个花园景色庄严而美丽。在建筑布局上，即是一处庭院设置，又不失其宫廷的气魄。园中的建筑很多是对称的，有的造型、装饰上加些变化。有的虽然造型相同，但由于中间有钦安殿院落及树木竹林相隔，不能同时入眼，所以并不觉得有重复感。",
    ['exits'] = { { "south", "north", "east", "enter", "up" } },
    ['links'] = {
      ['east'] = 3351,
      ['enter'] = 3350,
      ['north'] = 2301,
      ['south'] = 3347,
      ['up'] = 3349
    },
    ['name'] = "御花园",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3349,
    ['links'] = {
      ['down'] = 3348
    },
    ['name'] = "御景亭",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3350,
    ['links'] = {
      ['out'] = 3348
    },
    ['name'] = "钦安殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3351,
    ['links'] = {
      ['west'] = 3348
    },
    ['name'] = "绛雪轩",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3352,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "south", "east", "west" } },
    ['links'] = {
      ['east'] = 3347,
      ['south'] = 3366,
      ['west'] = 3353
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3353,
    ['links'] = {
      ['east'] = 3352,
      ['north'] = 3354,
      ['south'] = 3357,
      ['west'] = 3355
    },
    ['name'] = "储秀宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3354,
    ['links'] = {
      ['south'] = 3353
    },
    ['name'] = "丽景轩",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3355,
    ['links'] = {
      ['east'] = 3353,
      ['north'] = 3356
    },
    ['name'] = "咸福宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3356,
    ['links'] = {
      ['south'] = 3355
    },
    ['name'] = "同道堂",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3357,
    ['links'] = {
      ['north'] = 3353,
      ['south'] = 3358
    },
    ['name'] = "体和殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3358,
    ['links'] = {
      ['east'] = 3366,
      ['north'] = 3357,
      ['west'] = 3359
    },
    ['name'] = "翊坤宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3359,
    ['links'] = {
      ['east'] = 3358,
      ['north'] = 3360,
      ['south'] = 3361
    },
    ['name'] = "长春宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3360,
    ['links'] = {
      ['south'] = 3359
    },
    ['name'] = "怡情书屋",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3361,
    ['links'] = {
      ['north'] = 3359,
      ['south'] = 3362
    },
    ['name'] = "体元殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3362,
    ['links'] = {
      ['east'] = 3363,
      ['north'] = 3361
    },
    ['name'] = "太极殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3363,
    ['links'] = {
      ['east'] = 3365,
      ['south'] = 3364,
      ['west'] = 3362
    },
    ['name'] = "永寿宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3364,
    ['desc'] = "皇帝多在这里居住和进行日常活动。正厅设有宝座，御案。宝座后面有一排书架，藏有历代皇帝有关治国的经验，教训的著述。一些官员在提拔，调动之前常被领到这里觐见皇帝。西间是皇帝批阅奏折，以及同大臣商量国事的地方。",
    ['exits'] = { { "north", "east" } },
    ['links'] = {
      ['east'] = 3326,
      ['north'] = 3363
    },
    ['name'] = "养心殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3365,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "south", "north", "west" } },
    ['links'] = {
      ['north'] = 3366,
      ['south'] = 3326,
      ['west'] = 3363
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3366,
    ['desc'] = "这是一条大青石铺成的宽敞通道,可供宫中车马通过,两侧是数丈高的围墙,令人感到庄严肃穆.",
    ['exits'] = { { "south", "north", "west", "east" } },
    ['links'] = {
      ['east'] = 3367,
      ['north'] = 3352,
      ['south'] = 3365,
      ['west'] = 3358
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3367,
    ['links'] = {
      ['east'] = 3327,
      ['west'] = 3366
    },
    ['name'] = "隆福门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3368,
    ['links'] = {
      ['north'] = 3369,
      ['northwest'] = 3371,
      ['west'] = 3285
    },
    ['name'] = "宁寿门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3369,
    ['links'] = {
      ['north'] = 3370,
      ['south'] = 3368
    },
    ['name'] = "皇极殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3370,
    ['links'] = {
      ['south'] = 3369
    },
    ['name'] = "宁寿宫",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3371,
    ['exits'] = { { "north", "southeast", "northeast" } },
    ['links'] = {
      ['north'] = 2300,
      ['northeast'] = 3372,
      ['southeast'] = 3368
    },
    ['name'] = "宫中小道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3372,
    ['links'] = {
      ['north'] = 3373,
      ['southwest'] = 3371
    },
    ['name'] = "养性门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3373,
    ['links'] = {
      ['north'] = 3374,
      ['south'] = 3372
    },
    ['name'] = "养性殿",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3374,
    ['links'] = {
      ['north'] = 3375,
      ['south'] = 3373,
      ['west'] = 2300
    },
    ['name'] = "乐寿堂",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3375,
    ['links'] = {
      ['north'] = 3376,
      ['south'] = 3374
    },
    ['name'] = "颐和轩",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3376,
    ['links'] = {
      ['north'] = 3377,
      ['south'] = 3375
    },
    ['name'] = "后宫门",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3377,
    ['desc'] = "这是通向出宫的神武门的通道，一侧是数丈高的围墙，另一侧则是植满花草树木，鸟语花香令人心旷神怡。",
    ['exits'] = { { "south", "west" } },
    ['links'] = {
      ['south'] = 3376,
      ['west'] = 2299
    },
    ['name'] = "通道",
    ['tags'] = { "nojob" },
    ['zone'] = "北京"
  },
{
    ['room_id'] = 3378,
    ['links'] = {
      ['out'] = 3247
    },
    ['name'] = "轮回殿",
    ['tags'] = { "nojob" }
  },
{
    ['room_id'] = 3379,
    ['desc'] = "这里是何太冲最宠爱的第五小妾五姑的卧房。刚一进房扑鼻便是一股药气，里面还能闻到一股十分古怪的气息，过了片刻，更觉得这气息忽浓忽淡，甚是奇特。床上躺着一个人，这人面向帐里，喘气甚急，象是扯着风箱。窗子(window)都是紧紧关着。",
    ['exits'] = { { "east" }, {} },
    ['links'] = {
      ['east'] = 2895
    },
    ['name'] = "卧室",
    ['npcs'] = { "五姑", "wugu" },
    ['tags'] = { "nojob" },
    ['zone'] = "昆仑山"
  },
{
    ['room_id'] = 3380,
    ['desc'] = "这是一间很大的客房，陈设十分简陋。靠墙放了十几张小木床，不少客人正和衣而卧，满屋子都是呼呼的打酣声。西边有张床是空的，你蹑手蹑脚地走了过去。",
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 3017
    },
    ['name'] = "客店二楼",
    ['zone'] = "长安"
  },
{
    ['room_id'] = 3381,
    ['desc'] = "你踩在金刚座上，密集金刚的脸庞近在咫尺，对着你默默微笑。",
    ['exits'] = { { "down" } },
    ['links'] = {
      ['down'] = 431
    },
    ['name'] = "金刚座",
    ['tags'] = { "nojob" },
    ['zone'] = "藏边大雪山"
  },
{
    ['room_id'] = 3382,
    ['exits'] = { { "out" } },
    ['links'] = {
      ['out'] = 955
    },
    ['name'] = "武林大会大广场",
    ['tags'] = { "nojob" },
    ['zone'] = ""
  },
{
    ['room_id'] = 3383,
    ['desc'] = "茫茫然一望无际的碧蓝，潮汐汹涌澎湃，这里是海。",
    ['links'] = {
      ['climb up'] = 2344
    },
    ['name'] = "海",
    ['tags'] = { "nojob" },
    ['zone'] = "福建泉州"
  },
{
    ['room_id'] = 3384,
    ['desc'] = "此地是云台峰顶，也是历次华山论剑的所在。放眼四顾，皆是悬崖绝壁，淡淡云雾缭绕身周，虽空间不大，但视野极好，向北可以眺望华山主峰，东峰、中峰、南峰、西峰清晰可见。",
    ['exits'] = { { "southdown" } },
    ['links'] = {
      ['southdown'] = 919
    },
    ['name'] = "峰顶",
    ['zone'] = "华山"
  }
}