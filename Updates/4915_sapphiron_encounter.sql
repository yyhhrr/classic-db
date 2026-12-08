-- The encounter scripts resolve Icebolt, Frost Breath and the entrance explosion.
DELETE FROM `spell_scripts`
WHERE (`Id`, `ScriptName`) IN (
    (29330, 'spell_sapphiron_despawn_buffet'),
    (29336, 'spell_despawn_buffet'),
    (30132, 'spell_sapphiron_iceblock')
);

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(28522, 'spell_sapphiron_icebolt'),
(28524, 'spell_sapphiron_frost_breath'),
(28526, 'spell_sapphiron_icebolt_primer'),
(28529, 'spell_sapphiron_frost_aura'),
(28531, 'spell_sapphiron_frost_aura_damage'),
(28542, 'spell_sapphiron_life_drain'),
(28547, 'spell_sapphiron_blizzard_visual'),
(28560, 'spell_sapphiron_blizzard'),
(29318, 'spell_sapphiron_entrance_breath');

-- Icebolt blocks incoming helpful effects. The active tombs supply Frost Breath's line-of-sight check.
UPDATE `spell_template` SET `AttributesServerside` = `AttributesServerside` | 0x20 WHERE `Id` = 28522;
UPDATE `spell_template` SET `Effect3` = 0 WHERE `Id` = 28522 AND `EffectApplyAuraName3` = 23 AND `EffectTriggerSpell3` = 0;
UPDATE `spell_template` SET `AttributesEx2` = `AttributesEx2` | 0x4 WHERE `Id` = 28524;
UPDATE `spell_template` SET `Effect2` = 0, `EffectTriggerSpell2` = 0 WHERE `Id` = 28524 AND `EffectTriggerSpell2` = 29318;
UPDATE `spell_template` SET `Effect3` = 0, `EffectTriggerSpell3` = 0 WHERE `Id` = 28524 AND `EffectTriggerSpell3` = 30132;

-- The aura deals damage every two seconds and still checks Frost Resistance.
UPDATE `spell_template`
SET `EffectAmplitude1` = 2000,
    `AttributesEx4` = `AttributesEx4` | 0x100,
    `AttributesServerside` = `AttributesServerside` | 0x10
WHERE `Id` = 28531;

UPDATE `spell_template` SET `MaxAffectedTargets` = 10 WHERE `Id` = 28542;

-- Pulse from the Blizzard's current position. The third effect carries its ground visual.
UPDATE `spell_template` SET `EffectAmplitude1` = 2000 WHERE `Id` = 28534 AND `EffectTriggerSpell1` = 28547;
UPDATE `spell_template`
SET `DurationIndex` = 66,
    `AttributesEx2` = `AttributesEx2` | 0x20000000,
    `Effect1` = 2, `EffectApplyAuraName1` = 0, `EffectAmplitude1` = 0,
    `Effect2` = 6,
    `EffectImplicitTargetA1` = 22, `EffectImplicitTargetB1` = 15,
    `EffectImplicitTargetA2` = 22, `EffectImplicitTargetB2` = 15,
    `Effect3` = 27, `EffectImplicitTargetA3` = 18, `EffectRadiusIndex3` = `EffectRadiusIndex1`
WHERE `Id` = 28547;

DELETE FROM `creature_spell_list` WHERE `Id` = 1598902 AND `SpellId` = 28526;
