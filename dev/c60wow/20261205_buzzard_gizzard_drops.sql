-- Buzzard Gizzard (7847): use the three requested whole-percent rates.
-- Keep the negative chance values used for quest loot.
UPDATE `creature_loot_template`
SET `ChanceOrQuestChance` = CASE `entry`
    WHEN 2829 THEN -23
    WHEN 2830 THEN -26
    WHEN 2831 THEN -24
END
WHERE `item` = 7847 AND (`entry`, `ChanceOrQuestChance`) IN ((2829, -15), (2830, -5), (2831, -20))
  AND `groupid` = 0 AND `mincountOrRef` = 1 AND `maxcount` = 1 AND `condition_id` = 0;
