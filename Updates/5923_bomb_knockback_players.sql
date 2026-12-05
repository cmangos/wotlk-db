-- Seaforium Depth Charge Explosion 45502 (q.11608) and Wintergarde Mine Explosion 48742 (q.12277):
-- the dummy (effect 0) hits the quest creatures, the knockback (effect 1) hits the players around the bomb.
DELETE FROM `spell_script_target` WHERE `entry` IN (45502,48742) AND `type` = 6;
INSERT INTO `spell_script_target` (`entry`, `type`, `targetEntry`, `inverseEffectMask`) VALUES
(45502, 6, 0, 1), -- players, effect 1
(48742, 6, 0, 5); -- players, effect 1
