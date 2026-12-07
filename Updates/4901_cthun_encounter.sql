-- Restore the Eye Tentacle spell list overwritten by update 4713.
DELETE FROM `creature_spell_list` WHERE `Id` IN (1572500, 1572600);
REPLACE INTO `creature_spell_list_entry` (`Id`, `Name`, `ChanceRangedAttack`, `ChanceSupportAction`) VALUES
(1572500, 'AQ40 - Claw Tentacle', 0, 0),
(1572600, 'AQ40 - Eye Tentacle', 100, 0);
INSERT INTO `creature_spell_list`
    (`Id`, `Position`, `SpellId`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Flags`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `Comments`)
VALUES
(1572500, 0, 26141, 10000, 20000, 10000, 20000, 0, 1, 0, 100, 0, 'Claw Tentacle - Hamstring'),
(1572600, 0, 26143, 2000, 2000, 10000, 12000, 2, 100, 0, 100, 0, 'Eye Tentacle - Mind Flay on Random Player');
UPDATE `creature_template` SET `SpellList` = 1572500 WHERE `entry` = 15725;
UPDATE `creature_template` SET `SpellList` = 1572600 WHERE `entry` = 15726;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1572502 AND `creature_id` = 15725;
UPDATE `creature_spell_list_entry` SET `ChanceRangedAttack` = 100 WHERE `Id` = 1533400;
UPDATE `creature_spell_list` SET `Flags` = `Flags` | 2 WHERE `Id` = 1533400 AND `SpellId` = 26134;

-- Each periodic giant tentacle spell selects one surface player.
UPDATE `spell_template` SET `MaxAffectedTargets` = 1 WHERE `Id` IN (26217, 26767);

-- Apply Digestive Acid in the stomach after the teleport has completed.
UPDATE `spell_template` SET `Effect2` = 0, `EffectImplicitTargetA2` = 0, `EffectTriggerSpell2` = 0
WHERE `Id` = 26220 AND `EffectTriggerSpell2` = 26479;

-- The instance now owns reset and completes the ejection at the stomach ceiling.
DELETE FROM `scripted_areatrigger` WHERE `entry` = 4036 AND `ScriptName` = 'at_stomach_cthun';
DELETE FROM `spell_scripts` WHERE (`Id`, `ScriptName`) IN
    ((26230, 'spell_cthun_exit_stomach'), (26256, 'spell_cthun_check_reset'));
REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(26029, 'spell_cthun_surface_targets'),
(26134, 'spell_cthun_surface_targets'),
(26143, 'spell_cthun_surface_targets'),
(26586, 'spell_birth_tentacles'),
(32950, 'spell_cthun_surface_targets');
