-- q.13285 'Forging the Keystone'
-- missing objects added
DELETE FROM `gameobject_template` WHERE `entry` IN (193590,193591,193592,193593,193594);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `OpeningText`, `ClosingText`, `faction`, `flags`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`,`ScriptName`) VALUES 
(193590, 5, 8313, 'TOI Sigil 1', '', '', '', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,''),
(193591, 5, 8314, 'TOI Sigil 2', '', '', '', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,''),
(193592, 5, 8315, 'TOI Sigil 3', '', '', '', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,''),
(193593, 5, 8316, 'TOI Sigil 4', '', '', '', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,''),
(193594, 5, 8317, 'TOI Sigil 5', '', '', '', 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,'');
DELETE FROM game_event_gameobject WHERE guid BETWEEN 521378 AND 521382;
DELETE FROM gameobject_battleground WHERE guid BETWEEN 521378 AND 521382;
DELETE FROM gameobject WHERE guid BETWEEN 521378 AND 521382;
INSERT INTO gameobject (guid, id, map, spawnMask, phaseMask, position_x, position_y, position_z, orientation, rotation0, rotation1, rotation2, rotation3, spawntimesecsmin, spawntimesecsmax) VALUES
-- o.193590 TOI Sigil 1
(521378,193590,571,1,1,7860.2734,-1383.6216,1538.3024,4.6251235,0,0,-0.73727703,0.6755905,-38,-38),
-- o.193591 TOI Sigil 2
(521379,193591,571,1,1,7875.6704,-1387.2661,1538.3229,3.9095414,0,0,-0.92718315,0.3746083,-34,-34),
-- o.193592 TOI Sigil 3
(521380,193592,571,1,1,7879.212,-1401.1754,1538.2789,2.967041,0,0,0.9961939,0.08716504,-28,-28),
-- o.193593 TOI Sigil 4
(521381,193593,571,1,1,7868.9443,-1411.1799,1538.2133,2.1118479,0,0,0.8703556,0.4924237,-24,-24),
-- o.193594 TOI Sigil 5
(521382,193594,571,1,1,7855.1104,-1406.8385,1538.4202,1.1519164,0,0,0.54463863,0.83867085,-19,-19);
-- c.31810 Brann Bronzebeard
DELETE FROM creature_addon WHERE guid = 537067;
DELETE FROM creature_movement WHERE Id = 537067;
DELETE FROM game_event_creature WHERE guid = 537067;
DELETE FROM game_event_creature_data WHERE guid = 537067;
DELETE FROM creature_battleground WHERE guid = 537067;
DELETE FROM creature_linking WHERE guid = 537067
OR master_guid = 537067;
DELETE FROM creature WHERE guid = 537067;
INSERT INTO creature (guid, id, map, spawnMask, phaseMask, position_x, position_y, position_z, orientation, spawntimesecsmin, spawntimesecsmax, spawndist, MovementType) VALUES
(537067,31810,571,1,1,7850.829,-1393.3438,1534.1427,5.8817596435546875,120,120,0,0);
DELETE FROM creature_template_addon WHERE entry = 31810;
INSERT INTO creature_template_addon (entry, mount, stand_state, sheath_state, pvp_flags, emote, moveflags, auras) VALUES
(31810,0,0,1,1,0,0,'54500');
UPDATE creature_template SET Faction = 35, MinLevel = 80, MaxLevel = 80, NpcFlags = 3, UnitFlags = 33536, UnitClass = 1, GossipMenuId = 10124, EquipmentTemplateId = 2, MovementType = 0 WHERE entry IN (31810);
DELETE FROM `gossip_menu` WHERE `entry` IN (10124);
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES
(10124, 13641, 0, 0);
DELETE FROM gossip_menu_option WHERE menu_id IN (10124);
INSERT INTO gossip_menu_option (menu_id, id, option_icon, option_text, option_broadcast_text, option_id, npc_option_npcflag, action_menu_id, action_poi_id, action_script_id, box_coded, box_money, box_text, box_broadcast_text, condition_id) VALUES
(10124,0,0,'I\'m ready, Brann. Let\'s make the keystone.',32371,1,1,0,0,1012401,0,0,NULL,0,0);
DELETE FROM dbscripts_on_gossip WHERE id IN (1012401);
INSERT INTO dbscripts_on_gossip (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(1012401,1,29,3,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'remove NpcFlags'),
(1012401,2,21,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'active'),
(1012401,10,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'),
(1012401,100,0,0,0,0,0,0,0,32385,0,0,0,0,0,0,0,'say'),
(1012401,500,10,31814,55000,0,0,0,6|0x008,0,0,0,0,7863.4297,-1396.5853,1538.076,2.94960641860961914,'summon 31814'),
(1012401,1000,3,0,0,0,0,0,0x004,0,0,0,0,7861.492,-1396.3774,1534.148,100,'move'), -- 22:27:35.943
(1012401,6000,1,233,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 22:27:40.813
(1012401,12000,1,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'reset emote'),
(1012401,13000,35,5,10,0,0,0,0,0,0,0,0,0,0,0,0,'send event 5'),
(1012401,50000,1,5,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 22:28:24.454
(1012401,51000,0,0,0,0,0,0,0,32391,0,0,0,0,0,0,0,'say'),
(1012401,56000,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,2.932153224945068359,'move'), -- 22:28:30.914
(1012401,58000,1,66,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 22:28:32.528
(1012401,58100,0,0,0,0,0,0,0,32393,0,0,0,0,0,0,0,'say'),
(1012401,59000,25,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'run on'),
(1012401,64500,3,0,0,0,0,0,0x004,0,0,0,0,7799.906,-1413.5616,1534.8367,100,'move'), -- 22:28:39.015
(1012401,73500,18,100,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'despawn'), -- 22:28:48.728
(1012401,73501,21,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'unactive');
-- c.31814 A Distant Voice
DELETE FROM dbscripts_on_relay WHERE id IN (21280);
INSERT INTO dbscripts_on_relay (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(21280,1,15,58854,0,0,0,0,6,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: cast spell 58854'),
(21280,2,0,0,0,0,0,0,2,32386,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: say'), -- 22:27:47.790
(21280,500,9,521378,38,0,0,0,0,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: respawn object'),
(21280,6000,0,0,0,0,0,0,2,32387,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: say'), -- 22:27:53.854
(21280,9000,9,521379,34,0,0,0,0,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: respawn object'), -- 22:27:56.578 22:28:30.099
(21280,12500,0,0,0,0,0,0,2,32388,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: say'), -- 22:28:00.322
(21280,17000,9,521380,28,0,0,0,0,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: respawn object'), -- 22:28:05.063 22:28:33.341
(21280,18500,0,0,0,0,0,0,2,32389,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: say'), -- 22:28:06.782
(21280,25000,0,0,0,0,0,0,2,32390,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: say'), -- 22:28:13.239
(21280,25300,9,521381,24,0,0,0,0,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: respawn object'), -- 22:28:13.545 22:28:37.005
(21280,33000,15,58854,0,0,0,0,6,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: cast spell 58854'), -- 22:28:21.217
(21280,33400,9,521382,19,0,0,0,0,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: respawn object'), -- 22:28:21.617 22:28:40.233
(21280,35000,31,31810,50,0,0,0,6,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: quest check'),
(21280,35000,34,20193,0,0,0,0,2,0,0,0,0,0,0,0,0,'terminate if: All Players in Group are Dead OR NOT Within 40y of Source'),
(21280,36000,8,31810,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of A Distant Voice 31814 EAI: q. credit'); -- 22:28:24.454
-- s. 54502 See Quest Invisibility 1
DELETE FROM spell_area WHERE spell = 54502 AND area = 4466;
INSERT INTO spell_area (spell, area, quest_start, quest_start_active, quest_end, condition_id, aura_spell, racemask, gender, autocast) VALUES
(54502,4466,13285,1,13285,0,0,0,2,1);
