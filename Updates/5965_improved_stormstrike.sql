-- Improved Stormstrike (51521, its rank 51522 through the chain): one roll on the hit of Stormstrike 17364, none from other abilities.
-- Family bit 56 is on 17364 alone; the client class mask (bit 36) also takes its weapon hits 32175 and 32176, which would roll it again.
UPDATE `spell_proc_event` SET `SchoolMask` = 0, `SpellFamilyName` = 11, `SpellFamilyMaskB0` = 0x01000000 WHERE `entry` = 51521;
