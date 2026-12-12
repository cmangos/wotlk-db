-- Remove gossip flag changes from Short John Mithril
DELETE FROM `dbscripts_on_creature_movement` WHERE `command`=29 AND `id` IN (1450801, 1450803);
UPDATE `creature_movement_template` SET `Comment`='Short John Mithril - Yell 1' WHERE `Entry`=14508 AND `Point`=1;
UPDATE `creature_movement_template` SET `Comment`='Short John Mithril - Run Off, MovementType 0' WHERE `Entry`=14508 AND `Point`=35;
