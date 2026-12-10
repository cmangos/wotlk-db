-- Sorlof 24914 - does not regain health out of combat: the Sister Mercy wears Sorlof down over several passes
UPDATE creature_template SET RegenerateStats = 12 WHERE Entry = 24914; -- no REGEN_FLAG_HEALTH
