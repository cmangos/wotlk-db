-- Chef's Hat 46349: rare armor, RequiredDisenchantSkill 25
-- DisenchantID educated guess: 41 (Small Glimmering Shard), the group of every other rare weapon and armor of skill 25
UPDATE `item_template` SET `DisenchantID` = 41 WHERE `entry` = 46349;
