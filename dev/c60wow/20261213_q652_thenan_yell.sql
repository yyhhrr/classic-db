-- Breaking the Keystone (652): the quest giver is gameobject 2688.
-- Thenan already yells 841 on aggro via EventAI 276301. Keep summon and attack timings.
DELETE FROM dbscripts_on_quest_end
WHERE id = 652 AND delay = 4000 AND priority = 0 AND command = 0 AND dataint = 841
  AND buddy_entry = 0 AND search_radius = 0 AND data_flags = 0 AND condition_id = 0
  AND EXISTS (SELECT 1 FROM creature_ai_scripts
              WHERE id = 276301 AND creature_id = 2763 AND event_type = 4
                AND event_chance = 100 AND action1_type = 1 AND action1_param1 = 841);
