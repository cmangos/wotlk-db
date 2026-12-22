DELETE FROM achievement_criteria_requirement WHERE criteria_id IN(10285,10284,10286,10290) AND type IN(18,26);
INSERT INTO `achievement_criteria_requirement` (`criteria_id`, `type`, `value1`, `value2`) VALUES
(10285, 26, 6878, 0),
(10284, 26, 7013, 0),
(10286, 26, 6886, 0),
(10290, 26, 6888, 0);

DELETE FROM worldstate_name WHERE Id IN(4199,4151,4212,4213,4153);
INSERT INTO `worldstate_name` (`Id`, `Name`) VALUES
(4199, 'Ulduar - Stormcaller Brundir - Hit by lightning spell'),
(4151, 'Ulduar - Kologarn - Arms not destroyed at all'),
(4212, 'Ulduar - Kologarn - Left arm destroyed'),
(4213, 'Ulduar - Kologarn - Right arm destroyed'),
(4153, 'Ulduar - Kologarn - Hit by Focused Eyebeam');

DELETE FROM `creature_spell_list` WHERE (`Id` = 3293000);
INSERT INTO `creature_spell_list` (`Id`, `Position`, `SpellId`, `InitialMin`, `InitialMax`, `RepeatMin`, `RepeatMax`, `Flags`, `TargetId`, `ScriptId`, `Availability`, `Probability`, `Comments`) VALUES
(3293000, 0, 63342, 10000, 10000, 20000, 20000, 0, 101, 0, 100, 0, 'Kologarn - Eye Beam');

DELETE FROM `creature_spell_list_entry` WHERE `Id`=3293000;
INSERT INTO `creature_spell_list_entry` VALUES
(3293000, 'Ulduar - Kologarn', 100, 100);

UPDATE `creature_template` SET `SpellList`=3293000 WHERE `entry` IN (32930, 33909);

DELETE FROM vehicle_seat_addon WHERE SeatEntry IN(3690,3691,3692);
INSERT INTO `vehicle_seat_addon` VALUES
(3690, 0, 1755.6433, -9.016912, 457.9322, 0, 2),
(3691, 0, 1755.6433, -9.016912, 457.9322, 0, 2),
(3692, 0, 1755.6433, -9.016912, 457.9322, 0, 2);

