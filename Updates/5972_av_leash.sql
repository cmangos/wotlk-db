-- Alterac Valley: the 61-70, 71-79 and 80 brackets spawn the DifficultyEntry1, 2 and 3 templates, whose leash is the one of their normal template
UPDATE `creature_template` SET `Leash` = 32 WHERE `Entry` IN (22641, 31819, 37283); -- Drek'Thar 11946
UPDATE `creature_template` SET `Leash` = 32 WHERE `Entry` IN (22644, 31818, 37444); -- Vanndar Stormpike 11948
-- Captain Galvangar 11947: evades once about 30 yards from its spawn point (seen evading at 31 and 35 yards, still fighting at 28)
UPDATE `creature_template` SET `Leash` = 30 WHERE `Entry` IN (11947, 22606, 31055, 37244);
