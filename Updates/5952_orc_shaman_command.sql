-- Orc Shaman: their Command racial is 65222; Command 21563 is the one of orc warriors and rogues
DELETE FROM `playercreateinfo_spell` WHERE `race` = 2 AND `class` = 7 AND `Spell` = 21563;
