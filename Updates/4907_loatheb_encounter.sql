-- The shared healing lock is applied once at the end of a successful healing or curing cast.
UPDATE `spell_template` SET `ProcFlags` = 0 WHERE `Id` IN (29185, 29194, 29196, 29198);

-- Match the Classic spore cadence and carry the Remove Curse cooldown across the five-minute transition.
UPDATE `creature_spell_list`
SET `InitialMin` = IF(`Id` = 1601101, 11000, 0), `InitialMax` = IF(`Id` = 1601101, 11000, 0),
    `RepeatMin` = 13000, `RepeatMax` = 13000
WHERE `Id` IN (1601101, 1601102) AND `SpellId` = 29234;

UPDATE `creature_spell_list` SET `InitialMin` = 0, `InitialMax` = 0
WHERE `Id` = 1601102 AND `SpellId` = 30281;

REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(29232, 'spell_loatheb_fungal_bloom'),
(29234, 'spell_loatheb_summon_spore');

-- The passage is empty after Heigan dies. Preserve the existing patrol formation and ghoul links.
UPDATE `spawn_group` SET `Flags` = `Flags` | 8 WHERE `Id` = 5330001;

REPLACE INTO `spawn_group` (`Id`, `Name`, `Type`, `MaxCount`, `WorldState`, `Flags`) VALUES
(5330025, 'Naxxramas - Heigan Passage Acolytes', 0, 2, 0, 8),
(5330026, 'Naxxramas - Heigan Passage Ghouls 1', 0, 4, 0, 8),
(5330027, 'Naxxramas - Heigan Passage Ghouls 2', 0, 4, 0, 8);

REPLACE INTO `spawn_group_spawn` (`Id`, `Guid`, `SlotId`, `Chance`) VALUES
(5330025, 5330825, 0, 0),
(5330025, 5330826, 1, 0),
(5330026, 5330961, 0, 0),
(5330026, 5330962, 1, 0),
(5330026, 5330963, 2, 0),
(5330026, 5330964, 3, 0),
(5330027, 5330965, 0, 0),
(5330027, 5330966, 1, 0),
(5330027, 5330967, 2, 0),
(5330027, 5330968, 3, 0);
