-- Vessel of the Naaru 45059 (Vial of the Sunwell) and Healing Discount 37705 (Eye of Gruul): skip the client class mask, as for 33953
-- The core script spell_spell_haste_healer_trinket keeps direct heals and heal over time applications only
UPDATE `spell_proc_event` SET `SchoolMask` = 127 WHERE `entry` IN (37705,45059);
