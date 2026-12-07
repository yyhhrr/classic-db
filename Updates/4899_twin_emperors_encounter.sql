-- The instance controls the emperors' reset and respawn. Keep bidirectional aggro.
UPDATE `creature_linking_template` SET `flag` = `flag` & ~140
WHERE `entry` = 15276 AND `map` = 531 AND `master_entry` = 15275;

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(802, 'spell_mutate_bug'),
(804, 'spell_explode_bug');

-- One heal on Vek'nilash updates the shared pool, including Vek'lor.
UPDATE `spell_template`
SET `AttributesEx` = `AttributesEx` & ~0x00080000,
    `EffectImplicitTargetA1` = 1, `EffectImplicitTargetB1` = 0,
    `Effect2` = 0, `EffectImplicitTargetA2` = 0, `EffectImplicitTargetB2` = 0
WHERE `Id` = 7393;
DELETE FROM `spell_script_target` WHERE `entry` = 7393;
