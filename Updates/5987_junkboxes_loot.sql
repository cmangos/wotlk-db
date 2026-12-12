-- Battered, Worn, Sturdy and Heavy Junkbox (16882-16885)
-- A reference in a group (groupid > 0) is a member of that group and processes every group of the referenced template.
-- Each group of reference 16882-16885 gets its own reference (entry * 10 + group), rolled on its own (groupid 0) with the chance of its junkbox row:
-- Worn, Sturdy, Heavy: one dagger at 0.1 %, one piece of jewellery and one pattern at 1 to 1.5 % each, one poison or poison reagent in every junkbox.
-- Battered: one ring or necklace and one pattern at 1 % each; reference 16882 has no dagger group, its group 1 row is removed.
-- Fixes cmangos/issues#3887
UPDATE `reference_loot_template` SET `entry` = `entry` * 10 + `groupid`, `groupid` = 1 WHERE `entry` IN (16882, 16883, 16884, 16885);
DELETE FROM `reference_loot_template_names` WHERE `entry` IN (16882, 16883, 16884, 16885);
INSERT INTO `reference_loot_template_names` (`entry`, `name`) VALUES
(168822, 'Battered Junkbox (16882) - Rings & Necklaces'),
(168823, 'Battered Junkbox (16882) - Patterns'),
(168831, 'Worn Junkbox (16883) - Daggers'),
(168832, 'Worn Junkbox (16883) - Rings & Necklaces'),
(168833, 'Worn Junkbox (16883) - Patterns'),
(168834, 'Worn Junkbox (16883) - Poisons'),
(168841, 'Sturdy Junkbox (16884) - Daggers'),
(168842, 'Sturdy Junkbox (16884) - Jewellery'),
(168843, 'Sturdy Junkbox (16884) - Patterns'),
(168844, 'Sturdy Junkbox (16884) - Poisons'),
(168851, 'Heavy Junkbox (16885) - Daggers'),
(168852, 'Heavy Junkbox (16885) - Jewellery'),
(168853, 'Heavy Junkbox (16885) - Patterns'),
(168854, 'Heavy Junkbox (16885) - Poisons');

DELETE FROM `item_loot_template` WHERE `entry` = 16882 AND `mincountOrRef` = -16882 AND `groupid` = 1;
UPDATE `item_loot_template` SET `mincountOrRef` = `mincountOrRef` * 10 - CAST(`groupid` AS SIGNED), `groupid` = 0 WHERE `entry` IN (16882, 16883, 16884, 16885) AND `mincountOrRef` < 0;
UPDATE `item_loot_template` SET `comments` = (SELECT `name` FROM `reference_loot_template_names` WHERE `entry` = -`item_loot_template`.`mincountOrRef`) WHERE `entry` IN (16882, 16883, 16884, 16885) AND `mincountOrRef` < 0;
