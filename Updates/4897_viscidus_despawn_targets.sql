DELETE FROM `spell_script_target` WHERE `entry` IN (26585, 26608) AND `targetEntry` IN (15667, 15925);
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(26585, 1, 15925, 0), -- Despawn Toxic Slimes
(26608, 1, 15667, 0); -- Despawn Globs
