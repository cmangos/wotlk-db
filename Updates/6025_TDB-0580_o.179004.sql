-- Drek'Thar's Scrolls 179004 - we now silence these with fake loot
UPDATE `gameobject_template` SET data1 = 15920 WHERE `entry` = 179004;
DELETE FROM `gameobject_loot_template` WHERE `entry` = 15920;
INSERT INTO `gameobject_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(15920, 117, -100, 0, 1, 1, 0, 'Tough Jerky');

