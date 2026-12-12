-- Alterac Valley: Contested Banner 179286, put on a graveyard the Alliance assaults, is clicked by the Horde to defend it
-- Evidence found: Horde players open it with Opening 21651; it is created without GO_FLAG_IN_USE (flags 0), like the Horde one 179287
UPDATE `gameobject_template` SET `flags` = 0 WHERE `entry` = 179286;
