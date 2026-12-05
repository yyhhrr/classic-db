-- Light's Hope Chapel: resolve Scarlet Commander Marjhan by spawn GUID.
-- Preserve the existing source and target flags and add SCRIPT_FLAG_BUDDY_BY_GUID.
UPDATE `dbscripts_on_creature_movement`
SET `search_radius` = 54193, `data_flags` = `data_flags` | 0x010
WHERE `id` = 1611501 AND `buddy_entry` = 16114 AND `command` IN (0, 29)
  AND `search_radius` = 15 AND `data_flags` = 7;
