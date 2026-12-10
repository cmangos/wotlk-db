-- A reference in a group (groupid > 0) is a member of that group and processes every group of the referenced template.
-- Loot written for one group of these references: each group gets its own reference (entry * 10 + group),
-- rolled on its own (groupid 0) with the chance and count of the row that names the group.
UPDATE `reference_loot_template` SET `entry` = `entry` * 10 + `groupid`, `groupid` = 1 WHERE `entry` IN (10005, 12004, 29500, 30101, 30102, 34003, 34024, 34045, 34051, 34052, 34056, 34062, 34068, 36121, 36122, 36123, 36124, 36125, 36126, 36131);

-- 34003, 34051, 34056, 34062 and 34068 are also referenced whole (groupid 0): each one references all its groups
INSERT INTO `reference_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`, `comments`) VALUES
(34003, 340031, 100, 0, -340031, 1, 0, 'NPC LOOT (Green NPC Loot) - Classic World bosses and dragons - Green Items'),
(34003, 340032, 100, 0, -340032, 1, 0, 'NPC LOOT (Green NPC Loot) - Classic World bosses and dragons - Sacks of Gems'),
(34051, 340511, 100, 0, -340511, 1, 0, 'Gruul''s Lair (Boss Loot) - Gruul the Dragonkiller - Epic Items (Tokens Only)'),
(34051, 340512, 100, 0, -340512, 1, 0, 'Gruul''s Lair (Boss Loot) - Gruul the Dragonkiller - Epic Items (Non-Tokens Only)'),
(34056, 340561, 100, 0, -340561, 1, 0, 'Tempest Keep: The Eye (Boss Loot) - Kael''thas Sunstrider - Epic Items (Tokens Only)'),
(34056, 340562, 100, 0, -340562, 1, 0, 'Tempest Keep: The Eye (Boss Loot) - Kael''thas Sunstrider - Epic Items (Non-Tokens Only)'),
(34062, 340621, 100, 0, -340621, 1, 0, 'Coilfang Reservoir: Serpentshrine Cavern (Boss Loot) - Lady Vashj - Epic Items (Tokens Only)'),
(34062, 340622, 100, 0, -340622, 1, 0, 'Coilfang Reservoir: Serpentshrine Cavern (Boss Loot) - Lady Vashj - Epic Items (Non-Tokens Only)'),
(34068, 340681, 100, 0, -340681, 1, 0, 'Hyjal Summit (Boss Loot) - Archimonde - Epic Items (Tokens Only)'),
(34068, 340682, 100, 0, -340682, 1, 0, 'Hyjal Summit (Boss Loot) - Archimonde - Epic Items (Non-Tokens Only)');

DELETE FROM `reference_loot_template_names` WHERE `entry` IN (10005, 12004, 29500, 30101, 30102, 34024, 34045, 34051, 34052, 34056, 34062, 34068, 36121, 36122, 36123, 36124, 36125, 36126, 36131);
INSERT INTO `reference_loot_template_names` (`entry`, `name`) VALUES
(34051, 'Gruul''s Lair (Boss Loot) - Gruul the Dragonkiller - Epic Items'),
(34056, 'Tempest Keep: The Eye (Boss Loot) - Kael''thas Sunstrider - Epic Items'),
(34062, 'Coilfang Reservoir: Serpentshrine Cavern (Boss Loot) - Lady Vashj - Epic Items'),
(34068, 'Hyjal Summit (Boss Loot) - Archimonde - Epic Items'),
(100051, 'Item Loot - Black Sack of Gems (34846) - Epic Gems - TBC'),
(100052, 'Item Loot - Black Sack of Gems (34846) - Rare Gems - TBC'),
(120041, 'Rare Gem - TBC'),
(120042, 'Uncommon Gem - TBC'),
(295001, 'Zul''Aman - (Timed Event Loot) - Tanzar''s Trunk (186648) / Kraz''s Package (186667) / Ashli''s Bag (186672) / Harkor''s Satchel (187021) - Armor'),
(295002, 'Zul''Aman - (Timed Event Loot) - Tanzar''s Trunk (186648) / Kraz''s Package (186667) / Ashli''s Bag (186672) / Harkor''s Satchel (187021) - Weapons'),
(295003, 'Zul''Aman - (Timed Event Loot) - Tanzar''s Trunk (186648) / Kraz''s Package (186667) / Ashli''s Bag (186672) / Harkor''s Satchel (187021) - Rings'),
(301011, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Rare Items (Group 1)'),
(301012, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Rare Items (Group 2)'),
(301013, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Rare Items (Group 3)'),
(301014, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Rare Items (Group 4)'),
(301015, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Rare Items (Group 5)'),
(301026, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Epic Items (Group 1)'),
(301027, 'AQ War Effort - Colossus of Zora/Regal/Ashi - Epic Items (Group 2)'),
(340031, 'NPC LOOT (Green NPC Loot) - Classic World bosses and dragons - Green Items'),
(340032, 'NPC LOOT (Green NPC Loot) - Classic World bosses and dragons - Sacks of Gems'),
(340241, 'Ruins of Ahn''Qiraj (Boss Loot) - AQ Enchanting Formulas'),
(340242, 'Ruins of Ahn''Qiraj (Boss Loot) - AQ20 Class Books'),
(340451, 'Temple of Ahn''Qiraj (Boss Loot) - AQ Enchanting Formulas'),
(340452, 'Temple of Ahn''Qiraj (Boss Loot) - Imperial Qiraji Armaments / Regalia'),
(340511, 'Gruul''s Lair (Boss Loot) - Gruul the Dragonkiller - Epic Items (Tokens Only)'),
(340512, 'Gruul''s Lair (Boss Loot) - Gruul the Dragonkiller - Epic Items (Non-Tokens Only)'),
(340521, 'Serpentshrine Cavern / The Eye (Boss Loot) - Belt Patterns and Plans'),
(340522, 'Serpentshrine Cavern / The Eye (Boss Loot) - Boots Patterns and Plans'),
(340561, 'Tempest Keep: The Eye (Boss Loot) - Kael''thas Sunstrider - Epic Items (Tokens Only)'),
(340562, 'Tempest Keep: The Eye (Boss Loot) - Kael''thas Sunstrider - Epic Items (Non-Tokens Only)'),
(340621, 'Coilfang Reservoir: Serpentshrine Cavern (Boss Loot) - Lady Vashj - Epic Items (Tokens Only)'),
(340622, 'Coilfang Reservoir: Serpentshrine Cavern (Boss Loot) - Lady Vashj - Epic Items (Non-Tokens Only)'),
(340681, 'Hyjal Summit (Boss Loot) - Archimonde - Epic Items (Tokens Only)'),
(340682, 'Hyjal Summit (Boss Loot) - Archimonde - Epic Items (Non-Tokens Only)'),
(361211, 'Black Temple (Boss Loot) - High Warlord Naj''entus - Epic Items (Group 1)'),
(361212, 'Black Temple (Boss Loot) - High Warlord Naj''entus - Epic Items (Group 2)'),
(361221, 'Black Temple (Boss Loot) - Supremus - Epic Items (Group 1)'),
(361222, 'Black Temple (Boss Loot) - Supremus - Epic Items (Group 2)'),
(361231, 'Black Temple (Boss Loot) - Shade of Akama - Epic Items (Group 1)'),
(361232, 'Black Temple (Boss Loot) - Shade of Akama - Epic Items (Group 2)'),
(361241, 'Black Temple (Boss Loot) - Teron Gorefiend - Epic Items (Group 1)'),
(361242, 'Black Temple (Boss Loot) - Teron Gorefiend - Epic Items (Group 2)'),
(361251, 'Black Temple (Boss Loot) - Gurtogg Bloodboil - Epic Items (Group 1)'),
(361252, 'Black Temple (Boss Loot) - Gurtogg Bloodboil - Epic Items (Group 2)'),
(361261, 'Black Temple (Boss Loot) - Essence of Anger - Epic Items (Group 1)'),
(361262, 'Black Temple (Boss Loot) - Essence of Anger - Epic Items (Group 2)'),
(361311, 'Black Temple (Boss Loot) - Illidan Stormrage - Epic Items (Group 1)'),
(361312, 'Black Temple (Boss Loot) - Illidan Stormrage - Epic Items (Group 2)');

-- Rows in a group: group N of reference R becomes reference R * 10 + N
UPDATE `creature_loot_template` SET `mincountOrRef` = `mincountOrRef` * 10 - CAST(`groupid` AS SIGNED), `groupid` = 0 WHERE `mincountOrRef` IN (-30101, -30102, -34045, -34051, -34052, -36121, -36122, -36123, -36124, -36125, -36126, -36131) AND `groupid` > 0;
UPDATE `gameobject_loot_template` SET `mincountOrRef` = `mincountOrRef` * 10 - CAST(`groupid` AS SIGNED), `groupid` = 0 WHERE `mincountOrRef` IN (-12004, -29500) AND `groupid` > 0;
UPDATE `item_loot_template` SET `mincountOrRef` = `mincountOrRef` * 10 - CAST(`groupid` AS SIGNED), `groupid` = 0 WHERE `mincountOrRef` = -10005 AND `groupid` > 0;
UPDATE `pickpocketing_loot_template` SET `mincountOrRef` = `mincountOrRef` * 10 - CAST(`groupid` AS SIGNED), `groupid` = 0 WHERE `mincountOrRef` = -12004 AND `groupid` > 0;

-- Rows of one group already rolled on their own (groupid 0)
UPDATE `creature_loot_template` SET `mincountOrRef` = -340031 WHERE `mincountOrRef` = -34003 AND (`item` = 190003 OR (`entry` IN (11583, 15114) AND `item` = 34003)); -- one green item; 6109, 14887-14890 (item 34003) and 11583 (item 90003) keep a row for the whole 34003
UPDATE `creature_loot_template` SET `mincountOrRef` = -340241 WHERE `mincountOrRef` = -34024 AND `item` = 190024; -- one enchanting formula, 5 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340242 WHERE `mincountOrRef` = -34024 AND `item` = 34024; -- 1 to 3 class books, 100 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340451 WHERE `mincountOrRef` = -34045 AND `item` = 34045 AND `entry` IN (15263, 15510, 15516); -- one enchanting formula, 10 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340452 WHERE `mincountOrRef` = -34045 AND `item` = 190045 AND `entry` IN (15263, 15510, 15516); -- Imperial Qiraji Armaments or Regalia, 10 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340521 WHERE `mincountOrRef` = -34052 AND `ChanceOrQuestChance` = 10; -- belt patterns 10 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340522 WHERE `mincountOrRef` = -34052 AND `ChanceOrQuestChance` = 2; -- boots patterns 2 %
UPDATE `creature_loot_template` SET `mincountOrRef` = -340561 WHERE `mincountOrRef` = -34056 AND `entry` = 19622 AND `item` = 34056; -- Kael'thas Sunstrider: 3 tokens and 2 epic items in all (item 90056: the whole 34056 twice)
UPDATE `creature_loot_template` SET `mincountOrRef` = -340621 WHERE `mincountOrRef` = -34062 AND `entry` = 21212 AND `item` = 34062; -- Lady Vashj: 3 tokens and 2 epic items in all (item 90062: the whole 34062 twice)
UPDATE `creature_loot_template` SET `mincountOrRef` = -340681 WHERE `mincountOrRef` = -34068 AND `entry` = 17968 AND `item` = 190068; -- Archimonde: 3 tokens and 2 epic items in all (item 34068: the whole 34068 twice)
UPDATE `creature_loot_template` SET `mincountOrRef` = -361311 WHERE `mincountOrRef` = -36131 AND `entry` = 22917 AND `item` = 36131;

UPDATE `creature_loot_template` SET `comments` = (SELECT `name` FROM `reference_loot_template_names` WHERE `entry` = -`creature_loot_template`.`mincountOrRef`) WHERE `mincountOrRef` IN (-34051, -34056, -34062, -34068, -301011, -301012, -301013, -301014, -301015, -301026, -301027, -340031, -340241, -340242, -340451, -340452, -340511, -340521, -340522, -340561, -340621, -340681, -361211, -361212, -361221, -361222, -361231, -361232, -361241, -361242, -361251, -361252, -361261, -361262, -361311, -361312);
UPDATE `gameobject_loot_template` SET `comments` = (SELECT `name` FROM `reference_loot_template_names` WHERE `entry` = -`gameobject_loot_template`.`mincountOrRef`) WHERE `mincountOrRef` IN (-120041, -120042, -295001, -295002, -295003);
UPDATE `item_loot_template` SET `comments` = (SELECT `name` FROM `reference_loot_template_names` WHERE `entry` = -`item_loot_template`.`mincountOrRef`) WHERE `mincountOrRef` IN (-100051, -100052);
UPDATE `pickpocketing_loot_template` SET `comments` = (SELECT `name` FROM `reference_loot_template_names` WHERE `entry` = -`pickpocketing_loot_template`.`mincountOrRef`) WHERE `mincountOrRef` = -120041;
