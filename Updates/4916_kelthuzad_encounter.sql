-- Separate the seven alcoves from the four guardian portals.
REPLACE INTO `string_id` (`Id`, `Name`) VALUES (5330002, 'KEL_THUZAD_WORLD_TRIGGERS_GUARDIANS');
REPLACE INTO `creature_spawn_data_template` (`Entry`, `StringId`, `Name`)
VALUES (5330002, 5330002, 'Kel''Thuzad World Triggers Guardians');
DELETE FROM `creature_spawn_data` WHERE `Guid` = 5331048 AND `Id` = 5330001;
REPLACE INTO `creature_spawn_data` (`Guid`, `Id`) VALUES
(5331047, 5330002), (5331048, 5330002), (5331049, 5330002), (5331050, 5330002);

-- The boss owns its summons, and guardian shackles are counted by active aura.
DELETE FROM `spell_scripts` WHERE (`Id`, `ScriptName`) IN (
    (28415, 'spell_trigger_KT_add'), (28416, 'spell_trigger_KT_add'),
    (28417, 'spell_trigger_KT_add'), (28455, 'spell_trigger_KT_add'),
    (29897, 'spell_icecrown_guardian_periodic')
);
REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(27808, 'spell_kel_thuzad_frost_blast'),
(27810, 'spell_kel_thuzad_room_target'),
(27819, 'spell_detonate_mana_kt'),
(28408, 'spell_chains_kel_thuzad'),
(28410, 'spell_kel_thuzad_chains_effect'),
(28478, 'spell_kel_thuzad_room_target');

-- Frost Blast applies one aura per explicit target. The script resolves the ten-yard chain.
UPDATE `spell_template`
SET `EffectImplicitTargetA1` = 6, `EffectImplicitTargetB1` = 0,
    `EffectImplicitTargetA2` = 6, `EffectImplicitTargetB2` = 0,
    `AttributesEx2` = `AttributesEx2` | 0x4
WHERE `Id` = 27808;
-- Each damage tick is cast by its frozen player with Kel'Thuzad as the original caster.
UPDATE `spell_template` SET `EffectImplicitTargetA1` = 1 WHERE `Id` = 29879;

REPLACE INTO `creature_spell_targeting` (`Id`, `Type`, `Param1`, `Param2`, `Param3`, `UnitCondition`, `Comments`)
VALUES (1599001, 1, 0, 0, 0x4002, -1, 'Kel''Thuzad - random player excluding his current target');

UPDATE `creature_spell_list` SET `TargetId` = 1 WHERE `Id` = 1599001 AND `SpellId` = 28478;
UPDATE `creature_spell_list` SET `InitialMin` = 15000, `InitialMax` = 20000, `RepeatMin` = 15000, `RepeatMax` = 20000
WHERE `Id` = 1599001 AND `SpellId` = 28479;
UPDATE `creature_spell_list`
SET `TargetId` = 1599001, `InitialMin` = 25000, `InitialMax` = 45000, `RepeatMin` = 25000, `RepeatMax` = 40000
WHERE `Id` = 1599001 AND `SpellId` = 27808;

-- Replace the legacy five-second EventAI detonation with the encounter-owned fissure.
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'npc_kelthuzad_shadow_fissure' WHERE `Entry` = 16129;
DELETE FROM `creature_ai_scripts` WHERE `id` = 1612901 AND `creature_id` = 16129;
