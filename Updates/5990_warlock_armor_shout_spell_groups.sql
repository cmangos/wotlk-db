-- Demon Armor ranks 7 and 8 join group 14 'Warlock Armor' (rule 1), with Demon Skin, Demon Armor ranks 1 to 6 and Fel Armor:
-- a warlock carries one armor.
-- Battle Shout rank 9 joins group 19 'Shout TBC+' (rule 2), with Battle Shout ranks 1 to 8 and Commanding Shout:
-- a target carries one shout of each warrior; the shouts of two warriors stand together.
DELETE FROM `spell_group_spell` WHERE (`Id` = 14 AND `SpellId` IN (47793, 47889)) OR (`Id` = 19 AND `SpellId` = 47436);
INSERT INTO `spell_group_spell` (`Id`, `SpellId`) VALUES
(14, 47793), -- Demon Armor Rank 7
(14, 47889), -- Demon Armor Rank 8
(19, 47436); -- Battle Shout Rank 9
