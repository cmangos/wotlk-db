-- q.12998 'The Heart of the Storm'
DELETE FROM dbscripts_on_go_template_use WHERE id IN (192181);
INSERT INTO dbscripts_on_go_template_use (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(192181,1,31,30299,100,0,0,0,0x008,0,0,0,0,0,0,0,0,'event check'),
(192181,100,10,30299,120000,0,0,0,0x008,0,0,0,0,7313.231,-711.5209,791.69165,5.619960308074951171,'summon 30299');
-- c.30299 Overseer Narvir
UPDATE creature_template SET Faction = 1954, MinLevel = 78, MaxLevel = 79, UnitClass = 2, SpeedWalk = (2.5 / 2.5), SpeedRun = (6.944439888000488281 / 7), UnitFlags = 768, EquipmentTemplateId = 749, MovementType = 2 WHERE entry IN (30299);
DELETE FROM creature_movement_template WHERE Entry IN (30299);
INSERT INTO creature_movement_template (`Entry`, `pathId`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`) VALUES
(30299,0,1,7313.231,-711.5209,791.69165,5.61996,100,3029901),
(30299,0,2,7312.406,-726.3165,791.6095,100,30000,3029902);
DELETE FROM dbscripts_on_creature_movement WHERE id IN (3029901,3029902);
INSERT INTO dbscripts_on_creature_movement (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
-- 3029901
(3029901,1,35,5,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'send event 5'),
-- 3029902
(3029902,1,35,6,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'send event 6'),
(3029902,1000,1,6,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:09.000
(3029902,1100,0,0,0,0,0,0,0x004,30972,0,0,0,0,0,0,0,'say'), -- 02:08:09.000
(3029902,7000,1,1,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:15.000
(3029902,7100,0,0,0,0,0,0,0x004,30973,0,0,0,0,0,0,0,'say'), -- 02:08:15.000
(3029902,10000,1,274,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:18.000
(3029902,13000,3,0,0,0,0,0,0x004,0,0,0,0,0,0,0,3.385938644409179687,'change orientation'), -- 02:08:21.000
(3029902,14000,1,69,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:22.000
(3029902,17000,1,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:25.000
(3029902,17100,40,0,0,0,192181,100,1,0,0,0,0,0,0,0,0,'despawn object'), -- 02:08:25.000
(3029902,18000,15,40163,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'emote'), -- 02:08:26.000
(3029902,19000,35,8,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'send event 8'),
(3029902,19100,18,0,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'despawn');
