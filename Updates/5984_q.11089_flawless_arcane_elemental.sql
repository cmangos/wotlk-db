-- q.11089 'The Soul Cannon of Reth'hedron'
-- Flawless Arcane Elemental 23100 is summoned immune to players (UNIT_FLAG_IMMUNE_TO_PLAYER) by script 2310201 of the Terokkar Trigger 23102,
-- which then starts relay 10090 on it: the elemental speaks to Sar'this 23093 and channels White Beam at it until Sar'this dies,
-- then loses that flag, so that it can be fought for the Flawless Arcane Essence 32822.
DELETE FROM dbscripts_on_creature_movement WHERE id = 2310201 AND command = 45;
INSERT INTO dbscripts_on_creature_movement (id, delay, priority, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(2310201, 9000, 0, 45, 10090, 0, 0, 23100, 100, 0x004, 0, 0, 0, 0, 0, 0, 0, 0, 'Start relay script at Flawless Arcane Elemental');

DELETE FROM dbscripts_on_relay WHERE id = 10090;
INSERT INTO dbscripts_on_relay (id, delay, priority, command, datalong, datalong2, datalong3, buddy_entry, search_radius, data_flags, dataint, dataint2, dataint3, dataint4, x, y, z, o, comments) VALUES
(10090, 1000, 0, 0, 0, 0, 0, 23093, 100, 0x002, 20970, 0, 0, 0, 0, 0, 0, 0, 'Flawless Arcane Elemental say at Sarthis'),
(10090, 3000, 0, 15, 35519, 0, 0, 23093, 100, 0x002, 0, 0, 0, 0, 0, 0, 0, 0, 'Flawless Arcane Elemental cast White Beam at Sarthis'),
(10090, 7000, 0, 15, 5, 0, 0, 23093, 100, 0x007, 0, 0, 0, 0, 0, 0, 0, 0, 'Flawless Arcane Elemental instakill Sarthis'),
(10090, 7000, 0, 47, 3, 0, 0, 0, 0, 0x000, 0, 0, 0, 0, 0, 0, 0, 0, 'Flawless Arcane Elemental interrupt channel'),
(10090, 7000, 0, 48, 256, 0, 0, 0, 0, 0x000, 0, 0, 0, 0, 0, 0, 0, 0, 'Flawless Arcane Elemental remove unitflag 256');
