-- Westfall: Battered Chests 106319 of the Saldean's Farm area and of Longshore
-- Fixes cmangos/issues#4281
-- Pools 31091 and 31093 spawn one chest at a time each, on one of their two spots. They are not sub-pools of a master pool.
DELETE FROM `pool_template` WHERE `entry` IN (31091,31093);
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(31091, 1, 'Westfall - Chest Pool'),
(31093, 1, 'Westfall (Longshore) - Chest Pool');
