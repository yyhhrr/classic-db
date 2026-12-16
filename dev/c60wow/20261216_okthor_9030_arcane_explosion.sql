-- 9030 / Keep spell list 903000. Requires combat_condition 1241 targeting unit_condition 601 (range < 10).
-- Apply once to the matching baseline, with the world offline. Stop on any error.
START TRANSACTION;
UPDATE creature_spell_list SET CombatCondition=1241 WHERE Id=903000 AND Position=0 AND SpellId=15453 AND TargetId=103 AND CombatCondition=-1;
COMMIT;
