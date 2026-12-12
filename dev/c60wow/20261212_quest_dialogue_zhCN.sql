-- Fill missing zhCN progress text for nine quests and the reward text for quest 8904.
SET NAMES utf8;
UPDATE locales_quest
SET RequestItemsText_loc4 = CASE
    WHEN entry = 549 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '$C，除了杵在我面前，你就没别的事可做了吗？我身为高级执行官，还有要紧事要办，可没工夫盯着你那张腐烂的脸！'
    WHEN entry = 8144 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '$N，你感觉到了吗？这枚坠饰还在渴求力量。祖尔格拉布遍地都是巨魔的尸体，每一个倒在你手下的巨魔都让它变得更强大。$B$B把它交给我吧，我来为它做最后一次强化。'
    WHEN entry = 8148 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '$N，莫托尔带来了拉斯塔哈大王的口信。你重创了哈卡莱的军队，王庭上下都对你的战功赞叹不已。$B$B作为奖赏，大王命我为你编上最后一根藤蔓。把你的漩涡之藤交给我吧。'
    WHEN entry = 8748 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '你为守护卡利姆多的生灵所做的一切，我们都看在眼里。把你的徽记之戒交给我吧，我来增强它的力量。'
    WHEN entry = 8749 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '$N，你为我们一族赢得了荣耀。击败卡利姆多的敌人！让他们知道，践踏这片永沐星光的土地要付出怎样的代价！$B$B把你的徽记之戒交给我吧。凭你立下的功劳，我会再为它增添一份力量。'
    WHEN entry = 8750 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '像你这样尽心尽力守护我们这个世界的人，实在少见。$N，你的意志从未动摇，这份坚守理应得到丰厚的回报。$B$B把你的徽记之戒交给我吧，让我加强戒指上的附魔。'
    WHEN entry = 8758 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '你为守护卡利姆多的生灵所做的一切，我们都看在眼里。把你的徽记之戒交给我吧，我来增强它的力量。'
    WHEN entry = 8760 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '像你这样尽心尽力守护我们这个世界的人，实在少见。$N，你的意志从未动摇，这份坚守理应得到丰厚的回报。$B$B把你的徽记之戒交给我吧，让我加强戒指上的附魔。'
    WHEN entry = 8904 AND (RequestItemsText_loc4 IS NULL OR OCTET_LENGTH(RequestItemsText_loc4) = 0) THEN '难道我担心的事真的发生了？连我们那些蠢卫兵也染上了这该死的爱情流感？'
    ELSE RequestItemsText_loc4 END,
    OfferRewardText_loc4 = CASE
    WHEN entry = 8904 AND (OfferRewardText_loc4 IS NULL OR OCTET_LENGTH(OfferRewardText_loc4) = 0) THEN '居然是真的！这怎么可能？究竟是怎么回事？$B$B让我想想……这背后一定有什么缘故。'
    ELSE OfferRewardText_loc4 END
WHERE entry IN (549,8144,8148,8748,8749,8750,8758,8760,8904);
