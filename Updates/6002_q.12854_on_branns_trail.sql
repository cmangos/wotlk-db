-- q.12854 'On Brann's Trail': Archaeologist Andorin 29650 reads Brann's note on turn-in, texts 30324 and 30325 guessed
-- Fixes cmangos/issues#3202
DELETE FROM `dbscripts_on_quest_end` WHERE `id` = 12854;
INSERT INTO `dbscripts_on_quest_end` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(12854, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30322, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Say Text'),
(12854, 0, 1, 1, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Emote OneShotExclamation'),
(12854, 5000, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Emote OneShotTalk'),
(12854, 5000, 1, 0, 0, 0, 0, 0, 0, 0, 30323, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Say Text'),
(12854, 10000, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Emote OneShotTalk'),
(12854, 10000, 1, 0, 0, 0, 0, 0, 0, 0, 30324, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Say Text'),
(12854, 15000, 0, 1, 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Emote OneShotPoint'),
(12854, 15000, 1, 0, 0, 0, 0, 0, 0, 0, 30325, 0, 0, 0, 0, 0, 0, 0, 'On Brann\'s Trail: Archaeologist Andorin - Say Text');
UPDATE `quest_template` SET `CompleteScript` = 12854 WHERE `entry` = 12854;
