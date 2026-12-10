-- q.11529 'Sorlof's Booty'
-- The Big Gun 24992 - the click is offered while the quest is taken and not rewarded
DELETE FROM npc_spellclick_spells WHERE npc_entry = 24992;
INSERT INTO npc_spellclick_spells (npc_entry, spell_id, quest_start, quest_start_active, quest_end, cast_flags, condition_id) VALUES
(24992, 45045, 11529, 1, 11529, 3, 0);
-- Big Cannon Assault Primer 45045: the player casts Big Gun Assault 45013 (2 sec cast) on The Big Gun 24992 (spell_script_target)
-- Big Gun Assault 45013: when Sorlof 24914 is alive within 200 yards of The Big Gun 24992, the gun fires Cannon Assault 45008 at Sorlof (spell_script_target)
DELETE FROM dbscripts_on_spell WHERE id IN (45045, 45013);
INSERT INTO dbscripts_on_spell (id, delay, priority, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(45045, 0, 0, 15, 45013, 0, 0, 0, 0, 0x008, 0, 0, 0, 0, 0, 0, 0, 0, 'Player - Cast Big Gun Assault'),
(45013, 0, 0, 31, 24914, 200, 0, 0, 0, 0x000, 0, 0, 0, 0, 0, 0, 0, 0, 'The Big Gun - Terminate Script if Sorlof is not alive within 200 yards'),
(45013, 0, 1, 15, 45008, 0, 0, 0, 0, 0x00A, 0, 0, 0, 0, 0, 0, 0, 0, 'The Big Gun - Cast Cannon Assault');
