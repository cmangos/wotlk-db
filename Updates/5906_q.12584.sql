-- q.12584 'Pure Evil'
-- afterscript: the third check searches for Rimblat Earthshatter 28176
UPDATE dbscripts_on_quest_end SET datalong = 28176 WHERE id = 12584 AND delay = 3 AND command = 31 AND datalong = 28177;
