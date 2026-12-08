-- Gordok Spirit 11446, Gordok Warlock 11448, Wandering Eye of Kilrogg 14386 (Dire Maul North): hostile and attackable,
-- no UNIT_FLAG_IMMUNE_TO_PLAYER or UNIT_FLAG_IMMUNE_TO_NPC (0x300) in creature_template.
-- Evidence found: while King Gordok lives, the warlocks have only 0x40, the eyes and the spirits no flag; 0x300 comes with the death of the king.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~768 WHERE `Entry` IN (11446,11448,14386);
