-- The two Sentinel packs use fixed membership. C'Thun's Grasp props are only present before his death.
REPLACE INTO `conditions` (`condition_entry`, `type`, `value1`, `comments`) VALUES
(5310024, 18, 5310024, 'Temple of Ahn''Qiraj - C''Thun has not been defeated');

REPLACE INTO `spawn_group` (`Id`, `Name`, `Type`, `MaxCount`, `WorldState`, `Flags`) VALUES
(5310022, 'Temple of Ahn''Qiraj - Anubisath Sentinels (entrance)', 0, 0, 0, 5),
(5310023, 'Temple of Ahn''Qiraj - Anubisath Sentinels (outer platform)', 0, 0, 0, 5),
(5310024, 'Temple of Ahn''Qiraj - Grasp of C''Thun', 1, 0, 5310024, 8);

REPLACE INTO `spawn_group_spawn` (`Id`, `Guid`) VALUES
(5310022, 5310166),
(5310022, 5310167),
(5310022, 5310168),
(5310022, 5310169),
(5310023, 5310170),
(5310023, 5310171),
(5310023, 5310172),
(5310023, 5310173),
(5310024, 5310015),
(5310024, 5310016),
(5310024, 5310017);

-- Stop every static Vekniss Drone from respawning after Fankriss dies.
REPLACE INTO `creature_linking` (`guid`, `master_guid`, `flag`) VALUES
(5310182, 5310458, 1024),
(5310183, 5310458, 1024),
(5310184, 5310458, 1024),
(5310185, 5310458, 1024),
(5310186, 5310458, 1024),
(5310312, 5310458, 1024),
(5310313, 5310458, 1024),
(5310314, 5310458, 1024),
(5310315, 5310458, 1024),
(5310316, 5310458, 1024),
(5310317, 5310458, 1024),
(5310318, 5310458, 1024),
(5310319, 5310458, 1024),
(5310320, 5310458, 1024),
(5310321, 5310458, 1024),
(5310322, 5310458, 1024),
(5310323, 5310458, 1024),
(5310324, 5310458, 1024),
(5310325, 5310458, 1024),
(5310326, 5310458, 1024),
(5310327, 5310458, 1024);

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(25153, 'spell_vekniss_catalyst'),
(26552, 'spell_obsidian_nullify');

-- Champions gain Vengeance when their last escort dies.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1525204 AND `creature_id` = 15252;

-- Brood of Nozdormu reputation for the two C'Thun eye quests.
UPDATE `quest_template` SET `RewRepFaction2` = 910, `RewRepValue2` = 200 WHERE `entry` = 8801;
UPDATE `quest_template` SET `RewRepFaction2` = 910, `RewRepValue2` = 1000 WHERE `entry` = 8802;
