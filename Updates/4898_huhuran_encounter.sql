REPLACE INTO `creature_immunities` (`entry`, `setid`, `Type`, `Value`) VALUES
(15509, 0, 0, 114), -- Princess Huhuran - SPELL_EFFECT_ATTACK_ME
(15509, 0, 1, 11);  -- Princess Huhuran - SPELL_AURA_MOD_TAUNT

UPDATE `spell_template` SET `AuraInterruptFlags` = `AuraInterruptFlags` | 2 WHERE `Id` = 26180; -- Wyvern Sting breaks on damage
