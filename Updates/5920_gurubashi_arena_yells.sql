-- Short John Mithril 14508, Gurubashi Arena Booty Run (game event 16)
-- Treasure call at the start of the run: zone yell
UPDATE `broadcast_text` SET `ChatTypeID` = 6 WHERE `Id` = 9730; -- Arrr, Me Hearties! ... open the chest I leave on the arena floor!
-- Call at the arena centre, when the chest is summoned: yell
UPDATE `broadcast_text` SET `ChatTypeID` = 1 WHERE `Id` = 9731; -- Let the Bloodletting Begin!
