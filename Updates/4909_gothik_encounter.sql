-- Restore the complete living-add to spectral-add chain and enforce Shadow Mark on the rider volley.
REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(27831, 'spell_unrelenting_rider_volley'),
(27892, 'spell_to_anchor_one'),
(27893, 'spell_to_anchor_two'),
(27896, 'spell_choose_random_skull_pile'),
(27915, 'spell_anchor_to_skull'),
(27928, 'spell_to_anchor_one'),
(27929, 'spell_to_anchor_two'),
(27930, 'spell_choose_random_skull_pile'),
(27931, 'spell_anchor_to_skull'),
(27935, 'spell_to_anchor_one'),
(27936, 'spell_to_anchor_two'),
(27937, 'spell_anchor_to_skull'),
(27938, 'spell_choose_random_skull_pile'),
(28749, 'spell_check_gothik_side'),
(29875, 'spell_check_gothik_side');

-- The instance now engages its tracked adds and resets the summoning anchors directly.
DELETE FROM `spell_scripts`
WHERE (`Id` = 28035 AND `ScriptName` = 'spell_reset_gothik_event')
   OR (`Id` IN (28781, 29874) AND `ScriptName` = 'spell_gothik_side_assault');
