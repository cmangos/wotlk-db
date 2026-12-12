-- Professor Putricide 25 Normal 38431, 10 Heroic 38585 and 25 Heroic 38586 roll references 34278 and 34279
-- 34278: the Marks of Sanctification 52025-52027 of reference 45103, one chance per class: Vanquisher 4 classes (40 %), Protector and Conqueror 3 each (30 %)
-- 34279: the heroic Marks of Sanctification 52028-52030, same chances; heroic marks guessed for this reference
UPDATE `reference_loot_template` SET `entry` = 34278 WHERE `entry` = 45103;
DELETE FROM `reference_loot_template` WHERE `entry` = 34279;
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(34279, 52028, 40, 1, 1, 1, 0, 'Vanquisher''s Mark of Sanctification'),
(34279, 52029, 0, 1, 1, 1, 0, 'Protector''s Mark of Sanctification'),
(34279, 52030, 0, 1, 1, 1, 0, 'Conqueror''s Mark of Sanctification');

DELETE FROM `reference_loot_template_names` WHERE `entry` IN (45103, 34278, 34279);
INSERT INTO `reference_loot_template_names` (`entry`, `name`) VALUES
(34278, 'ICC Marks of Sanctification'),
(34279, 'ICC Marks of Sanctification (Heroic)');
