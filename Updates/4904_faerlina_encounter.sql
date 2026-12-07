-- Use the existing spell list for Naxxramas Followers.
UPDATE `creature_template` SET `AIName` = ''
WHERE `Entry` = 16505 AND `SpellList` = 1650501 AND `AIName` = 'EventAI';

DELETE FROM `creature_ai_scripts`
WHERE `creature_id` = 16505 AND `id` IN (1650501, 1650502) AND `action1_type` = 11 AND `action1_param1` IN (22886, 30225);

-- Living adds evade with Faerlina, dead adds respawn on a wipe, and adds stop respawning after her death.
UPDATE `creature_linking_template` SET `flag` = `flag` | 0x4000 | 0x0400
WHERE `map` = 533 AND `master_entry` = 15953 AND `entry` IN (16505, 16506);

-- The Widow's Embrace script filters the area effect to Faerlina and nearby players.
DELETE FROM `spell_script_target` WHERE `entry` = 28732 AND `type` = 1 AND `targetEntry` = 15953;

-- Applying the display aura must not create threat or trigger hostile reactions on players.
UPDATE `spell_template` SET `AttributesEx2` = `AttributesEx2` | 0x00400000 WHERE `Id` = 28732;
