-- Stranglethorn Fever (q.349) - Reduce amount of mobs for tbc+
-- https://www.wowhead.com/tbc/quest=348/stranglethorn-fever#comments:id=5304767
-- 1st wave silverback 2nd wave Konda 3rd wave Mokk.

SET @CGUID := 180830;
SET @STRINGID := 18010;
SET @SGGUID := 18010;
SET @CONDITIONID := 18010;

DELETE FROM `creature` WHERE `guid` IN (@CGUID+2,@CGUID+3,@CGUID+5,@CGUID+6,@CGUID+7,@CGUID+8,@CGUID+10,@CGUID+11,@CGUID+12,@CGUID+13,@CGUID+14);
-- Wave 1
-- (@CGUID+1, 1511, 0, 1, -13838.4189453125, 14.41518020629882812, 17.64513206481933593, 5.979951381683349609, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+2, 1511, 0, 1, -13835.2158203125, 9.559136390686035156, 18.47904777526855468, 0.297403633594512939, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+3, 1511, 0, 1, -13834.626953125, 15.90484046936035156, 19.78957748413085937, 5.680875301361083984, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- Wave 2
-- (@CGUID+4, 1516, 0, 1, -13840.109375, 14.86018753051757812, 17.33305168151855468, 5.799076080322265625, 5, 5, 0, 0), -- Konda
-- (@CGUID+5, 1511, 0, 1, -13838.240234375, 17.52527046203613281, 18.38785362243652343, 5.37737131118774414, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+6, 1511, 0, 1, -13836.2265625, 16.40901756286621093, 19.06935882568359375, 5.944375514984130859, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+7, 1511, 0, 1, -13835.8134765625, 11.8701171875, 18.32985877990722656, 6.123894214630126953, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+8, 1511, 0, 1, -13839.1708984375, 10.49603939056396484, 18.11985015869140625, 0.424249112606048583, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- Wave 3
-- (@CGUID+9, 1514, 0, 1, -13839.90625, 14.95377635955810546, 17.36712837219238281, 0.152731716632843017, 5, 5, 0, 0), -- Mokk the Savage
-- (@CGUID+10, 1511, 0, 1, -13837.6044921875, 16.74213218688964843, 18.35962295532226562, 5.343771934509277343, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+11, 1511, 0, 1, -13836.0576171875, 16.17523956298828125, 19.08766555786132812, 5.922751903533935546, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+12, 1511, 0, 1, -13835.56640625, 11.66498470306396484, 18.36614418029785156, 6.096064567565917968, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+13, 1511, 0, 1, -13838.6708984375, 10.30490493774414062, 18.21713829040527343, 0.432937771081924438, 5, 5, 0, 0), -- Enraged Silverback Gorilla
-- (@CGUID+14, 1511, 0, 1, -13838.126953125, 14.23741340637207031, 17.95226478576660156, 5.724080085754394531, 5, 5, 0, 0); -- Enraged Silverback Gorilla

DELETE FROM `creature_spawn_data` WHERE `guid` IN (@CGUID+2,@CGUID+3,@CGUID+5,@CGUID+6,@CGUID+7,@CGUID+8,@CGUID+10,@CGUID+11,@CGUID+12,@CGUID+13,@CGUID+14);

DELETE FROM `spawn_group` WHERE `Id` BETWEEN @SGGUID+1 AND @SGGUID+3;
INSERT INTO `spawn_group` (`Id`, `Name`, `Type`, `MaxCount`, `WorldState`, `Flags`, `StringId`) VALUES
(@SGGUID+1, 'STV - Quest:Stranglethorn Fever Wave 1 - Enraged Silverback Gorilla (1)', 0, 0, @SGGUID+1, 1, @STRINGID+1),
(@SGGUID+2, 'STV - Quest:Stranglethorn Fever Wave 2 - Konda (1)', 0, 0, @SGGUID+2, 1, @STRINGID+1),
(@SGGUID+3, 'STV - Quest:Stranglethorn Fever Wave 3 - Mokk the Savage (1)', 0, 0, @SGGUID+3, 1, @STRINGID+1);

DELETE FROM `spawn_group_spawn` WHERE `Id` BETWEEN @SGGUID+1 AND @SGGUID+3;
INSERT INTO `spawn_group_spawn` (`Id`, `Guid`, `SlotId`, `Chance`) VALUES
(@SGGUID+1, @CGUID+1, 0, 0), -- Enraged Silverback Gorilla
(@SGGUID+2, @CGUID+4, 0, 0), -- Konda
(@SGGUID+3, @CGUID+9, 0, 0); -- Mokk the Savage

DELETE FROM `spawn_group_formation` WHERE `Id` BETWEEN @SGGUID+1 AND @SGGUID+3;
INSERT INTO `spawn_group_formation` (`Id`, `FormationType`, `FormationSpread`, `FormationOptions`, `PathId`, `MovementType`, `Comment`) VALUES
(@SGGUID+1, 3, 2, 0, @SGGUID+1, 2, 'STV - Quest:Stranglethorn Fever Wave 1 - Enraged Silverback Gorilla (1)'),
(@SGGUID+2, 3, 2, 0, @SGGUID+2, 2, 'STV - Quest:Stranglethorn Fever Wave 2 - Konda (1)'),
(@SGGUID+3, 3, 2, 0, @SGGUID+3, 2, 'STV - Quest:Stranglethorn Fever Wave 3 - Mokk the Savage (1)');

DELETE FROM `waypoint_path_name` WHERE `PathId` BETWEEN @SGGUID+1 AND @SGGUID+3;
INSERT INTO `waypoint_path_name` (`PathId`, `Name`) VALUES
(@SGGUID+1, 'STV - Quest:Stranglethorn Fever Wave 1 - Enraged Silverback Gorilla (1)'),
(@SGGUID+2, 'STV - Quest:Stranglethorn Fever Wave 2 - Konda (1)'),
(@SGGUID+3, 'STV - Quest:Stranglethorn Fever Wave 3 - Mokk the Savage (1)');

DELETE FROM `worldstate_name` WHERE `Id` BETWEEN @SGGUID+1 AND @SGGUID+3;
INSERT INTO `worldstate_name` (`Id`, `Name`) VALUES 
(@SGGUID+1, 'STV - Quest:Stranglethorn Fever Wave 1 - Enraged Silverback Gorilla (1)'),
(@SGGUID+2, 'STV - Quest:Stranglethorn Fever Wave 2 - Konda (1)'),
(@SGGUID+3, 'STV - Quest:Stranglethorn Fever Wave 3 - Mokk the Savage (1)');

