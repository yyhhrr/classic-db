-- Gluth's AI schedules the encounter, including Berserk after the third Decimate.
UPDATE `creature_template` SET `SpellList` = 0
WHERE `Entry` = 15932 AND `SpellList` = 1593201;

DELETE FROM `creature_spell_list`
WHERE `Id` = 1593201 AND `SpellId` IN (25646, 28371, 28374, 29685, 26662);

-- The timed Devour sweep uses the same range and heal checks as single-target Devour.
DELETE FROM `dbscripts_on_event`
WHERE `id` = 10495 AND ((`command` = 0 AND `dataint` = 12348) OR (`command` = 15 AND `datalong` = 28404));

DELETE FROM `spell_scripts`
WHERE (`Id`, `ScriptName`) IN (
    (28238, 'spell_gluth_zombie_search_heal'),
    (28239, 'spell_gluth_single_target_instakill'),
    (29682, 'spell_gluth_call_all_zombies')
);

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(28236, 'spell_gluth_zombie_search'),
(28374, 'spell_gluth_decimate');
