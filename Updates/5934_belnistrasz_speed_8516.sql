-- Belnistrasz runs the escort of Extinguishing the Idol (3525) to the idol of Razorfen Downs.
-- Evidence found: walk speed 2.5 and run speed 8, and the escort moves at 8 yards per second.
UPDATE `creature_template` SET `SpeedWalk` = 1, `SpeedRun` = 1.14286 WHERE `Entry` = 8516;
