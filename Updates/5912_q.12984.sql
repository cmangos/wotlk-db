-- q.12984 'Valduran the Stormborn'
DELETE FROM dbscripts_on_event WHERE id IN (19576);
INSERT INTO dbscripts_on_event (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(19576,1,31,29801,100,0,0,0,0x008,0,0,0,0,0,0,0,0,'event check'),
(19576,100,31,30152,100,0,0,0,0x008,0,0,0,0,0,0,0,0,'event check'),
(19576,200,34,21143,100,0,29368,100,1|0x008,0,0,0,0,0,0,0,0,'event check'),
(19576,300,10,29801,900000,0,0,0,0x008,1,0,0,88,7750.3525,76.93343,1009.4261,2.129301786422729492,'summon 29801'),
(19576,301,10,30152,900000,0,0,0,0x008,1,0,0,88,7752.3813,78.36928,1009.4261,5.497786998748779296,'summon 30152'),
(19576,302,35,5,5,0,29368,30,7,0,0,0,0,0,0,0,0,'send event 5');
DELETE FROM conditions WHERE condition_entry = 21143;
INSERT INTO conditions (condition_entry, type, value1, value2, value3, value4, flags, comments) VALUES
(21143,1,56220,0,0,0,2,'');
-- c.29368 Valduran the Stormborn
UPDATE creature SET spawntimesecsmin = 60, spawntimesecsmax = 60 WHERE id = 29368;
-- c.29801 Bouldercrag the Rockshaper
-- c.30152 Bruor Ironbane
DELETE FROM creature_movement_template WHERE Entry IN (29801,30152);
INSERT INTO creature_movement_template (`Entry`, `pathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`) VALUES
-- 29801
(29801,1,1,7750.3525,76.93343,1009.4261,2.129301786422729492,100,2980101),
(29801,1,2,7729.189,107.10098,1010.1613,100,0,0),
(29801,1,3,7725.791,106.919754,1010.6357,2.12,300000,2980102),
-- 30152
(30152,1,1,7752.3813,78.36928,1009.4261,5.497786998748779296,100,2980101),
(30152,1,2,7730.574,108.27748,1010.0541,100,0,0),
(30152,1,3,7732.2256,111.52063,1010.6357,2.12,300000,3015201);
DELETE FROM dbscripts_on_creature_movement WHERE id IN (2980101,2980102,3015201);
INSERT INTO dbscripts_on_creature_movement (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
-- 2980101
(2980101,1,29,3,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'NpcFlags removed'),
(2980101,2,22,1770,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'temp faction'),
-- 2980102
(2980102,1,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,1.83,'change orientation'),
(2980102,2000,1,25,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'),
(2980102,3000,0,0,0,0,0,0,0x004,30891,0,0,0,0,0,0,0,'say'),
(2980102,6100,1,333,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'),
-- 3015201
(3015201,1,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,2.60,'change orientation'),
(3015201,6000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'),
(3015201,6100,0,0,0,0,0,0,0x004,30893,0,0,0,0,0,0,0,'say'), -- 01:56:44.000
(3015201,10000,1,15,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:56:48.000
(3015201,10001,1,333,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'),
(3015201,10100,0,0,0,0,0,0,0x004,30894,0,0,0,0,0,0,0,'say'), -- 01:56:48.000
(3015201,12000,35,6,20,0,0,0,0x004,0,0,0,0,0,0,0,0,'send event 6');
DELETE FROM dbscripts_on_relay WHERE id IN (21277,21278,21279);
INSERT INTO dbscripts_on_relay (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
-- 21277
(21277,1,1,11,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - emote'),
(21277,1000,0,0,0,0,0,0,0x004,30895,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - say'), -- 01:56:50.000
(21277,7000,1,274,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - emote'), -- 01:56:56.000
(21277,8000,0,0,0,0,0,0,0x004,30896,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - say'), -- 01:56:57.000
(21277,14000,15,61361,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - cast 61361'), -- 01:57:03.000
(21277,15000,48,256,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - remove unitFlags'),
(21277,16000,35,5,100,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Valduran the Stormborn 29368 EAI - send event 5'),
-- 21278
(21278,1,3,0,0,2,0,0,0x004,0,0,0,0,7725.791,106.919754,1010.6357,1.832595705986022949,'Part of Bouldercrag the Rockshaper 29801 EAI - move'),
(21278,4000,1,25,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Bouldercrag the Rockshaper 29801 EAI - emote'), -- 01:57:27.000
(21278,4100,0,0,0,0,0,0,0x004,33052,0,0,0,0,0,0,0,'Part of Bouldercrag the Rockshaper 29801 EAI - say'),
(21278,14000,18,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Bouldercrag the Rockshaper 29801 EAI - despawn'),
-- 21279
(21279,1,3,0,0,2,0,0,0x004,0,0,0,0,7732.2256,111.52063,1010.6357,2.600540637969970703,'Part of Bruor Ironbane 30152 EAI - move'),
(21279,7000,1,25,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Bruor Ironbane 30152 EAI - emote'), -- 01:57:30.000
(21279,7100,0,0,0,0,0,0,0x004,33053,0,0,0,0,0,0,0,'Part of Bruor Ironbane 30152 EAI - say'),
(21279,14000,18,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Bruor Ironbane 30152 EAI - despawn');
DELETE FROM spell_target_position WHERE Id IN(61361);
INSERT INTO spell_target_position VALUES
(61361,571,7724.56,115.114,1010.64,5.235988140106201171);
