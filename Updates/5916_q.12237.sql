-- q.12237 'Flight of the Wintergarde Defender' - fix
UPDATE creature_template SET StaticFlags2 = StaticFlags2|0x00000400, UnitFlags = 33555200, CharmedSpellList = 2725801 WHERE Entry = 27258;
DELETE FROM creature_template_spells WHERE entry = 27258;
DELETE FROM creature_spell_list_entry WHERE Id IN(2725801);
INSERT INTO creature_spell_list_entry(Id, Name, ChanceSupportAction, ChanceRangedAttack) VALUES
(2725801,'Wintergarde Gryphon 27258 - charmed Spells', 0, 0);
DELETE FROM creature_spell_list WHERE Id IN(2725801);
INSERT INTO creature_spell_list(Id, Position, SpellId, Flags, CombatCondition, TargetId, ScriptId, Availability, Probability, InitialMin, InitialMax, RepeatMin, RepeatMax, Comments) VALUES
('2725801','0','48363','0','-1','0','0','100','1','0','0','0','0','Wintergarde Gryphon 27258 - Rescue Villager'),
('2725801','1','48397','0','-1','0','0','100','1','0','0','0','0','Wintergarde Gryphon 27258 - Drop Off Villager'),
('2725801','2','54170','0','-1','0','0','100','1','0','0','0','0','Wintergarde Gryphon 27258 - Soar');
DELETE FROM creature_template_addon WHERE entry = 27258;
INSERT INTO creature_template_addon (entry, mount, stand_state, sheath_state, pvp_flags, emote, moveflags, auras) VALUES
(27258,0,0,1,0,0,0,'47433 48356');
DELETE FROM dbscripts_on_relay WHERE id BETWEEN 20383 AND 20386;
INSERT INTO dbscripts_on_relay (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(20383,10,25,1,0,0,0,0,2,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: Run ON'),
(20383,100,37,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: follow target'),
(20383,2000,25,0,0,0,0,0,2,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: Run OFF'),
(20383,3000,48,33554432,0,0,0,0,2,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: remove unitflags'),
(20384,10,0,20189,0,0,0,0,0,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: force Player to random say'),
(20385,10,14,43671,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: Run ON'),
(20386,10,34,20156,0,0,0,0,0x008,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: area check'),
(20386,100,15,51272,0,0,0,0,0,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: warning spell'),
(20386,1000,0,0,0,0,0,0,0,26372,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: warning'),
(20386,20000,34,20156,0,0,0,0,0x008,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: area check'),
(20386,20100,14,48365,0,0,0,0,0x004,0,0,0,0,0,0,0,0,'Part of Wintergarde Gryphon EAI: Player Drop');
DELETE FROM dbscripts_on_spell WHERE id = 48363;
INSERT INTO dbscripts_on_spell (id, delay, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(48363,10,35,5,0,0,0,0,0x004,0,0,0,0,0,0,0,0,''),
(48363,1000,46,43671,0,0,0,0,0x002,2,0,0,0,0,0,0,0,'cast 43671 with seat selection');
DELETE FROM conditions WHERE condition_entry BETWEEN 20153 AND 20156;
INSERT INTO conditions (condition_entry,type,value1,value2,value3,value4,flags) VALUE
(20153,4,4177,0,0,0,0),
(20154,4,4178,0,0,0,0),
(20155,4,4188,0,0,0,0),
(20156,-2,20155,20154,20153,0,1);
