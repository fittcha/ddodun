-- 11월 2주차 (11.09~11.13) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 세션 중간 소제목("Mobility")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- 리프트 웨이브(6 @ 65% 등 단계별 로딩)는 * 노트로 넣어 리프트 행 아래에 붙인다.
-- MON 2026-11-09
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-09', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-09', 'MON', 'A', 'weightlifting', 'Squat Snatch', E'* 4 reps @ 88~90%\nRest 2:30\n* 3 reps @ 90~93%\nRest 2:30\n* 2 reps @ 95%+\n* Rest 20~30''s between reps', 2),
('2026-11-09', 'MON', 'B', 'strength', 'Back Squat', E'* 6 @ 65%\n* 4 @ 75%\n* 2 @ 88%\n* 2 @ 92%\n* 4 @ 80%\n* 6 @ 70%\n* Rest 3:00 b/w sets', 3),
('2026-11-09', 'MON', 'C', 'weightlifting', 'Push Jerk', E'1 x 3 @ 70%\n5 x 2 @ 75(1) / 80(2) / 85(2)%\n* Rest 2:00 b/w sets', 4),
('2026-11-09', 'MON', 'D', 'metcon', NULL, E'2 Sets\n21 Wallball 14lb\n15 Push Jerk 95lb\n90 Double Unders\nRest 2:00\n90 Double Unders\n15 Push Jerk 95lb\n21 Wallball 14lb\nRest 2:00', 5),
('2026-11-09', 'MON', 'S2', 'note', 'Session 2', E'Skill — Ring Muscle up', 6),
('2026-11-09', 'MON', '1', 'skill', NULL, E'3 Sets\n2 Small Ring Swings\n1 Big Ring Swings w/ Open hip\n* Rest as needed', 7),
('2026-11-09', 'MON', '2', 'skill', NULL, E'3 Sets\n1 Big Ring Swings w/ Open hip & Pull\n* Rest as needed', 8),
('2026-11-09', 'MON', '3', 'skill', NULL, E'3 Sets\n1 Jumping Muscle up (Transition)\n1 Jumping Muscle up (Full) & 15''s Ring Support Hold\n* Rest as needed', 9),
('2026-11-09', 'MON', '4', 'skill', NULL, E'3 Sets\n20''s Ribcage Hold\n10''s Ring Bottom Hold\n* Rest as needed', 10),
('2026-11-09', 'MON', '5', 'metcon', NULL, E'For time of : (Quality)\n15 Ring Muscle ups\n* Every break, 12 Cal Row\n* Time Cap 20:00', 11),
('2026-11-09', 'MON', '6', 'accessory', NULL, E'5 Sets\n9 Feet Elevated Barbell Row\n12 GHD Sit ups\n15 DB Bent Over Reverse Fly\n* Rest 2:00 b/w sets', 12);

-- TUE 2026-11-10
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-10', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-10', 'TUE', 'A', 'weightlifting', 'Power Clean', E'Every 1:30 for 9 sets\n* 2 @ 75% / 1 @ 80% / 1 @ 85%\n* 2 @ 77.5% / 1 @ 82.5% / 1 @ 87.5%\n* 2 @ 80% / 1 @ 85% / 1 @ 90%', 2),
('2026-11-10', 'TUE', 'B', 'weightlifting', 'Clean Pull', E'4 x 2 @ 105%\n* Rest 2:00 b/w sets', 3),
('2026-11-10', 'TUE', 'C', 'strength', 'Front Squat', E'4 x 3 @ 85%\n* Rest 2:00 b/w sets', 4),
('2026-11-10', 'TUE', 'D', 'cardio', NULL, E'4 Sets\n1:30 Assault Bike @ Hard\n0:30 Assault Bike @ Recovery\n1:30 Row @ Hard\n0:30 Row @ Recovery\n1:30 Max Burpee Box Jump Overs 20inch\nRest 2:30', 5),
('2026-11-10', 'TUE', 'S2', 'note', 'Session 2', E'Upper Strength', 6),
('2026-11-10', 'TUE', '1', 'strength', 'Bench Press', E'5 x 3 @ RPE 9\n* Rest 2:00 b/w sets', 7),
('2026-11-10', 'TUE', '2', 'accessory', NULL, E'4 Sets\n10~15 Banded Strict Pull ups\nRest 0:45\n10~15 DB Incline Bench Press\nRest 1:30', 8),
('2026-11-10', 'TUE', '3', 'accessory', NULL, E'5 Sets (Super Sets)\n9 Seated Barbell Press\n12 Pendlay Row\n15 Hang Muscle Clean\n* Rest as needed', 9),
('2026-11-10', 'TUE', '4', 'accessory', NULL, E'3 Sets\n0:30 Hollow Rock Hold\n0:30 Hollow Rock\nRest 1:00\n0:30 Arch Rock Hold\n0:30 Arch Rock\nRest as needed', 10);

-- WED 2026-11-11
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-11', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-11', 'WED', 'A', 'weightlifting', NULL, E'3 Sets\n2 Squat Clean @ 93%\nRest 0:30\n8 Squat Clean @ 70%\nRest 3:00', 2),
('2026-11-11', 'WED', 'B', 'metcon', NULL, E'3 Sets @ High Effort\n12 Cal Ski-erg\n12 Toes to bar\n12 Bar Facing Burpees\n12 Hang Power Clean 95lb\n* Rest 2:1 b/w sets', 3),
('2026-11-11', 'WED', 'C', 'accessory', NULL, E'3 Sets\n10/10 Back Rack Reverse Lunges\n* Rest 0:30\n15m DB(2) Farmers Lunges 50lb\n* Rest 0:15\n15m DB(2) Farmers Lunges 35lb\n* Rest 3:00', 4),
('2026-11-11', 'WED', 'D', 'accessory', NULL, E'3 Sets\n12/12 B-Stance DB(2) Deadlift\nRest 1:00\n24 Alter DB(2) Box Step Ups\nRest 1:00', 5),
('2026-11-11', 'WED', 'E', 'accessory', NULL, E'4 Sets\n75''s Husafell Bag Bearhug Hold 100lb\n* Rest 2:30 b/w sets', 6),
('2026-11-11', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 7),
('2026-11-11', 'WED', '1', 'accessory', NULL, E'2 Sets\n5/5 SA Quadruped Swimmer\n* Rest 60''s', 8),
('2026-11-11', 'WED', '2', 'accessory', NULL, E'2 Sets\n12/12 SA Banded Rear Delt Fly\n* Rest 60''s between Arms', 9),
('2026-11-11', 'WED', '3', 'accessory', NULL, E'2 Sets\n8/8 Single Arm Scap Push ups\n* Rest 60''s between Arms', 10),
('2026-11-11', 'WED', '4', 'accessory', NULL, E'2 Sets\n8/8 Side Lying Shoulder IR\nRest 30''s (Each Arm)\n30/30''s Band Shoulder ER Iso Hold\nRest 30''s (Each Arm)\nRest 90''s', 11),
('2026-11-11', 'WED', '5', 'accessory', NULL, E'2 Sets\n8 Barbell Pullovers\n* Rest 60''s', 12);

-- THU 2026-11-12
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-12', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-12', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-11-12', 'THU', 'B', 'weightlifting', 'EMOM 12', E'1 Behind the Neck Split Jerk @ 65~75%\n* w/ 3''s Hold in catch', 3),
('2026-11-12', 'THU', 'C', 'strength', NULL, E'3 Sets\n3 Bench Press @ 87.5%\nRest 90''s\n6 Front Squat @ 62.5%\nRest 90''s', 4),
('2026-11-12', 'THU', 'D', 'accessory', NULL, E'3 Sets\n12/12 DB Tricep Kickbacks\nRest 45''s\n24 Seated Alter Arnold Press\nRest 45''s\n12 DB Pullovers\nRest 90''s', 5),
('2026-11-12', 'THU', 'S2', 'note', 'Session 2', NULL, 6),
('2026-11-12', 'THU', '1', 'metcon', NULL, E'5 Sets\n12 GHD Sit ups\n2 Rope Climbs\n6 Squat Snatch 95lb\n2 Ring Muscle ups\n* Rest 1:30 b/w sets', 7),
('2026-11-12', 'THU', '2', 'skill', NULL, E'20 Sets\n(20''s Work / 40''s Rest)\nOdd, Wall Facing Handstand Shoulder Tap\nEven, Handstand Walk', 8),
('2026-11-12', 'THU', '3', 'accessory', NULL, E'* Mobility\n2 Sets\n30''s Elevated Pigeon Stretch (Per Side)\nRest 60''s\n30''s Couch Stretch (Per Side)\nRest 60''s\n5 Straight Leg Staggered Stance RDL (Per Side) w/ 3''s Hold in the bottom\nRest 60''s\n20''s Straddle Sit Forward Reach Assistance\nRest 60''s\n16 Straddle Bounces (8 Per Side)\nRest 60''s', 9);

-- FRI 2026-11-13
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-13', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-13', 'FRI', 'A', 'weightlifting', NULL, E'2 Clean + 1 Split Jerk\n* Load : 70(1) / 75(1) / 80(1) / 85(2) / 90(2)% of C&J\n* Rest 2:00 b/w sets', 2),
('2026-11-13', 'FRI', 'B', 'strength', 'Back Squat', E'3 x 2 @ 90%\n* Rest 3:00 b/w sets', 3),
('2026-11-13', 'FRI', 'C', 'accessory', NULL, E'3 Sets\n10 Alter Front Rack Reverse Lunges (5 Per Leg)\nRest 1:30\n15 Single Leg Banded Hamstring Curls (Per Leg)\nRest 3:00', 4),
('2026-11-13', 'FRI', 'D', 'cardio', NULL, E'6 Continuous Sets (30:00)\n2:00 Run @ RPE 7~8\n1:00 Run @ RPE 8~9\n2:00 Jog @ RPE 3', 5),
('2026-11-13', 'FRI', 'E', 'accessory', NULL, E'4 Sets\n20 Alter Toe Touches\nMax Hanging L-Sit Hold\n* Rest 2:00 b/w sets', 6),
('2026-11-13', 'FRI', 'S2', 'note', 'Session 2', NULL, 7),
('2026-11-13', 'FRI', '1', 'skill', NULL, E'5 Sets\nNegative (5''s) Top to bottom Handstand\n+ 5''s Hold + Fast up\n* Rest as needed', 8),
('2026-11-13', 'FRI', '2', 'metcon', 'EMOM Until 45 SHSPU', E'1. 6 Thruster 105lb\n2. 1 Legless RC + 1 Rope Climb\n3. Max Strict Handstand Push ups\n4. Rest\n* Time Cap 20:00', 9),
('2026-11-13', 'FRI', '3', 'accessory', NULL, E'3 Sets\n12/12 SA Landmine Row\nRest 1:00\n24 Alter Hammer Curls\nRest 1:00\n12 Barbell Skull Crushers\nRest 2:00', 10),
('2026-11-13', 'FRI', '4', 'accessory', NULL, E'3 Sets\n15 Side Plank Hip Taps (Per Side) @ 20X1 Tempo\nRest as needed\n20 Half Kneeling Landmine Rotations (10 Per Side) @ 20X1 Tempo\nRest as needed', 11);
