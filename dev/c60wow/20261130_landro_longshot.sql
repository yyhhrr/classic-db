-- Landro Longshot was added after 1.12. Match the vMaNGOS removal.
DELETE FROM `npc_gossip` WHERE `npc_guid` = 565;
DELETE FROM `creature_addon` WHERE `guid` = 565;
DELETE FROM `creature` WHERE `guid` = 565 AND `id` = 17249;
DELETE FROM `creature_template_addon` WHERE `entry` = 17249;
DELETE FROM `locales_creature` WHERE `entry` = 17249;
DELETE FROM `creature_template` WHERE `Entry` = 17249;
