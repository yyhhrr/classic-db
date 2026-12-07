-- Crypt Guard corpses use the encounter script to determine when they can be raised.
UPDATE `creature_spell_list`
SET `Availability` = 100
WHERE `Id` = 1595601 AND `Position` = 3 AND `SpellId` = 28961;
