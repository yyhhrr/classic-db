-- Patchwerk's AI owns the Hateful Strike, Berserk and Slime Bolt timers.
UPDATE `creature_template` SET `SpellList` = 0
WHERE `Entry` = 16028 AND `SpellList` IN (1602801, 1602802);

DELETE FROM `creature_spell_list`
WHERE (`Id`, `SpellId`) IN ((1602801, 28307), (1602802, 28307), (1602802, 32309));

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(28307, 'spell_patchwerk_hatefulstrike');
