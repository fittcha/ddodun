-- 11월 3주차 (11.16~11.20) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 세션 중간 소제목("Mobility")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- 리프트 웨이브(5 @ 50% 등 단계별 로딩)는 * 노트로 넣어 리프트 행 아래에 붙인다.
-- MON 2026-11-16
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-16', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-16', 'MON', 'A', 'weightlifting', 'Squat Snatch', E'* 3 reps @ 90~92%\nRest 2:30\n* 3 reps @ 92~94%\nRest 2:30\n* 3 reps @ 96%+\n* Rest 20~30''s between reps', 2),
('2026-11-16', 'MON', 'B', 'strength', 'Back Squat', E'* 5 @ 50%\n* 5 @ 60%\n* 3 @ 70%\n* 3 @ 80%\n* 1 @ 90%\n* 1 @ 95% +\n* 1 @ 100% +\n* Rest 3:00 b/w sets', 3),
('2026-11-16', 'MON', 'C', 'weightlifting', 'Push Jerk', E'4 x 2 @ 70~80%\n* Rest 2:00 b/w sets', 4),
('2026-11-16', 'MON', 'D', 'metcon', NULL, E'5 rounds for time of :\n15 Cal Row\n15 Wallball 14lb\n15m Handstand Walk\n* 7.5m x 2 or 5m x 3', 5),
('2026-11-16', 'MON', 'S2', 'note', 'Session 2', E'Skill — Ring Muscle up', 6),
('2026-11-16', 'MON', '1', 'skill', NULL, E'3 Sets\n2 Small Ring Swings\n1 Big Ring Swings w/ Open hip\n* Rest as needed', 7),
('2026-11-16', 'MON', '2', 'skill', NULL, E'3 Sets\n1 Big Ring Swings w/ Open hip & Pull\n* Rest as needed', 8),
('2026-11-16', 'MON', '3', 'skill', NULL, E'3 Sets\n1 Jumping Muscle up (Transition)\n1 Jumping Muscle up (Full) & 15''s Ring Support Hold\n* Rest as needed', 9),
('2026-11-16', 'MON', '4', 'skill', NULL, E'3 Sets\n20''s Ribcage Hold\n10''s Ring Bottom Hold\n* Rest as needed', 10),
('2026-11-16', 'MON', '5', 'metcon', NULL, E'For time of : (Quality)\n16 Ring Muscle ups\n* Every break, 12 Cal Row\n* Time Cap 20:00', 11),
('2026-11-16', 'MON', '6', 'accessory', 'EMOM 24 (4 Sets)', E'1. 9 Feet Elevated Barbell Row\n2. 15 GHD Sit ups\n3. 30 Crossover Single Under\n4. 15 DB Bent Over Reverse Fly\n5. 9 Ring Push ups\n6. Rest', 12);

-- TUE 2026-11-17
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-17', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-17', 'TUE', 'A', 'weightlifting', 'Clean & Jerk', E'Every 1:30 for 9 sets\n2 x 2 @ 70%\n2 x 1 @ 75%\n2 x 1 @ 80%', 2),
('2026-11-17', 'TUE', 'B', 'weightlifting', 'Clean Pull', E'3 x 2 @ 110% of CL 1RM\n* Rest 2:00 b/w sets', 3),
('2026-11-17', 'TUE', 'C', 'strength', 'Romanian Deadlift', E'3 x 6 @ 120% of CL 1RM', 4),
('2026-11-17', 'TUE', 'D', 'strength', 'Front Squat', E'3 x 2 @ 85%\n* Rest 2:00 b/w sets', 5),
('2026-11-17', 'TUE', 'E', 'strength', 'Bench Press', E'* Find Heavy Single\n* Rest as needed b/w sets', 6),
('2026-11-17', 'TUE', 'F', 'accessory', NULL, E'3 Sets\n10~15 Banded Strict Pull ups\nRest 0:45\n10~15 DB Incline Bench Press\nRest 1:30', 7),
('2026-11-17', 'TUE', 'S2', 'note', 'Session 2', NULL, 8),
('2026-11-17', 'TUE', '1', 'skill', 'EMOM 14', E'1~5 mins, 5~10 Strict HSPU\n6~9 mins, 1 Legless RC + 1 RC\n10~12 mins, 4~6 Wall Walks\n13~14 mins, 15~20 Chest to bar', 9),
('2026-11-17', 'TUE', '2', 'accessory', NULL, E'3 Sets\n6 Scapular Swimmers\nRest 0:30\n12 Pronated Grip Bicep Curls\nRest 0:30\n18 GHD Hip Extensions\nRest 0:30', 10),
('2026-11-17', 'TUE', '3', 'cardio', NULL, E'3 Sets\n1:00 Assault Bike @ Hard\n2:00 Assault Bike @ Recovery\n1:00 Max Target Burpees\n2:00 Box Step Ups 20inch @ Recovery\n1:00 Assault Bike @ Hard\n2:00 Assault Bike @ Recovery\n1:00 Max Burpee Box Jump Overs 20inch\nRest 2:00', 11);

-- WED 2026-11-18
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-18', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-18', 'WED', 'A', 'weightlifting', 'EMOM 6', E'5 Squat Clean @ 70%', 2),
('2026-11-18', 'WED', 'B', 'metcon', NULL, E'3 Sets @ High Effort\n15 Toes to bar\n5 Deadlift 155lb\n15 Box Jump Overs 20inch\n5 Deadlift 155lb\n12 Cal Row\n* Rest 2:1 b/w sets', 3),
('2026-11-18', 'WED', 'C', 'accessory', NULL, E'2 Sets\n15m DB Farmers Walking Lunges @ 50lb\n15m DB Farmers Walking Lunges @ 45lb\n15m DB Farmers Walking Lunges @ 40lb\n* Rest 3:00 b/w sets', 4),
('2026-11-18', 'WED', 'D', 'accessory', NULL, E'3 Sets\n8/8 Single Leg Hamstring Curl on Rower\n* Rest 90 seconds b/w sets', 5),
('2026-11-18', 'WED', 'E', 'accessory', NULL, E'Accumulate 4:00\nSorenson Hold (Back Extension Hold)\n* Whenever Break, Rest 60 seconds', 6),
('2026-11-18', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 7),
('2026-11-18', 'WED', '1', 'accessory', NULL, E'2 Sets\n5/5 SA Quadruped Swimmer\n* Rest 60''s', 8),
('2026-11-18', 'WED', '2', 'accessory', NULL, E'2 Sets\n12/12 SA Banded Rear Delt Fly\n* Rest 60''s between Arms', 9),
('2026-11-18', 'WED', '3', 'accessory', NULL, E'2 Sets\n8/8 Single Arm Scap Push ups\n* Rest 60''s between Arms', 10),
('2026-11-18', 'WED', '4', 'accessory', NULL, E'2 Sets\n8/8 Side Lying Shoulder IR\nRest 30''s (Each Arm)\n30/30''s Band Shoulder ER Iso Hold\nRest 30''s (Each Arm)\nRest 90''s', 11),
('2026-11-18', 'WED', '5', 'accessory', NULL, E'2 Sets\n8 Barbell Pullovers\n* Rest 60''s', 12);

-- THU 2026-11-19
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-19', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-19', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-11-19', 'THU', 'B', 'weightlifting', 'Overhead Squat', E'2 x 5 @ 50/60%\n2 x 3 @ 70/80%\n3 x 1 @ 85/90/95%\n* Rest 3:00 b/w sets', 3),
('2026-11-19', 'THU', 'C', 'strength', NULL, E'3 Sets\n3 Bench Press @ 90%\nRest 90''s\n6 Front Squat @ 62.5%\nRest 90''s', 4),
('2026-11-19', 'THU', 'D', 'accessory', NULL, E'3 Sets\n12/12 DB Tricep Kickbacks\nRest 45''s\n24 Seated Alter Arnold Press\nRest 45''s\n12/12 SA Overhead DB Tricep Extensions\nRest 45''s\n12 DB Chest Fly\nRest 45''s\n12 DB Pullovers\nRest 90''s', 5),
('2026-11-19', 'THU', 'S2', 'note', 'Session 2', NULL, 6),
('2026-11-19', 'THU', '1', 'metcon', NULL, E'3 Sets\n(AMRAP 6)\n4 Rope Climbs\n10 Squat Snatch 95lb\n20 GHD Sit ups\nMax Ring Muscle ups\n* Rest 3:00 b/w sets', 7),
('2026-11-19', 'THU', '2', 'skill', NULL, E'10 Sets\n(30''s Work / 30''s Rest)\nOdd, Wall Facing Handstand Shoulder Tap\nEven, Handstand Walk', 8),
('2026-11-19', 'THU', '3', 'accessory', NULL, E'* Mobility\n2 Sets\n30''s Elevated Pigeon Stretch (Per Side)\nRest 60''s\n30''s Couch Stretch (Per Side)\nRest 60''s\n5 Straight Leg Staggered Stance RDL (Per Side) w/ 3''s Hold in the bottom\nRest 60''s\n20''s Straddle Sit Forward Reach Assistance\nRest 60''s\n16 Straddle Bounces (8 Per Side)\nRest 60''s', 9);

-- FRI 2026-11-20
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-20', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-20', 'FRI', 'A', 'weightlifting', NULL, E'1 Clean + 1 Split Jerk\n* Load : 70(1) / 75(2) / 80(1) / 85(1) / 90(1) / 95(1) / 100+(2)% of C&J\n* Rest 3:00 b/w sets', 2),
('2026-11-20', 'FRI', 'B', 'strength', 'Back Squat', E'* Find Heavy Single\n* Rest 3:00 b/w sets', 3),
('2026-11-20', 'FRI', 'C', 'accessory', NULL, E'3 Sets\n8/8 Front Rack Reverse Lunges\nRest 2:00\n20 Banded Hamstring Curls\nRest 3:00', 4),
('2026-11-20', 'FRI', 'D', 'metcon', NULL, E'For time of :\n30 Toes to bar\n30 GHD Sit ups\n30 Toes to bar\n* Time Cap 8:00', 5),
('2026-11-20', 'FRI', 'E', 'cardio', NULL, E'5 Sets\n40 Double Unders\n800m Run @ RPE 7~8\n40 Double Unders\n3:00 Easy Bike-erg', 6),
('2026-11-20', 'FRI', 'S2', 'note', 'Session 2', NULL, 7),
('2026-11-20', 'FRI', '1', 'strength', NULL, E'12 Sets\n2 Banded Deadlift @ 75%\n* Rest 45''s b/w sets', 8),
('2026-11-20', 'FRI', '2', 'metcon', NULL, E'For time of :\n50 Kipping Handstand Push ups\n* Whenever Break, Perform Accumulate 1:00 Towel Grip Hang From Pull up bar\n15 Banded Pull Through\nRest 1:00', 9),
('2026-11-20', 'FRI', '3', 'accessory', NULL, E'3 Sets\n30~60''s Hollow Flutter Kicks\nRest 45 seconds\n30~60''s Weighted Plank\nRest 90 seconds', 10),
('2026-11-20', 'FRI', '4', 'skill', NULL, E'3 Sets\n5 Jumping Muscle up w/ Slow Eccentrics\nRest as needed\n5 Hip to Rings\nRest as needed\n5 Muscle up Linking Drills\nRest as needed', 11);
