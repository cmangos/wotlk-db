-- Ice Chests 187892 and 188124 of Ahune: one cloak of reference 40403, all five of equal chance
DELETE FROM `reference_loot_template` WHERE `entry` = 40403 AND `item` = 54801;
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(40403, 54801, 0, 1, 1, 1, 0, 'Icebound Cloak');
