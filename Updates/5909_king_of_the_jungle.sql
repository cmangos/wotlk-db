-- King of the Jungle: Tiger's Fury 5217 and Enrage 5229 are abilities (SPELL_ATTR_IS_ABILITY), they proc with PROC_FLAG_DEAL_HELPFUL_ABILITY
UPDATE `spell_proc_event` SET `procFlags` = 0x00000400 WHERE `entry` = 48492;
