-- Glyph of Mend Pet 57870 (each Mend Pet tick), Idol of Flaring Growth 67356 and Idol of the Black Willow 71178 (each Rejuvenation tick)
-- A heal over time tick raises PROC_EX_NORMAL_HIT or PROC_EX_CRITICAL_HIT, which procEx 0 accepts
UPDATE `spell_proc_event` SET `procEx` = 0 WHERE `entry` IN (57870,67356,71178);
