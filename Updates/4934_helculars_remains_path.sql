-- Quest 553, Helcular's Revenge (cmangos/issues#4246).
-- Match go_helculars_graveAI. dev/c60wow/20261029_hillsbrad.sql supplies
-- the grave binding, waypoint movement and the 17-point patrol for 2433.
UPDATE dbscripts_on_quest_end
SET x = -739.2, y = -623.2, z = 18.6, o = 2.3
WHERE id = 553 AND command = 10 AND datalong = 2433
  AND delay = 2000 AND datalong2 = 600000
  AND ABS(x - (-747.107)) < 0.0001
  AND ABS(y - (-586.97)) < 0.0001
  AND ABS(z - (19.8435)) < 0.0001
  AND ABS(o - (3.17531)) < 0.0001;
