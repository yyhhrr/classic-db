-- Caer Darrow: resolve Sammy directly when the Melia race script executes delayed actions.
-- As in vMaNGOS, use his spawn GUID. 98628 is the matching local spawn.
UPDATE dbscripts_on_creature_movement
SET search_radius=98628, data_flags=data_flags | 16
WHERE buddy_entry = 11283 AND
    (id,delay,priority,command,datalong,dataint) IN (
        (1128201,1000,0,21,1,0), (1128201,1000,0,25,1,0),
        (1128205,14000,0,0,0,6810), (1128205,17000,0,21,0,0),
        (1128205,31000,0,32,0,0), (1128205,31000,0,0,0,6807)
    ) AND search_radius=20 AND (id,delay,data_flags) IN ((1128201,1000,7),(1128205,14000,0),(1128205,17000,7),(1128205,31000,0))
  AND EXISTS (SELECT 1 FROM creature WHERE guid=98628 AND id=11283 AND map=0);
