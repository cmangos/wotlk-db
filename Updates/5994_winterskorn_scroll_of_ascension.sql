-- Winterskorn vrykul 23661-23670: the Vrykul Scroll of Ascension 33314 / 33345 comes from their own rows, 20 % once the quest before it is rewarded
DELETE FROM `creature_loot_template` WHERE `entry` BETWEEN 23661 AND 23670 AND `mincountOrRef` IN (-44001, -44002);
DELETE FROM `reference_loot_template` WHERE `entry` IN (44001, 44002);
DELETE FROM `reference_loot_template_names` WHERE `entry` IN (44001, 44002);
