-- Gurubashi Bat Rider 14750 (Zul'Gurub): hostile and attackable, no UNIT_FLAG_UNINTERACTIBLE (0x02000000) in creature_template.
-- The two riders summoned by High Priestess Jeklik 14517 get this flag from the boss_jeklik script, not from the template.
-- Evidence found: the patrol riders spawn with only 0x40; the riders summoned by Jeklik get 0x02000000.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~33554432 WHERE `Entry` = 14750;
