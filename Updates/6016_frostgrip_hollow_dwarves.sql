-- Frostgrip's Hollow: add the missing Stormforged Loreseekers 29843 and Stormforged Pillagers 29586
-- Fixes cmangos/issues#3372
-- Respawn time and phaseMask as the spawns already there (Loreseeker 1, Pillager 5).
DELETE FROM `creature` WHERE `guid` BETWEEN 537051 AND 537063;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(537051, 29843, 571, 1, 1, 6919.63, 23.92, 797.37, 2.62, 300, 300, 0, 0),
(537052, 29843, 571, 1, 1, 6921.62, 7.68, 801.15, 4.33, 300, 300, 0, 0),
(537053, 29843, 571, 1, 1, 6896.48, 14.37, 797.76, 0.58, 300, 300, 0, 0),
(537054, 29843, 571, 1, 1, 6912.18, 53.54, 797.61, 4.01, 300, 300, 0, 0),
(537055, 29843, 571, 1, 1, 7010.22, 61.93, 812.81, 1.54, 300, 300, 0, 0),
(537056, 29843, 571, 1, 1, 6879.28, 35.16, 795.24, 3.48, 300, 300, 5, 1),
(537057, 29586, 571, 1, 5, 7049.64, -27.82, 808.53, 3.09, 300, 300, 0, 0),
(537058, 29586, 571, 1, 5, 6905.33, -12.23, 801.88, 0.44, 300, 300, 0, 0),
(537059, 29586, 571, 1, 5, 6935.86, 40.70, 796.53, 3.47, 300, 300, 0, 0),
(537060, 29586, 571, 1, 5, 6886.12, 65.43, 794.30, 4.76, 300, 300, 0, 0),
(537061, 29586, 571, 1, 5, 6944.98, 109.52, 811.03, 5.06, 300, 300, 0, 0),
(537062, 29586, 571, 1, 5, 6954.64, 55.06, 816.72, 0.12, 300, 300, 0, 0),
(537063, 29586, 571, 1, 5, 7005.69, 80.52, 811.87, 4.10, 300, 300, 0, 2);

-- Stormforged Pillager 537063: walks a loop of nine points in front of the cave
-- WaitTime at points 3, 7 and 9: 5, 10 and 5 s, inside the retail ranges (2.4 to 8.2 s, 8.7 to 11.8 s, 4.2 to 5 s or more).
-- No orientation at the points: the retail moves end without a turn.
DELETE FROM `creature_movement` WHERE `Id` = 537063;
INSERT INTO `creature_movement` (`Id`, `Point`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `WaitTime`, `ScriptId`) VALUES
(537063, 1, 7005.69, 80.52, 811.87, 100, 0, 0),
(537063, 2, 6998.13, 79.33, 813.79, 100, 0, 0),
(537063, 3, 6998.62, 77.56, 813.65, 100, 5000, 0),
(537063, 4, 6996.95, 73.85, 813.38, 100, 0, 0),
(537063, 5, 7007.67, 71.52, 810.58, 100, 0, 0),
(537063, 6, 7017.05, 75.97, 812.20, 100, 0, 0),
(537063, 7, 7014.22, 76.58, 813.35, 100, 10000, 0),
(537063, 8, 7018.57, 82.14, 813.21, 100, 0, 0),
(537063, 9, 7011.63, 88.94, 813.23, 100, 5000, 0);
