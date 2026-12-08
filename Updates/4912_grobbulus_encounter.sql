-- Grobbulus schedules each ability directly, including the shared injection timer.
UPDATE `creature_template` SET `SpellList` = 0
WHERE `Entry` = 15931 AND `SpellList` = 1593101;

DELETE FROM `creature_spell_list`
WHERE `Id` = 1593101 AND `SpellId` IN (28157, 28169, 28240, 26662);

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(28169, 'spell_grobbulus_mutating_injection');

-- The instance tracks the two encounter summon types by GUID.
DELETE FROM `spell_scripts` WHERE `Id` = 30134 AND `ScriptName` = 'spell_despawn_boss_adds';
DELETE FROM `spell_script_target` WHERE `entry` = 30134 AND `type` = 1 AND `targetEntry` IN (16290, 16363);
