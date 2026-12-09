-- Pol Amberstill 24468 and Driz Tumblequick 24510 (Brewfest ram racing): "I have another question." of each answer opens menu 8958 again
UPDATE `gossip_menu_option` SET `action_menu_id` = 8958 WHERE `menu_id` = 8959 AND `id` = 2;
UPDATE `gossip_menu_option` SET `action_menu_id` = 8958 WHERE `menu_id` = 8960 AND `id` = 1;
UPDATE `gossip_menu_option` SET `action_menu_id` = 8958 WHERE `menu_id` IN (8961, 8962, 8963) AND `id` = 0;

-- The reins option of the ram speed answer does what the same option of menu 8958 does: the NPC casts 44262 on the player (Ram Racing Reins 33306) and the gossip closes
-- Shown only while the player has no Ram Racing Reins 33306: guessed, condition of the same option in menu 8958
UPDATE `gossip_menu_option` SET `action_menu_id` = -1, `action_script_id` = 895801, `condition_id` = 20314 WHERE `menu_id` = 8960 AND `id` = 0;
