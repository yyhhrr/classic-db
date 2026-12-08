-- The Mind Control aura applies Mind Exhaustion when it releases an understudy.
REPLACE INTO `spell_scripts` (`Id`, `ScriptName`) VALUES
(605, 'spell_razuvious_mind_control'),
(10911, 'spell_razuvious_mind_control'),
(10912, 'spell_razuvious_mind_control');

-- Each surviving understudy casts Hopeless on itself, including while mind controlled.
UPDATE `spell_template`
SET `EffectImplicitTargetA1` = 1, `EffectImplicitTargetB1` = 0, `EffectRadiusIndex1` = 0
WHERE `Id` = 29125;

-- Preserve the existing combat and evade links and block new understudy spawns after a kill.
UPDATE `creature_linking_template`
SET `flag` = `flag` | 1024
WHERE `entry` = 16803 AND `map` = 533 AND `master_entry` = 16061;

-- Pull the stables and their upper approach when Razuvious is engaged and send them home on evade.
-- Link the spawn GUIDs so randomized warriors and patrol members retain their existing formations.
INSERT INTO `creature_linking` (`guid`, `master_guid`, `flag`)
SELECT `guid`, 5330588, 16385
FROM `creature`
WHERE `map` = 533 AND `guid` IN (
    5330645, 5330646, 5330647, 5330648, 5330649, 5330650,
    5330652, 5330653, 5330654, 5330655, 5330656,
    5330658, 5330659, 5330660, 5330661, 5330662, 5330663, 5330664, 5330665, 5330666, 5330667, 5330668, 5330669, 5330670, 5330671, 5330672, 5330673, 5330674, 5330675,
    5330679, 5330680, 5330681, 5330682, 5330683, 5330684, 5330685, 5330686,
    5330698, 5330699, 5330700, 5330701,
    5330704, 5330705, 5330706, 5330707,
    5330709, 5330710, 5330711,
    5330714, 5330715, 5330716, 5330717, 5330718,
    5330727, 5330728, 5330729, 5330730,
    5331030,
    5331158, 5331159, 5331160, 5331161, 5331162, 5331163, 5331164, 5331165, 5331166, 5331167, 5331168, 5331169,
    5331260, 5331261,
    5331270, 5331271,
    5331280, 5331281,
    5331290, 5331291
)
ON DUPLICATE KEY UPDATE `flag` = IF(`master_guid` = VALUES(`master_guid`), `flag` | VALUES(`flag`), `flag`);

-- One captain follows another. Keep the existing master and give the follower the same reset.
UPDATE `creature_linking`
SET `flag` = `flag` | 16384
WHERE `guid` = 5330651 AND `master_guid` = 5330650;

UPDATE `gameobject_template` SET `data0` = 0 WHERE `entry` = 181124 AND `type` = 0;
