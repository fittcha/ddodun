-- 10월 4주차 (10.26~10.30) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 세션 중간 소제목("Upper Strength", "Mobility")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- MON 2026-10-26
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-10-26', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-10-26', 'MON', 'A', 'weightlifting', NULL, E'6 Sets\n1.1 Squat Snatch\n* Load : 86(2) / 88(2) / 90(2)%\n* Rest 2:00 b/w sets\n* Rest 15''s b/w each reps', 2),
('2026-10-26', 'MON', 'B', 'strength', 'Back Squat', E'8 x 2 reps @ 83~86%\n* Rest 2:00 b/w sets', 3),
('2026-10-26', 'MON', 'C', 'skill', NULL, E'10 Sets\n4 Strict Handstand Push ups\n* Rest 45''s b/w sets', 4),
('2026-10-26', 'MON', 'D', 'metcon', NULL, E'For time of :\n30m DB(2) Walking Lunges 35lb (5m x 6)\n21 Handstand Push ups\n20m DB(2) Front Rack Walking Lunges 35lb (5m x 4)\n15 Handstand Push ups\n10m DB(2) Overhead Walking Lunges 35lb (5m x 2)\n9 Handstand Push ups', 5),
('2026-10-26', 'MON', 'D', 'metcon', NULL, E'Rest 3:00\nFor time of : Reverse Order', 6),
('2026-10-26', 'MON', 'S2', 'note', 'Session 2', E'Skill — Ring Muscle up', 7),
('2026-10-26', 'MON', '1', 'skill', NULL, E'3 Sets\n2 Small Ring Swings\n1 Big Ring Swings w/ Open hip\n* Rest as needed', 8),
('2026-10-26', 'MON', '2', 'skill', NULL, E'3 Sets\n1 Big Ring Swings w/ Open hip & Pull\n* Rest as needed', 9),
('2026-10-26', 'MON', '3', 'skill', NULL, E'3 Sets\n1 Jumping Muscle up (Transition)\n1 Jumping Muscle up (Full) & 15''s Ring Support Hold\n* Rest as needed', 10),
('2026-10-26', 'MON', '4', 'skill', NULL, E'3 Sets\n20''s Ribcage Hold\n10''s Ring Bottom Hold\n* Rest as needed', 11),
('2026-10-26', 'MON', '5', 'metcon', 'E5MOM x 5', E'15 Line Facing Burpees\n3~4 Ring Muscle ups\n* Target Under 3:00', 12);

-- TUE 2026-10-27
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-10-27', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-10-27', 'TUE', 'A', 'skill', NULL, E'Every 1:30 for 6 Sets\n1 Legless Rope Climb', 2),
('2026-10-27', 'TUE', 'B', 'skill', NULL, E'5 Sets\n3 Banded Strict Chest to bar\n6 Banded Strict Pull ups\nRest 0:30\n9 Pull ups\n6 Chest to bar\nRest 2:00', 3),
('2026-10-27', 'TUE', 'C', 'accessory', NULL, E'3 Sets\n10 Feet Elevated Ring Row\n2/2 Turkish Get ups\n24 Banded High Rows\n* Rest as needed', 4),
('2026-10-27', 'TUE', 'D', 'cardio', NULL, E'3 Sets\n1:30 Max Cal Assault Bike\n1:00 Recovery Assault Bike\nRest 0:30\n1:30 Max Cal Row\n1:00 Recovery Row\nRest 0:30\n1:30 Max Cal Ski-erg\n1:00 Recovery Ski-erg\nRest 3:30', 5),
('2026-10-27', 'TUE', 'S2', 'note', 'Session 2', E'Skill — Push Jerk', 6),
('2026-10-27', 'TUE', '1', 'weightlifting', 'E2MOM x 5', E'2 Push Press\n3 Push Jerk\n* Load 70~75% of PJ', 7),
('2026-10-27', 'TUE', '2', 'strength', NULL, E'* Upper Strength\n3 Sets\n6 Bench Press @ RPE 8\nRest 0:45\n12 DB Incline Bench Press @ 21X0 Tempo\nRest 2:00', 8),
('2026-10-27', 'TUE', '3', 'accessory', NULL, E'3 Sets (Super Sets)\n3~4 Parallette Push ups w/ Feet Elevated\n4~5 Parallette Push ups w/ feet on Floor\n5~6 Hand-Release Push ups\n6~7 Wave Push ups\n* Rest 2:00 b/w sets', 9),
('2026-10-27', 'TUE', '4', 'accessory', NULL, E'3 Sets\n12 DB Bent Over Reverse Fly\n* Rest 1:00 b/w sets', 10);

-- WED 2026-10-28
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-10-28', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-10-28', 'WED', 'A', 'weightlifting', NULL, E'3 Sets\n4 Squat Clean @ 78%\nRest 0:30\n6 Squat Clean @ 70%\nRest 3:00', 2),
('2026-10-28', 'WED', 'B', 'metcon', NULL, E'3 rounds for time of :\n21 Toes to bar\n15 Box Jump Overs 24inch\n9 Bar Muscle ups\n* Rest 2:00 b/w sets', 3),
('2026-10-28', 'WED', 'C', 'metcon', 'EMOM 20', E'1 min, 15 GHD Sit ups\n2 min, 50 Double Unders\n3 min, Max Ring Muscle ups\n4 min, Rest', 4),
('2026-10-28', 'WED', 'D', 'accessory', NULL, E'3 Sets\n8/8 B-Stance DB(2) Deadlift\nRest 1:00\n0:45 Sandbag Bearhug Hold\nRest 3:00', 5),
('2026-10-28', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 6),
('2026-10-28', 'WED', '1', 'accessory', NULL, E'2 Sets\n30''s Bent Arm KB Lat Stretch\n* Rest 60''s', 7),
('2026-10-28', 'WED', '2', 'accessory', NULL, E'2 Sets\n10/10 Banded Arm Spirals\n* Light Tension on the band\n* Rest 60''s', 8),
('2026-10-28', 'WED', '3', 'accessory', NULL, E'2 Sets\n5/5 Quadruped Scap Push up @ 2020\n* Rest 60''s', 9),
('2026-10-28', 'WED', '4', 'accessory', NULL, E'2 Sets\n20''s Each Side Lying Shoulder IR Hold\nRest 30''s\n8/8 DB Horizontal External Rotation off bench\nRest 90''s', 10),
('2026-10-28', 'WED', '5', 'accessory', NULL, E'2 Sets\n30''s Shoulder Extension Stretch\n* Rest 60''s', 11);

-- THU 2026-10-29
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-10-29', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-10-29', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-10-29', 'THU', 'B', 'weightlifting', 'EMOM 15', E'1 Barbell Behind Neck Split Jerk w/ Pause in Catch (3''s)\n1 Split Jerk w/ Pause in dip (3''s)\n1 Split Jerk @ 60(5) / 65(5) / 70(5) % of SJ', 3),
('2026-10-29', 'THU', 'C', 'strength', NULL, E'3 Sets\n5 Bench Press @ 82.5%\nRest 90''s\n10 Front Squat @ 55%\nRest 90''s', 4),
('2026-10-29', 'THU', 'D', 'accessory', NULL, E'3 Sets\n8/8 DB Tricep Kickbacks\nRest as needed\n8 DB Cuban Presses\nRest as needed\n8/8 SA Overhead DB Tricep Extensions\nRest as needed\n8 DB Chest Flys\nRest as needed', 5),
('2026-10-29', 'THU', 'S2', 'note', 'Session 2', NULL, 6),
('2026-10-29', 'THU', '1', 'metcon', NULL, E'3 Sets\n5m Handstand Walk\n10 Wallball 14lb\n5m SA DB OH Walking Lunges (L) 35lb\n5m SA DB OH Walking Lunges (R) 35lb\n5m Handstand Walk\n10 DB(1) Box Step Overs 20inch\n* Rest 2:00 b/w sets', 7),
('2026-10-29', 'THU', '2', 'accessory', NULL, E'4 Sets\n10 DB Pullovers\nRest 90''s\n10 Barbell Bicep Curls\nRest 90''s', 8),
('2026-10-29', 'THU', '3', 'accessory', NULL, E'* Mobility\n2 Sets\n30''s Single Leg PNF Hamstring Stretch (Per Side)\nRest 60''s\n40''s Couch Stretch (Per Side)\nRest 60''s\n5 Straight Leg Staggered Stance RDL (Per Side) w/ 3''s Hold in the bottom\nRest 60''s\n40''s Straddle Sit Stretch (Per Side)\nRest 60''s\n20 Straddle Sweeps (10 Per Side)\nRest 60''s', 9);

-- FRI 2026-10-30
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-10-30', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-10-30', 'FRI', 'A', 'weightlifting', NULL, E'2 Clean + 1 Split Jerk\n* Load : 70(2) / 75(2) / 80(2)% of C&J\n* Rest 90''s b/w sets', 2),
('2026-10-30', 'FRI', 'B', 'strength', NULL, E'3 Sets\n3 Hand-release Deadlift @ 78~82%\n* Rest 2:00 b/w sets', 3),
('2026-10-30', 'FRI', 'C', 'strength', NULL, E'4 Sets\n12 TnG Deadlift @ 50% ~\n* Rest 3:00 b/w sets', 4),
('2026-10-30', 'FRI', 'D', 'accessory', NULL, E'3 Sets\n12 Alter Zercher Reverse Lunges (6 Per Leg)\nRest 1:30\n15 Single Leg Banded Hamstring Curls (Per Leg)\nRest 3:00', 5),
('2026-10-30', 'FRI', 'E', 'cardio', NULL, E'10 Continuous Sets (30:00)\n2:00 Run @ RPE 7~8\n1:00 Jog @ RPE 3', 6),
('2026-10-30', 'FRI', 'S2', 'note', 'Session 2', E'Skill — Strict Handstand Push ups', 7),
('2026-10-30', 'FRI', '1', 'skill', 'EMOM 8', E'2 Deficit (45lb) Negative HSPU (6~8''s)', 8),
('2026-10-30', 'FRI', '2', 'metcon', NULL, E'E3MOM x 4\n(AMRAP 2)\n6 Shuttle Run (7.5m x 1)\n30''s Handstand Hold\nMax (AB) Strict HSPU', 9),
('2026-10-30', 'FRI', '3', 'accessory', NULL, E'3 Sets\n8 SA DB Tripod Rows (Per Arm)\nRest 1:00\n16 Alter DB Hammer Curls (8 Per Arm)\nRest 1:00', 10),
('2026-10-30', 'FRI', '4', 'accessory', NULL, E'3 Sets\n10 Side Plank Hip Taps (Per Side) @ 20X1 Tempo\nRest as needed\n20 Half Kneeling Landmine Rotations (10 Per Side) @ 20X1 Tempo\nRest as needed', 11);
