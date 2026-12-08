-- The encounter scripts own the three combat schedules.
UPDATE `creature_template` SET `SpellList` = 0
WHERE (`Entry`, `SpellList`) IN ((15928, 1592801), (15929, 1592901), (15930, 1593001));

DELETE FROM `creature_spell_list`
WHERE (`Id`, `SpellId`) IN (
    (1592801, 27680), (1592801, 28089), (1592801, 28167), (1592801, 28299),
    (1592901, 28125), (1592901, 28134), (1592901, 28338),
    (1593001, 28125), (1593001, 28135)
);

-- Controller actions replace the free-running polling, pull and activation scripts.
DELETE FROM `spell_scripts`
WHERE (`Id`, `ScriptName`) IN (
    (28096, 'spell_feugen_stalagg_chain'), (28111, 'spell_feugen_stalagg_chain'),
    (28098, 'spell_feugen_stalagg_tesla_effect'), (28110, 'spell_feugen_stalagg_tesla_effect'),
    (28136, 'spell_thaddius_lightning_visual'), (28359, 'spell_trigger_teslas'),
    (28338, 'spell_magnetic_pull_thaddius'), (28339, 'spell_magnetic_pull_thaddius')
);

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(28059, 'spell_thaddius_charge_buff'),
(28062, 'spell_thaddius_charge_damage'),
(28084, 'spell_thaddius_charge_buff'),
(28085, 'spell_thaddius_charge_damage'),
(28089, 'spell_thaddius_polarity_shift'),
(28159, 'spell_shock_thaddius');

DELETE FROM `spell_script_target` WHERE `entry` IN (28096, 28111, 28159);
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(28096, 1, 15929, 0),
(28111, 1, 15930, 0),
(28159, 1, 15928, 0);
