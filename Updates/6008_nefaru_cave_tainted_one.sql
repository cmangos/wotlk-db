-- Duskwood: Nightbane Tainted Ones 920 of Nefaru's cave
-- Fixes cmangos/issues#4179
-- One Tainted One at the back of the cave
DELETE FROM `creature` WHERE `guid` = 98912;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(98912, 920, 0, 1, 1, -11215.17, -872.51, 78.99, 4.47, 300, 300, 2, 1);
-- No Tainted One on the spot of Nefaru 534: that spot stays empty when Nefaru is elsewhere
DELETE FROM `creature` WHERE `guid` = 4975;
