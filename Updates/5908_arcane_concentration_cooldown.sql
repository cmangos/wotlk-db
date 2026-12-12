-- Arcane Concentration (11213, its ranks 12574-12577 through the chain): no proc cooldown in 3.3.
-- Evidence found: a mage can proc it twice within a second.
UPDATE `spell_proc_event` SET `Cooldown` = 0 WHERE `entry` = 11213;
