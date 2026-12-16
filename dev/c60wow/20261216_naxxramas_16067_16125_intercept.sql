-- Apply only on the matching C60 baseline with the world offline. Expected changed_rows = 2.
-- Keep local 1606790 (no parallel 1606702), trample, Shadow Mark, side check and despawn.
-- Target 8 = random eligible player. Combat-action flag 1024 gates action 2 on CAST_OK.
START TRANSACTION;
UPDATE creature_ai_scripts AS a
JOIN (
    SELECT COUNT(*) AS matched FROM creature_ai_scripts
    WHERE event_inverse_phase_mask = 0 AND event_chance = 100 AND event_flags = 1025
      AND event_param5 = 0 AND event_param6 = 0 AND action1_type = 11 AND action1_param3 = 0
      AND action2_param2 = 0 AND action2_param3 = 0 AND action3_type = 0
      AND action3_param1 = 0 AND action3_param2 = 0 AND action3_param3 = 0
      AND (id, creature_id, event_type, event_param1, event_param2, event_param3, event_param4, action1_param1, action1_param2, action2_type, action2_param1, comment) IN (
          (1606790, 16067, 0, 10000, 10000, 10000, 10000, 27577, 8, 0, 0, 'Skeletal Steed - Intercept a legal distant player; preserve existing threat behavior'),
          (1612502, 16125, 9, 8, 25, 20000, 25000, 27826, 1, 0, 0, 'Unrelenting Deathknight - Cast Intercept')
      )
) AS expected ON expected.matched = 2
LEFT JOIN creature_ai_scripts AS duplicate_cast
       ON duplicate_cast.creature_id IN (16067, 16125) AND duplicate_cast.id NOT IN (1606790, 1612502)
      AND ((duplicate_cast.action1_type = 11 AND duplicate_cast.action1_param1 IN (27577, 27826))
        OR (duplicate_cast.action2_type = 11 AND duplicate_cast.action2_param1 IN (27577, 27826))
        OR (duplicate_cast.action3_type = 11 AND duplicate_cast.action3_param1 IN (27577, 27826)))
SET a.event_type = 0,
    a.event_param1 = 0,
    a.event_param2 = 6000,
    a.event_param3 = IF(a.id = 1606790, 13000, 16000),
    a.event_param4 = IF(a.id = 1606790, 16000, 28000),
    a.action1_param1 = 27577,
    a.action1_param2 = 8,
    a.action2_type = 14,
    a.action2_param1 = -100,
    a.comment = IF(a.id = 1606790, 'Skeletal Steed - Intercept a legal player, reset threat on cast success', 'Unrelenting Deathknight - Intercept a legal player, reset threat on cast success')
WHERE a.id IN (1606790, 1612502) AND duplicate_cast.id IS NULL;
SELECT ROW_COUNT() AS changed_rows;
COMMIT;
