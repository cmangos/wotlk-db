-- q.13007 The Iron Colossus
-- o.192262 Jormungar Control Orb
DELETE FROM game_event_gameobject WHERE guid BETWEEN 521376 AND 521377;
DELETE FROM gameobject_battleground WHERE guid BETWEEN 521376 AND 521377;
DELETE FROM gameobject WHERE guid BETWEEN 521376 AND 521377;
INSERT INTO gameobject (guid, id, map, spawnMask, phaseMask, position_x, position_y, position_z, orientation, rotation0, rotation1, rotation2, rotation3, spawntimesecsmin, spawntimesecsmax) VALUES
(521376,192262,571,1,8,8497.219,-90.90104,789.2875,0.139624491333961486,0,0,0.069755554,0.99756414,300,300),
(521377,192262,571,1,8,8502.872,-27.376736,787.89404,2.879789113998413085,0,0,0.9914446,0.13052827,300,300);
-- missing creatures - phase 8
DELETE FROM creature_addon WHERE guid IN (533804,533806,533808,533809,536590,536629);
DELETE FROM creature_movement WHERE Id IN (533804,533806,533808,533809,536590,536629);
DELETE FROM game_event_creature WHERE guid IN (533804,533806,533808,533809,536590,536629);
DELETE FROM game_event_creature_data WHERE guid IN (533804,533806,533808,533809,536590,536629);
DELETE FROM creature_battleground WHERE guid IN (533804,533806,533808,533809,536590,536629);
DELETE FROM creature_linking WHERE guid IN (533804,533806,533808,533809,536590,536629)
OR master_guid IN (533804,533806,533808,533809,536590,536629);
DELETE FROM creature WHERE guid IN (533804,533806,533808,533809,536590,536629);
INSERT INTO creature (guid, id, map, spawnMask, phaseMask, position_x, position_y, position_z, orientation, spawntimesecsmin, spawntimesecsmax, spawndist, MovementType) VALUES
-- c.30322 Earthen Jormungar Handler
(533804,30322,571,1,8,8498.779,-46.037544,788.89465,2.530727386474609375,300,300,0,0),
(533806,30322,571,1,8,8502.616,-111.30784,790.1764,3.054326057434082031,300,300,0,0),
(533808,30322,571,1,8,8505.469,-86.253204,787.3395,3.281219005584716796,300,300,0,0),
(533809,30322,571,1,8,8511.335,-25.975368,787.3907,2.984513044357299804,300,300,0,0),
-- c.30301 Tamed Jormungar
(536590,30301,571,1,8,8497.783,-99.02506,786.5277,3.01941967010498046,300,300,0,0),
(536629,30301,571,1,8,8500.173,-34.589573,786.7903,2.705260276794433593,300,300,0,0);
UPDATE creature_template SET Faction = 113, MinLevel = 79, MaxLevel = 80, UnitClass = 2, SpeedWalk = (15 / 2.5), SpeedRun = (15 / 7), UnitFlags = 768, MovementType = 0 WHERE entry IN (30301);
UPDATE creature_template SET Faction = 1770, MinLevel = 79, MaxLevel = 80, UnitClass = 2, SpeedWalk = (2.5 / 2.5), SpeedRun = (6.944439888000488281 / 7), NpcFlags = 1, UnitFlags = 768, GossipMenuId = 10883, EquipmentTemplateId = 1003, MovementType = 0 WHERE entry IN (30322);
DELETE FROM `gossip_menu` WHERE `entry` IN (10883);
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`) VALUES
(10883, 15119, 0, 0);
DELETE FROM npc_text_broadcast_text WHERE Id IN(15119);
INSERT INTO npc_text_broadcast_text(Id,Prob0,BroadcastTextId0) VALUES
(15119,1,36974);
DELETE FROM npc_text WHERE id IN (15119);
-- c.29390 Snowdrift Jormungar
UPDATE creature SET phaseMask = 1 WHERE id = 29390;
-- c.30300 Iron Colossus
UPDATE creature_template SET Faction = 1771, MinLevel = 80, MaxLevel = 80, UnitClass = 1, SpeedWalk = (7 / 2.5), SpeedRun = (11.1111001968383789 / 7), UnitFlags = 32832, DamageMultiplier = 2.5, MovementType = 0 WHERE entry IN (30300);
UPDATE creature SET position_x = 8135.9385, position_y = -97.010635, position_z = 855.1074, orientation = 0, spawndist = 0, MovementType = 4 WHERE id = 30300;
DELETE FROM creature_movement_template WHERE Entry IN (30300);
INSERT INTO creature_movement_template (`Entry`, `pathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`) VALUES
(30300,0,1,8135.9385,-97.010635,855.1074,100,0,0),
(30300,0,2,8105.099,-101.77165,856.5627,100,0,0),
(30300,0,3,8061.8423,-114.37348,861.1401,100,0,0),
(30300,0,4,7974.941,-141.68066,867.5902,100,0,0),
(30300,0,5,7939.9478,-162.78352,867.42694,100,0,0),
(30300,0,6,7906.3716,-186.81114,870.4919,100,0,0);
-- missing data

-- PET
-- c.30301 Tamed Jormungar - summoned from spell
UPDATE creature_template SET StaticFlags2 = StaticFlags2|0x00000400, SpellList = 0, CharmedSpellList = 3030101 WHERE Entry = 30301;
DELETE FROM creature_template_spells WHERE entry = 30301;
DELETE FROM creature_spell_list_entry WHERE Id IN(3030101,3030102);
INSERT INTO creature_spell_list_entry(Id, Name, ChanceSupportAction, ChanceRangedAttack) VALUES
(3030101,'Tamed Jormungar 30301 - charmed Spells - Emerged', 0, 0),
(3030102,'Tamed Jormungar 30301 - charmed Spells - Submerged', 0, 0);
DELETE FROM creature_spell_list WHERE Id IN(3030101,3030102);
INSERT INTO creature_spell_list(Id, Position, SpellId, Flags, CombatCondition, TargetId, ScriptId, Availability, Probability, InitialMin, InitialMax, RepeatMin, RepeatMax, Comments) VALUES
-- Emerged
('3030101','0','56504','0','-1','0','0','100','1','0','0','0','0','Tamed Jormungar 30301 - Submerge'),
('3030101','1','56513','0','-1','0','0','100','1','0','0','2000','2000','Tamed Jormungar 30301 - Jormungar Strike'),
('3030101','2','56524','0','-1','0','0','100','1','0','0','6000','6000','Tamed Jormungar 30301 - Acid Breath'),
-- Submerged
('3030102','0','56508','0','-1','0','0','100','1','0','0','0','0','Tamed Jormungar 30301 - Emerge');
-- spells
DELETE FROM dbscripts_on_spell WHERE id IN (56504,56508,37751);
INSERT INTO dbscripts_on_spell (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
-- 56504
(56504,1,15,37751,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'cast 37751'),
(56504,100,15,56512,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'cast 56512'),
(56504,150,48,768,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'unitflags removed'),
-- 56508
(56508,1,15,37752,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'cast 37752'),
(56508,100,14,56512,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'remove 56512'),
(56508,150,48,768,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'unitflags removed');
UPDATE `broadcast_text` SET `ChatTypeID` = 3 WHERE `Id` IN (33086);
