-- Ouro now stays in the encounter while submerged. Retire the trigger for the old summon chain.
UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` = 15717 AND `ScriptName` = 'npc_ouro_trigger';

-- SpellDuration.dbc entry 22 is 45 seconds.
UPDATE `spell_template` SET `DurationIndex` = 22 WHERE `Id` = 26060;
