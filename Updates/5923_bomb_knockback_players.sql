-- Seaforium Depth Charge Explosion 45502 (q.11608) and Wintergarde Mine Explosion 48742 (q.12277):
-- the knockback (effect 1) has no spell_script_target row, a spell script of the core keeps the players around the bomb.
DELETE FROM `spell_script_target` WHERE `entry` IN (45502,48742) AND `type` = 6;
