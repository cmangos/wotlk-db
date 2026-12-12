-- q.12980 'The Armor's Secrets'
-- c.30190 Attendant Tock
UPDATE creature_template SET SpeedWalk = (2.5 / 2.5), SpeedRun = (6.944439888000488281 / 7), GossipMenuId = 9880 WHERE Entry = 30190;
UPDATE creature SET spawntimesecsmin = 20, spawntimesecsmax = 20 WHERE id = 30190;
DELETE FROM `gossip_menu` WHERE `entry` IN (9880);
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES
(9880, 13703, 0, 0);
DELETE FROM npc_text_broadcast_text WHERE Id IN(13703);
INSERT INTO npc_text_broadcast_text(Id,Prob0,BroadcastTextId0) VALUES
(13703,1,30865);
DELETE FROM npc_text WHERE id IN (13703);
DELETE FROM gossip_menu_option WHERE menu_id IN (9880);
INSERT INTO gossip_menu_option (menu_id, id, option_icon, option_text, option_broadcast_text, option_id, npc_option_npcflag, action_menu_id, action_poi_id, action_script_id, box_coded, box_money, box_text, box_broadcast_text, condition_id) VALUES
(9880,0,0,'I found this strange armor plate. Can you tell me more about it?',30866,1,1,0,0,988001,0,0,NULL,0,21142);
DELETE FROM conditions WHERE condition_entry BETWEEN 21140 AND 21142;
INSERT INTO conditions (condition_entry, `type`, value1, value2, value3, flags, comments) VALUES
(21140,9,12980,0,0,0,''),
(21141,8,12980,0,0,1,''),
(21142,-1,21141,21140,0,0,'');
DELETE FROM dbscripts_on_gossip WHERE id IN (988001);
INSERT INTO dbscripts_on_gossip (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(988001,1,15,56185,0,0,0,0,0,0,0,0,0,0,0,0,0,'');
DELETE FROM dbscripts_on_event WHERE id IN (19558);
INSERT INTO dbscripts_on_event (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(19558,1,20,2,1,0,30190,30,7,0,0,0,0,0,0,0,0,''),
(19558,2,9,521375,80,0,0,0,0,0,0,0,0,0,0,0,0,'resp object'),
(19558,75000,31,30190,50,0,0,0,0,0,0,0,0,0,0,0,0,'q credit protection'),
(19558,76000,8,30190,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Q credit');
DELETE FROM creature_movement_template WHERE Entry = 30190;
INSERT INTO creature_movement_template (`Entry`, `pathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`) VALUES
(30190,1,1,8266.422,-437.11014,970.6813,100,7000,3019001),
(30190,1,2,8258.614,-433.23074,970.91016,100,2000,3019002), -- jump
(30190,1,3,8260.807,-428.85135,976.1391,4.188790321350097656,60000,3019003), -- 01:53:08.000
(30190,1,4,8260.807,-428.85135,976.1391,4.188790321350097656,1000,3019004), -- jump
(30190,1,5,8256.75,-433.488,970.583,4.188790321350097656,10000,3019005);
DELETE FROM dbscripts_on_creature_movement WHERE id IN (3019001,3019003,3019005);
INSERT INTO dbscripts_on_creature_movement (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
-- 3019001
(3019001,1,21,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'active'),
(3019001,2,29,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'NpcFlags removed'), -- 01:52:55.000
(3019001,3,1,275,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:52:59.000
(3019001,4,0,0,0,0,0,0,0x004,30847,0,0,0,0,0,0,0,'say'),
(3019001,4000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:03.000
(3019001,5000,0,0,0,0,0,0,0x004,30848,0,0,0,0,0,0,0,'say'), -- 01:53:04.000
(3019001,6000,25,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'RUN ON'),
-- 3019003
(3019003,1000,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,4.188790321350097656,'set orientation'),
(3019003,2000,42,0,0,0,0,0,0x004,35664,0,0,0,0,0,0,0,'temp equip'), -- 01:53:10.000
(3019003,3000,28,8,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'kneel'), -- 01:53:11.000
(3019003,8000,28,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'stand'), -- 01:53:16.000
(3019003,9000,1,233,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:17.000
(3019003,15000,1,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'reset emote'), -- 01:53:23.000
(3019003,15001,0,0,0,0,0,0,0x004,30849,0,0,0,0,0,0,0,'say'), -- 01:53:23.000
(3019003,21000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:29.000
(3019003,21001,0,0,0,0,0,0,0x004,30850,0,0,0,0,0,0,0,'say'),
(3019003,28000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:36.000
(3019003,28001,0,0,0,0,0,0,0x004,30851,0,0,0,0,0,0,0,'say'),
(3019003,35000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:43.000
(3019003,35001,0,0,0,0,0,0,0x004,30854,0,0,0,0,0,0,0,'say'),
(3019003,41000,1,6,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:49.000
(3019003,41001,0,0,0,0,0,0,0x004,30859,0,0,0,0,0,0,0,'say'),
(3019003,47000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:53:54.000
(3019003,47001,0,0,0,0,0,0,0x004,30860,0,0,0,0,0,0,0,'say'),
(3019003,53000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:54:00.000
(3019003,53001,0,0,0,0,0,0,0x004,30867,0,0,0,0,0,0,0,'say'),
-- 3019005
(3019005,1000,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,4.188790321350097656,'set orientation'),
(3019005,2000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 01:54:09.000
(3019005,2001,0,0,0,0,0,0,0x004,30861,0,0,0,0,0,0,0,'say'), -- credit here also
(3019005,7900,21,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'unactive'),
(3019005,8000,18,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'despawn');
DELETE FROM dbscripts_on_creature_movement WHERE id IN (3019002,3019004);
INSERT INTO dbscripts_on_creature_movement (id,delay,priority,command,datalong,datalong2,datalong3,buddy_entry,search_radius,data_flags,dataint,dataint2,dataint3,dataint4,datafloat,x,y,z,o,speed,condition_id,comments) VALUES
(3019002,1,0,20,15,0,0,0,0,0x004,0,0,0,0,8,8260.807,-428.85135,976.1391,4.188790321350097656,17,0,'jump'),
(3019004,1,0,20,15,0,0,0,0,0x004,0,0,0,0,5,8256.75,-433.488,970.583,4.188790321350097656,17,0,'jump');
