-- q.11611 'Taken by the Scourge': freed soldiers
-- Fixes cmangos/issues#1551
-- Nerub'ar Victim 25284: the soldier is summoned by a triggered cast, so a second soldier of the same kind does not dismiss the first
UPDATE `dbscripts_on_creature_death` SET `datalong2` = 1 WHERE `id` = 25284 AND `command` = 15;
-- Dispel Freed Soldier Debuff 45522, cast by the soldier when it leaves: removes one stack of Freed Soldier Debuff 45523 from its master
DELETE FROM `dbscripts_on_spell` WHERE `id` = 45522;
INSERT INTO `dbscripts_on_spell` (`id`, `delay`, `priority`, `command`, `datalong`, `datalong2`, `datalong3`, `buddy_entry`, `search_radius`, `data_flags`, `dataint`, `dataint2`, `dataint3`, `dataint4`, `x`, `y`, `z`, `o`, `comments`) VALUES
(45522, 0, 0, 14, 45523, 2, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Dispel Freed Soldier Debuff - Remove one stack of Freed Soldier Debuff from the master');
-- Warsong Hold Mage 25420: farewell texts
DELETE FROM `dbscript_random_templates` WHERE `id` = 20397;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(20397, 0, 24617, 0, '25420 - Random (Q.11611) Texts'),
(20397, 0, 24618, 0, '25420 - Random (Q.11611) Texts');
