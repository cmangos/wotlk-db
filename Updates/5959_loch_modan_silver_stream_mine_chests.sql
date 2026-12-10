-- Loch Modan (Silver Stream Mine): Battered Chests 106319
-- Pool 31211 spawns one chest at a time, on one of four spots: 300369 and 300370 at the mine entrance,
-- 300098 and 300099 at the camp north of the mine. It is not a sub-pool of the master pool 39907, so a looted
-- chest can come back on another of the four spots.
DELETE FROM `gameobject` WHERE `guid` IN (300098,300099);
INSERT INTO `gameobject` (`guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecsmin`, `spawntimesecsmax`) VALUES
(300098, 106319, 0, -4786.32, -2979.21, 323.46, 2.63544, 0.0, 0.0, 0.968147, 0.250381, 300, 900),
(300099, 106319, 0, -4781.68, -3033.98, 301.639, 2.37364, 0.0, 0.0, 0.927183, 0.374608, 300, 900);

DELETE FROM `pool_template` WHERE `entry` = 31211;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(31211, 1, 'Loch Modan (Silver Stream Mine) - Chest Pool');

DELETE FROM `pool_gameobject` WHERE `guid` IN (300098,300099);
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(300098, 31211, 0, 'Loch Modan (Silver Stream Mine) - Battered Chest (106319)'),
(300099, 31211, 0, 'Loch Modan (Silver Stream Mine) - Battered Chest (106319)');
