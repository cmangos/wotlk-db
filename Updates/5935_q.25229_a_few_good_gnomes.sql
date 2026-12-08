-- q.25229 'A Few Good Gnomes'
-- Captain Tread Sparknozzle 39675, the quest ender, at Steelgrill's Depot: [DND] Persuaded 73954 pulses 73955 every 3 seconds.
-- Evidence found: the captain always stands at this spot with this aura.
DELETE FROM `creature` WHERE `guid` = 550518;
INSERT INTO `creature` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecsmin`, `spawntimesecsmax`, `spawndist`, `MovementType`) VALUES
(550518, 39675, 0, 1, 1, -5464.717, -668.7153, 393.6024, 1.850049, 300, 300, 0, 0);
DELETE FROM `creature_template_addon` WHERE `entry` = 39675;
INSERT INTO `creature_template_addon` (`entry`, `mount`, `stand_state`, `sheath_state`, `pvp_flags`, `emote`, `moveflags`, `auras`) VALUES
(39675, 0, 0, 1, 0, 0, 0, '73954');

-- Motivate 73953 hits the recruited Gnome Citizen, [DND] Persuaded 73955 the Motivated Citizens around the captain.
DELETE FROM `spell_script_target` WHERE `entry` IN (73953,73955);
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(73953, 1, 39253, 0),
(73953, 1, 39623, 0),
(73955, 1, 39466, 0),
(73955, 1, 39624, 0);

-- Motivated Citizens 39466, 39624: random text on spawn (EventAI in ACID).
DELETE FROM `dbscript_random_templates` WHERE `id` = 20396;
INSERT INTO `dbscript_random_templates` (`id`, `type`, `target_id`, `chance`, `comments`) VALUES
(20396, 0, 39522, 0, 'Motivated Citizen 39466, 39624 - Random text 1'),
(20396, 0, 39523, 0, 'Motivated Citizen 39466, 39624 - Random text 2'),
(20396, 0, 39524, 0, 'Motivated Citizen 39466, 39624 - Random text 3'),
(20396, 0, 39526, 0, 'Motivated Citizen 39466, 39624 - Random text 4');

-- Motivated Citizens 39466, 39624 and the Troll Volunteers 40260, 40264 of Trollin' For Volunteers (25461) follow their recruiter.
-- Evidence found: they take the level of their recruiter and are immune to players and creatures.
UPDATE `creature_template` SET `MinLevel` = 1, `MaxLevel` = 80, `UnitFlags` = 33536 WHERE `Entry` IN (39466, 39624, 40260, 40264);
