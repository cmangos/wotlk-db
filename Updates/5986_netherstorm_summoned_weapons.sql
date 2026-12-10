-- Netherstorm: Ethereum Mace, Ethereum Glaive and Dancing Sword show the InvisibleStalker model, which only draws the equipped weapons
-- Fixes cmangos/issues#3335
UPDATE `creature_template` SET `EquipmentTemplateId` = 2420 WHERE `Entry` = 21286; -- Ethereum Mace: the same two maces as its summoner Ethereum Overlord 20459
UPDATE `creature_template` SET `EquipmentTemplateId` = 1513 WHERE `Entry` = 22824; -- Ethereum Glaive: the same two glaives as its summoner Ethereum Avenger 22821
UPDATE `creature_template` SET `EquipmentTemplateId` = 2494 WHERE `Entry` = 21093; -- Dancing Sword: a Flaming Crimson Battlemage Longsword
