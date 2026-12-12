-- q.12988 'Destroy the Forges!'

-- c.30209 North Lightning Forge
-- c.30211 Central Lightning Forge
-- c.30212 South Lightning Forge
UPDATE creature SET spawndist = 0, MovementType = 0 WHERE id IN (30209,30211,30212);
