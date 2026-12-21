-- Storm Peaks: Temple of Winter
-- c.30881 Servant of Hodir
DELETE FROM creature_addon WHERE guid BETWEEN 537058 AND 537061;
DELETE FROM creature_movement WHERE Id BETWEEN 537058 AND 537061;
DELETE FROM game_event_creature WHERE guid BETWEEN 537058 AND 537061;
DELETE FROM game_event_creature_data WHERE guid BETWEEN 537058 AND 537061;
DELETE FROM creature_battleground WHERE guid BETWEEN 537058 AND 537061;
DELETE FROM creature_linking WHERE guid BETWEEN 537058 AND 537061
OR master_guid BETWEEN 537058 AND 537061;
DELETE FROM creature WHERE guid BETWEEN 537058 AND 537061;
INSERT INTO creature (guid, id, map, spawnMask, phaseMask, position_x, position_y, position_z, orientation, spawntimesecsmin, spawntimesecsmax, spawndist, MovementType) VALUES
(537058,30881,571,1,1,7458.9834,-1928.8752,1474.3438,4.468042850494384765,300,300,0,0),
(537059,30881,571,1,1,7506.01,-1923.5664,1473.6984,1.256637096405029296 ,300,300,0,0),
(537060,30881,571,1,1,7501.811,-1849.3624,1474.3438,4.834561824798583984,300,300,0,0),
(537061,30881,571,1,1,7483.364,-1855.7422,1474.3438,4.363323211669921875,300,300,0,0);
DELETE FROM creature_addon WHERE guid IN (SELECT guid FROM creature WHERE id = 30881);
DELETE FROM creature_template_addon WHERE entry = 30881;
INSERT INTO creature_template_addon (entry, mount, stand_state, sheath_state, pvp_flags, emote, moveflags, auras) VALUES
(30881,0,0,1,0,0,0,'29266');
UPDATE creature_template SET Faction = 2107, MinLevel = 1, MaxLevel = 80, UnitClass = 1, UnitFlags = 0, MovementType = 0 WHERE entry IN (30881);
