-- Restore the 40-player curse target limit.
UPDATE `spell_template` SET `MaxAffectedTargets` = 20 WHERE `Id` = 29213;

-- Plagued Guardians are immune to Shackle Undead (mechanic 20).
UPDATE `creature_template` SET `MechanicImmuneMask` = `MechanicImmuneMask` | 524288 WHERE `Entry` = 16981;

-- Cast Cripple at Noth's position before Blink relocates him.
REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(29208, 'spell_blink_noth'),
(29209, 'spell_blink_noth'),
(29210, 'spell_blink_noth'),
(29211, 'spell_blink_noth');
