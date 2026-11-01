-- 11월 1주차 (11.02~11.06) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 세션 중간 소제목("Mobility")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- MON 2026-11-02
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-02', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-02', 'MON', 'A', 'weightlifting', NULL, E'4 Sets\n1.1 Squat Snatch\n* Load : 84/86/88/90%\n* Rest 2:00 b/w sets\n* Rest 15''s b/w each reps', 2),
('2026-11-02', 'MON', 'A', 'weightlifting', NULL, E'* and then,\n3 Sets\n1 Squat Snatch @ 94%\n* Rest 2:00 b/w sets', 3),
('2026-11-02', 'MON', 'B', 'strength', 'Back Squat', E'6 x 2 reps @ 85~88%\n* Rest 2:00 b/w sets', 4),
('2026-11-02', 'MON', 'C', 'weightlifting', 'Push Jerk', E'6 x 3 @ 70(3) / 75(3)%\n3 x 2 @ 80(3)%\n* Rest 2:00 b/w sets', 5),
('2026-11-02', 'MON', 'D', 'metcon', NULL, E'3 Rounds for time of :\n32 Wallball 14lb\n16 Cal Row\n16 WB Box Step Overs 20inch\n8 Push Jerk @ 115lb\n* Rest 2:00 b/w rounds', 6),
('2026-11-02', 'MON', 'S2', 'note', 'Session 2', E'Skill — Ring Muscle up', 7),
('2026-11-02', 'MON', '1', 'skill', NULL, E'3 Sets\n2 Small Ring Swings\n1 Big Ring Swings w/ Open hip\n* Rest as needed', 8),
('2026-11-02', 'MON', '2', 'skill', NULL, E'3 Sets\n1 Big Ring Swings w/ Open hip & Pull\n* Rest as needed', 9),
('2026-11-02', 'MON', '3', 'skill', NULL, E'3 Sets\n1 Jumping Muscle up (Transition)\n1 Jumping Muscle up (Full) & 15''s Ring Support Hold\n* Rest as needed', 10),
('2026-11-02', 'MON', '4', 'skill', NULL, E'3 Sets\n20''s Ribcage Hold\n10''s Ring Bottom Hold\n* Rest as needed', 11),
('2026-11-02', 'MON', '5', 'metcon', 'E2MOM (Until 10 Muscle ups)', E'12 Cal Ski-erg\nMax Ring Muscle ups', 12),
('2026-11-02', 'MON', '6', 'accessory', NULL, E'5 Sets\n10 GHD Sit ups\n15 DB Bent Over Reverse Fly\n* Rest 1:00 b/w sets', 13);

-- TUE 2026-11-03
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-03', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-03', 'TUE', 'A', 'skill', NULL, E'12 Sets\n4 Strict Handstand Push ups\n* Rest 0:45 b/w sets', 2),
('2026-11-03', 'TUE', 'B', 'metcon', 'E4MOM x 8', E'Odd, 50 Double Unders + 5 Wall Walks + 10m Handstand Walk\nEven, 50 Double Unders + 5 Burpee Box Jump Overs 20inch + 10m DB(2) OH Walking Lunges 35lb', 3),
('2026-11-03', 'TUE', 'C', 'accessory', NULL, E'3 Sets\n9 Feet Elevated Ring Row\n3/3 Turkish Get ups\n30 Banded High Rows\n* Rest as needed', 4),
('2026-11-03', 'TUE', 'D', 'cardio', 'E3MOM x 9', E'1. 24 Cal Assault Bike\n2. 28 Cal Row\n3. 26 Cal Ski-erg', 5),
('2026-11-03', 'TUE', 'S2', 'note', 'Session 2', E'Upper Strength', 6),
('2026-11-03', 'TUE', '1', 'strength', 'Bench Press', E'5 x 5 @ RPE 9\n* Rest 2:00 b/w sets', 7),
('2026-11-03', 'TUE', '2', 'accessory', NULL, E'3 Sets\n10 Banded Strict Pull ups @ 21X0 Tempo\nRest 0:45\n15 DB Incline Bench Press @ 21X0 Tempo\nRest 2:00', 8),
('2026-11-03', 'TUE', '3', 'accessory', NULL, E'3 Sets (Super Sets)\n5 Parallette Push ups w/ Feet Elevated\n5 Parallette Push ups w/ feet on Floor\n5 Hand-Release Push ups\n15 Cable Face Pull\n* Rest 2:00 b/w sets', 9),
('2026-11-03', 'TUE', '4', 'accessory', NULL, E'3 Sets\n0:30 Hollow Rock Hold\n0:30 Hollow Rock\nRest 1:00\n0:30 Arch Rock Hold\n0:30 Arch Rock\nRest as needed', 10);

-- WED 2026-11-04
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-04', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-04', 'WED', 'A', 'weightlifting', NULL, E'3 Sets\n3 Squat Clean @ 86%\nRest 0:30\n8 Squat Clean @ 70%\nRest 3:00', 2),
('2026-11-04', 'WED', 'B', 'metcon', 'E4MOM x 4 (00:00 ~ 16:00)', E'18 Toes to bar\n12 DB(2) Hang Power Clean 35lb\n6 Rope Climbs', 3),
('2026-11-04', 'WED', 'B', 'metcon', NULL, E'— Followed by —\nEMOM 4 (16:00 ~ 20:00)\n30''s Husafell Bag Bearhug Hold 150lb', 4),
('2026-11-04', 'WED', 'C', 'accessory', NULL, E'4 Sets\n8/8 Back Rack Reverse Lunges\nRest 1:00\n15/15m DB Suitcase Lunges 50lb\n* Rest 0:30 b/w 15m (Per Arm)\nRest 2:00', 5),
('2026-11-04', 'WED', 'D', 'accessory', NULL, E'2 Sets\n10/10 B-Stance DB(2) Deadlift\nRest 1:00\n20 Alter DB(2) Box Step Ups\nRest 3:00', 6),
('2026-11-04', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 7),
('2026-11-04', 'WED', '1', 'accessory', NULL, E'2 Sets\n60''s Elevated Cat Stretch\n* Rest 60''s', 8),
('2026-11-04', 'WED', '2', 'accessory', NULL, E'2 Sets\n20 / 20''s Prone T Screwdriver\n* Rest 40''s between Arms', 9),
('2026-11-04', 'WED', '3', 'accessory', NULL, E'2 Sets\n8/8 Single Arm Scap Push ups\n* Rest 60''s between Arms', 10),
('2026-11-04', 'WED', '4', 'accessory', NULL, E'2 Sets\n8/8 Band Shoulder IR\nRest 30''s (Each Arm)\n30/30''s Band Shoulder ER Iso Hold\nRest 30''s (Each Arm)\nRest 90''s', 11),
('2026-11-04', 'WED', '5', 'accessory', NULL, E'2 Sets\n40''s Shoulder Extension Stretch\n* Rest 60''s', 12);

-- THU 2026-11-05
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-05', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-05', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-11-05', 'THU', 'B', 'weightlifting', 'Overhead Squat', E'6-6-4-4-2-2\n@ Build up\n* Rest 3:00 b/w sets', 3),
('2026-11-05', 'THU', 'C', 'strength', NULL, E'3 Sets\n3 Hand-release Deadlift @ 80~84%\n* Rest 2:00 b/w sets', 4),
('2026-11-05', 'THU', 'D', 'strength', NULL, E'4 Sets\n12 TnG Deadlift @ 50% ~ (Heavier than Last Week)\n* Rest 3:00 b/w sets', 5),
('2026-11-05', 'THU', 'E', 'accessory', NULL, E'3 Sets\n8/8 DB Tricep Kickbacks\nRest 45''s\n16 Seated Alter Arnold Press\nRest 45''s\n8 DB Pullovers\nRest 90''s', 6),
('2026-11-05', 'THU', 'S2', 'note', 'Session 2', NULL, 7),
('2026-11-05', 'THU', '1', 'strength', NULL, E'5 Sets\n3 Bench Press @ 85%\nRest 90''s\n6 Front Squat @ 60%\nRest 90''s', 8),
('2026-11-05', 'THU', '2', 'metcon', NULL, E'5 Sets\n10 DB Snatch 50lb\n200m Run\n10 DB Hang Power Clean & Jerk 50lb\n200m Run\n* Rest 2:00', 9),
('2026-11-05', 'THU', '3', 'accessory', NULL, E'* Mobility\n2 Sets\n30''s Single Leg PNF Hamstring Stretch (Per Side)\nRest 60''s\n30''s Couch Stretch (Per Side)\nRest 60''s\n5 Straight Leg Staggered Stance RDL (Per Side) w/ 3''s Hold in the bottom\nRest 60''s\n40''s Straddle Sit Stretch (Per Side)\nRest 60''s\n20 Straddle Sweeps (10 Per Side)\nRest 60''s', 10);

-- FRI 2026-11-06
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-06', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-06', 'FRI', 'A', 'weightlifting', NULL, E'2 Clean + 1 Split Jerk\n* Load : 70(1) / 75(1) / 80(2) / 85(2)% of C&J\n* Rest 2:00 b/w sets', 2),
('2026-11-06', 'FRI', 'B', 'strength', 'Back Squat', E'3 x 5 @ 86%\n* Rest 2:00 b/w sets', 3),
('2026-11-06', 'FRI', 'C', 'accessory', NULL, E'3 Sets\n10 Alter Zercher Reverse Lunges (5 Per Leg)\nRest 1:30\n15 Single Leg Banded Hamstring Curls (Per Leg)\nRest 3:00', 4),
('2026-11-06', 'FRI', 'D', 'cardio', NULL, E'5 Continuous Sets (30:00)\n4:00 Run @ RPE 7~8\n2:00 Jog @ RPE 3', 5),
('2026-11-06', 'FRI', 'E', 'accessory', NULL, E'5 Sets\n15 GHD Sit ups\nMax Hanging L-Sit Hold\n* Rest 2:00 b/w sets', 6),
('2026-11-06', 'FRI', 'S2', 'note', 'Session 2', NULL, 7),
('2026-11-06', 'FRI', '1', 'skill', NULL, E'5 Sets\nNegative (5''s) Top to bottom Handstand\n+ 20''s Bottom Hold\n* Rest as needed', 8),
('2026-11-06', 'FRI', '2', 'metcon', NULL, E'5 Sets\n12 Cal Row\n12 Burpee Over the Rower\n12 Handstand Push ups\n* Rest 2:00 b/w sets\n* Target : Under 2:30', 9),
('2026-11-06', 'FRI', '3', 'accessory', NULL, E'3 Sets\n12 Barbell Bicep Curls\nRest 1:00\n12 Barbell Skull Crushers\nRest 2:00', 10),
('2026-11-06', 'FRI', '4', 'accessory', NULL, E'3 Sets\n12 Side Plank Hip Taps (Per Side) @ 20X1 Tempo\nRest as needed\n18 Half Kneeling Landmine Rotations (9 Per Side) @ 20X1 Tempo\nRest as needed', 11);
