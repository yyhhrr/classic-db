-- Zul'Gurub entrance: let the Hakkari Oracle's delayed reply start only if its source still exists.
-- Locate a living Gurubashi Warrior in the original 5-yard range inside the immediate relay.
SET @gurubashi_reply_relay_free := (SELECT COUNT(*) = 0 FROM dbscripts_on_relay WHERE id = 1134601);
INSERT INTO dbscripts_on_relay
    (id, delay, priority, command, datalong, datalong2, buddy_entry, search_radius, data_flags, comments)
SELECT 1134601, 0, 0, 31, 11355, 5, 0, 0, 0, 'Hakkari Oracle - Skip reply if no living Gurubashi Warrior is in range'
FROM DUAL WHERE @gurubashi_reply_relay_free
UNION ALL
SELECT 1134601, 0, 1, 1, 1, 0, 11355, 5, 3, 'Gurubashi Warrior - EMOTE_ONESHOT_TALK in reply to Hakkari Oracle'
FROM DUAL WHERE @gurubashi_reply_relay_free;

UPDATE dbscripts_on_creature_movement
SET command = 45, datalong = 1134601, buddy_entry = 0, search_radius = 0, data_flags = 0,
    comments = 'Hakkari Oracle - Start Gurubashi Warrior reply relay'
WHERE id = 1134601 AND delay = 3000 AND priority = 0 AND command = 1 AND datalong = 1
  AND buddy_entry = 11355 AND search_radius = 5 AND data_flags = 3
  AND (SELECT COUNT(*) FROM dbscripts_on_relay WHERE id = 1134601 AND delay = 0
       AND ((priority = 0 AND command = 31 AND datalong = 11355 AND datalong2 = 5 AND buddy_entry = 0 AND data_flags = 0)
         OR (priority = 1 AND command = 1 AND datalong = 1 AND buddy_entry = 11355 AND search_radius = 5 AND data_flags = 3))) = 2;
