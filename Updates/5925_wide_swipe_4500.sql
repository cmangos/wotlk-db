-- Wide Swipe Passive 6750 casts Wide Swipe 6749 on 15% of melee hits.
-- Evidence found: Overlord Mok'Morokk carries this aura, as in classic-db and tbc-db.
UPDATE `creature_template_addon` SET `auras` = '6750' WHERE `entry` = 4500;
