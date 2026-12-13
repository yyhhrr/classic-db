-- Quest 665. Faction 87 = Bloodsail Buccaneers, 21 = Booty Bay.
UPDATE quest_template
SET RewRepValue1 = -500, RewRepValue2 = 100
WHERE entry = 665 AND Title = 'Sunken Treasure'
  AND RewRepFaction1 = 87 AND RewRepValue1 = -250
  AND RewRepFaction2 = 21 AND RewRepValue2 = 250;
