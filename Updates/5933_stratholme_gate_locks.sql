-- Stratholme: gates with the Key to the City lock stay locked until opened with the key or a lockpick
-- Evidence found: all of them have GO_FLAG_LOCKED and GO_FLAG_NODESPAWN (34) until opened, like King's Square Gate 175352
UPDATE `gameobject_template` SET `flags` = 34 WHERE `entry` IN (
175353, -- King's Square Gate
175356, -- Gauntlet Gate
175357); -- Gauntlet Gate
