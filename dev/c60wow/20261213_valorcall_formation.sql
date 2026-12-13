-- Valorcall's linked cavalry take their formation offsets from their home coordinates.
-- Place them three yards behind the leader and three yards to either side.
UPDATE creature AS rider
JOIN creature AS leader ON leader.guid = 14572 AND leader.id = 2612 AND leader.map = rider.map
SET rider.position_x = leader.position_x - 3 * COS(leader.orientation) - IF(rider.guid = 14574, 3, -3) * SIN(leader.orientation),
    rider.position_y = leader.position_y - 3 * SIN(leader.orientation) + IF(rider.guid = 14574, 3, -3) * COS(leader.orientation),
    rider.orientation = leader.orientation
WHERE rider.map = 0 AND rider.id = 2738 AND rider.guid IN (14574, 14575);

-- Keep both the patrol and the distant respawn grid updating while riders rejoin.
UPDATE creature_template SET ExtraFlags = ExtraFlags | 4096 WHERE Entry IN (2612, 2738);
