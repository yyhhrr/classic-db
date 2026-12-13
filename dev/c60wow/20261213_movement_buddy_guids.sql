-- Resolve delayed actions by the fixed spawns used by these scenes.
-- Keep command 31 as the original living, nearby cast check before dialogue.
-- Retain source/target direction (0x007) and add SCRIPT_FLAG_BUDDY_BY_GUID (0x010).
UPDATE dbscripts_on_creature_movement AS step
JOIN creature AS npc ON npc.id = step.buddy_entry
SET step.search_radius = npc.guid, step.data_flags = step.data_flags | 0x010
WHERE step.data_flags = 7 AND (
    -- Light's Hope Chapel: resume Jessica's route at the original 256-second mark.
    (step.id = 1611501 AND step.delay = 256000 AND step.command = 32 AND step.datalong = 0
        AND step.search_radius = 25 AND npc.map = 0 AND npc.id = 16256 AND npc.guid = 54188)
    -- Mogg and Pooka: movement, running and speech.
    OR (step.id IN (1490801, 1490804, 1490806) AND step.command IN (0, 3, 20, 25)
        AND step.search_radius = 50 AND npc.map = 1 AND npc.id = 14909 AND npc.guid = 13980)
    -- Jessica's scene: Inigo, Marjhan, Eligor and Angela.
    OR (step.id = 1625602 AND npc.map = 0
        AND (npc.id, npc.guid) IN ((16113, 54807), (16114, 54193), (16115, 54766), (16116, 54192))
        AND ((step.command = 0 AND step.search_radius = 15)
          OR (step.command = 29 AND step.search_radius = 20)))
);
