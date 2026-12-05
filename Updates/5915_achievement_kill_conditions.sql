-- Denyin' the Scion 2148/2149: Scion of Eternity killed while riding a hover disk (Ride Vehicle 61421, effect 1 is on the rider)
-- Take Out Those Turrets 2909/2910: Leviathan Defense Turret
-- With a Little Helper from My Friends 252: honorable kills while transformed by the PX-238 Winter Wondervolt
DELETE FROM `achievement_criteria_requirement` WHERE `criteria_id` IN (7573,7574,10619,10620,3826,3827,3828,3829);
INSERT INTO `achievement_criteria_requirement` (`criteria_id`, `type`, `value1`, `value2`) VALUES
(7573, 1, 30249, 0),  -- Scion of Eternity
(7573, 5, 61421, 1),  -- riding a hover disk
(7573, 12, 0, 0),     -- 10 player
(7574, 1, 30249, 0),
(7574, 5, 61421, 1),
(7574, 12, 1, 0),     -- 25 player
(10619, 1, 33142, 0), -- Leviathan Defense Turret
(10619, 12, 0, 0),
(10620, 1, 33142, 0),
(10620, 12, 1, 0),
(3826, 5, 26157, 0),  -- PX-238 Winter Wondervolt
(3827, 5, 26272, 0),
(3828, 5, 26273, 0),
(3829, 5, 26274, 0);
