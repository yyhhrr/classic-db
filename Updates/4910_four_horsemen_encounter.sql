-- The instance owns wipe respawns. Keep the two-way aggro links.
UPDATE `creature_linking_template` SET `flag` = `flag` & ~0x008C
WHERE `map` = 533 AND `master_entry` = 16062 AND `entry` IN (16063, 16064, 16065);

-- Start spirit marks 12 seconds after entering combat, then repeat every 12 seconds.
UPDATE `creature_ai_scripts`
SET `event_param1` = 12000, `event_param2` = 12000, `event_param3` = 12000, `event_param4` = 12000
WHERE `id` IN (1677502, 1677602, 1677702, 1677802)
  AND `creature_id` IN (16775, 16776, 16777, 16778)
  AND `action1_type` = 11 AND `action1_param1` IN (28832, 28833, 28834, 28835);

-- Normal lists switch to enrage after the hundredth mark. Righteous Fire is a melee proc.
DELETE FROM `creature_spell_list`
WHERE (`Id` IN (1606201, 1606301, 1606401, 1606501) AND `SpellId` = 26662)
   OR (`Id` IN (1606201, 1606202) AND `SpellId` = 28882);

UPDATE `creature_spell_list` SET `InitialMin` = 1000, `InitialMax` = 1000
WHERE (`Id`, `SpellId`) IN ((1606202, 28834), (1606302, 28835), (1606402, 28832), (1606502, 28833));

-- Targeting 100 picks a random player and uses the spell's range and line of sight.
UPDATE `creature_spell_list` SET `TargetId` = 100, `RepeatMin` = 12000, `RepeatMax` = 15000
WHERE `Id` IN (1606401, 1606402) AND `SpellId` = 28884;
