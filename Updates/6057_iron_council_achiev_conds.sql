DELETE FROM achievement_criteria_requirement WHERE criteria_id IN(10418,10088,10419) AND type IN(27);
INSERT INTO `achievement_criteria_requirement` (`criteria_id`, `type`, `value1`, `value2`) VALUES
(10418, 26, 6971, 0),
(10418, 5, 58501, 0),
(10419, 26, 6971, 0),
(10419, 5, 58501, 0),
(10088, 26, 6971, 0),
(10088, 5, 58501, 0);


DELETE FROM achievement_criteria_requirement WHERE criteria_id IN(10423,10422,10090) AND type IN(18);
INSERT INTO `achievement_criteria_requirement` (`criteria_id`, `type`, `value1`, `value2`) VALUES
(10423, 26, 6972, 0),
(10422, 26, 6972, 0),
(10090, 26, 6972, 0);

