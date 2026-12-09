-- Preserve the core's Crossroads fallback for Horde on Kalimdor when no area or zone link resolves.
INSERT IGNORE INTO game_graveyard_zone (id, ghost_loc, link_kind, faction)
SELECT id, 1, 1, 67 FROM world_safe_locs WHERE id = 10 AND map = 1;
