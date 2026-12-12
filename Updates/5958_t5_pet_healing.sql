-- Pet Healing 37381 (2-piece bonus of Rift Stalker Armor and Corruptor Raiment): skip the client class mask 0x6 (Corruption, Immolate),
-- so every damaging hit of the spell's proc flags (melee, ranged, spell, periodic) heals the pet, shots and Shadow Bolt included
DELETE FROM `spell_proc_event` WHERE `entry` = 37381;
INSERT INTO `spell_proc_event` (`entry`, `SchoolMask`) VALUES (37381, 127);
