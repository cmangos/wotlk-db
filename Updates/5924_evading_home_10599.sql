-- UNIT_FLAG_EVADING_HOME (0x10) is a state: the core sets it while a creature evades home after combat.
-- Evidence found: Hulfnar Stonetotem is seen with it only away from its spawn point, next to its sparring partner, so it does not belong in creature_template.
UPDATE `creature_template` SET `UnitFlags` = `UnitFlags`&~16 WHERE `Entry` = 10599;
