-- Renegade Boots 8840 (item class 9), Loot-Filled Pumpkin 54516 and Heart-Shaped Box 54537 (item class 15)
-- Only weapons and armor can be disenchanted
UPDATE `item_template` SET `RequiredDisenchantSkill` = -1 WHERE `entry` IN (8840,54516,54537);
