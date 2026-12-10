-- q.8889 'Deactivating the Spire', Power Source Invisible Bunny 17984: the beam bunnies stand still and recast their Green Beam from EventAI (ACID)
-- Fixes cmangos/issues#2871
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` IN (63690, 63691, 63692, 63694, 63695, 63697, 68000, 68266);
DELETE FROM `creature_movement` WHERE `Id` IN (63690, 63691, 63692, 63694, 63695, 63697, 68000, 68266);
DELETE FROM `dbscripts_on_creature_movement` WHERE `id` BETWEEN 1798401 AND 1798403;
