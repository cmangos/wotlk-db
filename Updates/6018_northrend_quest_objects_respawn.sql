-- Northrend quest objects and creatures taken from a spawn group come back a few seconds later on a free spot of the group
-- Part of cmangos/issues#4236
-- RespawnOverrideMin/Max (seconds) is the respawn delay of a taken spot; when it ends, a free spot of the group, the same or another, spawns.
-- Delays seen after a take: 1-5 s (Dead Thornwood, Chunk of Saronite, Venture Co. Spare Parts), 1-6 s (Mature Water-Poppy, Charred Wreckage),
-- 1-7 s (Glinting Dirt), 1-18 s (Aged Dalaran Limburger: under 1 s or 12-18 s).
-- Drakkari Corpse, Zol'Maz Stronghold Cache, Ancient Elven Masonry and Pile of Bones are seen too few times (2-6 s): 1-6 s guessed from the others.
UPDATE `spawn_group` SET `RespawnOverrideMin` = 1, `RespawnOverrideMax` = 5 WHERE `Id` IN (30002, 30007, 32537); -- Dead Thornwood, Chunk of Saronite, Venture Co. Spare Parts
UPDATE `spawn_group` SET `RespawnOverrideMin` = 1, `RespawnOverrideMax` = 6 WHERE `Id` IN (30003, 33001); -- Mature Water-Poppy, Charred Wreckage
UPDATE `spawn_group` SET `RespawnOverrideMin` = 1, `RespawnOverrideMax` = 7 WHERE `Id` = 32576; -- Glinting Dirt
UPDATE `spawn_group` SET `RespawnOverrideMin` = 1, `RespawnOverrideMax` = 18 WHERE `Id` = 33708; -- Aged Dalaran Limburger
UPDATE `spawn_group` SET `RespawnOverrideMin` = 1, `RespawnOverrideMax` = 6 WHERE `Id` IN (30010, 30019, 33600, 34104); -- Drakkari Corpse, Zol'Maz Stronghold Cache, Ancient Elven Masonry, Pile of Bones (guessed)
