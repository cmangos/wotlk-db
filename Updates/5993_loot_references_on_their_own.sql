-- A reference in a group (groupid > 0) is a member of that group: one row of the group per roll.
-- The reference rows of these tables roll on their own (groupid 0), each with its chance: world loot (grey, green and blue items,
-- scrolls, Darkmoon cards, zone drops) and boss loot alone in its group.
-- Creatures 5785 and 5787 keep their rare loot references 65003 and 65018 in group 1, as in classic-db and tbc-db.
UPDATE `creature_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0 AND `mincountOrRef` NOT IN (-65003, -65018);
UPDATE `disenchant_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0;
UPDATE `fishing_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0;
UPDATE `gameobject_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0;
UPDATE `item_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0;
UPDATE `spell_loot_template` SET `groupid` = 0 WHERE `mincountOrRef` < 0 AND `groupid` > 0;
