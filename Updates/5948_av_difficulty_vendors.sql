-- Alterac Valley: the 61-70, 71-79 and 80 brackets spawn the DifficultyEntry1, 2 and 3 templates, whose vendor template is the one of their normal template
UPDATE `creature_template` SET `VendorTemplateId` = 116 WHERE `Entry` IN (22650, 31999, 37318); -- Grelkor 3343
UPDATE `creature_template` SET `VendorTemplateId` = 116 WHERE `Entry` IN (22653, 32029, 37349); -- Lana Thunderbrew 4257
UPDATE `creature_template` SET `VendorTemplateId` = 512 WHERE `Entry` IN (22680, 31996, 37315); -- Gaelden Hammersmith 13216
UPDATE `creature_template` SET `VendorTemplateId` = 513 WHERE `Entry` IN (22681, 32001, 37320); -- Grunnda Wolfheart 13218
