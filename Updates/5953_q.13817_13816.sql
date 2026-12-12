-- Q relations
-- q.13817 'Heroic: Archivum Data Disc' - first quest of the heroic chain, as q.13604 'Archivum Data Disc'
-- q.13816 'Heroic: The Celestial Planetarium' - req. q.13817 rewarded, as q.13607 req. q.13604 (order guessed)
UPDATE quest_template SET PrevQuestId = 0 WHERE entry = 13817;
UPDATE quest_template SET PrevQuestId = 13817 WHERE entry = 13816;
