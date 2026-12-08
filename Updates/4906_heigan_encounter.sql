-- Heigan schedules both kinds of eruption from the encounter phase timer.
DELETE FROM `spell_scripts`
WHERE `Id` IN (29351, 30114) AND `ScriptName` = 'spell_plague_wave_controller';

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(29310, 'spell_heigan_mana_burn'),
(29371, 'spell_heigan_eruption_damage'),
(30244, 'spell_heigan_eruption_damage');
