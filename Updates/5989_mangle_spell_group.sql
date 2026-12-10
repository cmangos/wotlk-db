-- Mangle (Cat) and Mangle (Bear) ranks 4 and 5 join group 24 'Mangle' (rule 1), with ranks 1 to 3 and Trauma 46856, 46857:
-- each raises the bleed damage the target takes (30 %, Trauma rank 1 15 %), and a target carries one of them, whoever cast it.
DELETE FROM `spell_group_spell` WHERE `Id` = 24 AND `SpellId` IN (48563, 48564, 48565, 48566);
INSERT INTO `spell_group_spell` (`Id`, `SpellId`) VALUES
(24, 48563), -- Mangle (Bear) Rank 4
(24, 48564), -- Mangle (Bear) Rank 5
(24, 48565), -- Mangle (Cat) Rank 4
(24, 48566); -- Mangle (Cat) Rank 5
