-- Match vMaNGOS: the Greench's Snowman is a harmful aura.
-- CMaNGOS uses SPELL_ATTR_AURA_IS_DEBUFF (0x04000000).
UPDATE `spell_template`
SET `Attributes` = `Attributes` | 0x04000000
WHERE `Id` = 21847;
