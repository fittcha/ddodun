-- 11월 4주차 (11.23~11.27) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 섹션 소제목("Machine & BB Endurance", "Mobility", "Run")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- 이미지의 "0:40 Rest" 형식은 노트로 잡히도록 "Rest 0:40" 으로 바꿔 적는다.
-- MON 2026-11-23
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-23', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-23', 'MON', 'A', 'weightlifting', 'Squat Clean Thruster', E'* Find Heavy', 2),
('2026-11-23', 'MON', 'B', 'strength', NULL, E'2 Sets\n10 Thruster @ 40%\nRest 0:30\n7 Thruster @ 55%\nRest 0:30\n4 Thruster @ 70%\nRest 3:00\n* Based on Today Heavy Single', 3),
('2026-11-23', 'MON', 'C', 'accessory', NULL, E'4 Sets\n6/6 Front Foot Elevated DB(2) Lunges\nRest 0:45\n8 Barbell Hip Thrust w/ Pause 2''s at top\nRest 2:00', 4),
('2026-11-23', 'MON', 'D', 'skill', NULL, E'2 Sets\n1:00 Max Strict Handstand Push ups\n1:00 Max Wall Walks\n1:00 Max Line Facing Burpees\nRest 2:00\n1:00 Max Toes to bar\n1:00 Max GHD Sit ups\n1:00 Max Distance Handstand Walk\nRest 4:00', 5),
('2026-11-23', 'MON', 'S2', 'note', 'Session 2', NULL, 6),
('2026-11-23', 'MON', '1', 'strength', 'EMOM 10', E'2 Front Squat @ 60(5) / 65(5)%', 7),
('2026-11-23', 'MON', '2', 'weightlifting', 'E2MOM x 6', E'2 TnG Power Snatch + 2 Overhead Squat\n* Load : 50% ~ Climbing', 8),
('2026-11-23', 'MON', '3', 'metcon', NULL, E'* Machine & BB Endurance\nAMRAP 2\n20 Cal Row\nMax Power Snatch 65lb', 9),
('2026-11-23', 'MON', '3', 'metcon', NULL, E'Rest 2:00\nAMRAP 2\n20 Cal Row\nMax Overhead Squat 65lb', 10),
('2026-11-23', 'MON', '3', 'metcon', NULL, E'Rest 2:00\nAMRAP 2\nMax Clean & Jerk 65lb', 11),
('2026-11-23', 'MON', '4', 'accessory', NULL, E'3 Sets (Quality)\n10 Seated Barbell Press\n15 DB Reverse Fly\n0:45 Ring Full Plank Hold', 12);

-- TUE 2026-11-24
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-24', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-24', 'TUE', 'A', 'strength', 'Bench Press', E'* Find Heavy Single', 2),
('2026-11-24', 'TUE', 'B', 'strength', 'Bench Press', E'3 x 5 @ 75% of Today Heavy\n* Rest 2:00 b/w sets', 3),
('2026-11-24', 'TUE', 'C', 'accessory', NULL, E'3 Sets\n8 Reverse Grip Barbell Row\nRest 0:45\n8 Inverted Row (Chest to Barbell)\nRest 1:30', 4),
('2026-11-24', 'TUE', 'D', 'cardio', NULL, E'5 Sets\n(4:00 On / 1:00 Off)\n10 Shuttle Run (7.5m x 2 = 1)\n75 Double Unders\nMax Cal Row', 5),
('2026-11-24', 'TUE', 'S2', 'note', 'Session 2', NULL, 6),
('2026-11-24', 'TUE', '1', 'metcon', NULL, E'3 Sets\n10 Cal Ski-erg\n1:00 Handstand Hold\n10 Cal Ski-erg\n20 Toes to ring\n* Rest 2:00 b/w sets', 7),
('2026-11-24', 'TUE', '2', 'accessory', NULL, E'3 Sets\n0:10 Ring Support Hold\nRest 0:30\n0:10 Ring Bottom Hold\nRest 0:30\n0:20 DB Head Pinch Hold\nRest 1:00', 8),
('2026-11-24', 'TUE', '3', 'accessory', NULL, E'5 Sets\n10/10 SA Overhead DB Tricep Extension\n* Rest as needed b/w sets', 9);

-- WED 2026-11-25
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-25', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-25', 'WED', 'A', 'weightlifting', 'Power Snatch', E'6 x 5 reps (Time Cap 0:30)\n* Rest 2:00 b/w Sets\n* Load : 65% ~ Climbing', 2),
('2026-11-25', 'WED', 'B', 'strength', 'Back Squat', E'* Find Heavy 5', 3),
('2026-11-25', 'WED', 'C', 'strength', NULL, E'Every 0:30 x 5\n3 Back Squat @ 84% of Today Heavy 5', 4),
('2026-11-25', 'WED', 'D', 'metcon', NULL, E'6 Sets\n0:20 Max KB(2) Snatch 16kg\nRest 0:40', 5),
('2026-11-25', 'WED', 'E', 'accessory', NULL, E'Accumulate 5:00\nL-Sit Hold (Parallette Bar)\n* Whenever Break, Rest 60 seconds', 6),
('2026-11-25', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 7),
('2026-11-25', 'WED', '1', 'accessory', NULL, E'3 Sets\n0:30 KB Bent Arm Lat Stretch\nRest 0:45', 8),
('2026-11-25', 'WED', '2', 'accessory', NULL, E'2 Sets\n0:40 ER Capacity Hold\nRest 0:40', 9),
('2026-11-25', 'WED', '3', 'accessory', NULL, E'2 Sets\n0:30 Elevated Pigeon Stretch (Per Side)\nRest 0:30', 10),
('2026-11-25', 'WED', '4', 'accessory', NULL, E'2 Sets\n3 Weighted Adductor Stretch (Per Side)\n* 3''s Eccentric\nRest 1:00', 11),
('2026-11-25', 'WED', '5', 'accessory', NULL, E'2 Sets\n8 Deficit RDL\n* 3s eccentric + 1''s Pause in the bottom\nRest 1:00', 12);

-- THU 2026-11-26
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-26', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-26', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-11-26', 'THU', 'B', 'weightlifting', 'E2MOM x 8', E'Power Clean + Hang Power Clean + Front Squat + Split Jerk @ 65% of 1RM', 3),
('2026-11-26', 'THU', 'C', 'strength', 'Deadlift', E'* Find Heavy 2', 4),
('2026-11-26', 'THU', 'D', 'skill', NULL, E'3 Sets\n1 Wall Walk into 10''s Wall Facing HS Hold into 12 Alter Shoulder taps\n* Rest as needed b/w sets', 5),
('2026-11-26', 'THU', 'E', 'metcon', NULL, E'5 Sets\n(2 min On / 1 min Off)\n20 Russian KBS 20kg\nMax Distance Handstand Walk', 6),
('2026-11-26', 'THU', 'S2', 'note', 'Session 2', NULL, 7),
('2026-11-26', 'THU', '1', 'weightlifting', 'E2MOM x 5', E'2 Push Press + 2 Push Jerk + 2 Split Jerk @ 65~75%', 8),
('2026-11-26', 'THU', '2', 'metcon', NULL, E'6 Sets (Unbroken)\n5 Power Clean 65lb\n5m Front Rack Lunges 65lb\n5 Push Press 65lb\n5m Overhead Walking Lunges 65lb\n* Rest 2:00 b/w sets', 9),
('2026-11-26', 'THU', '3', 'accessory', NULL, E'3 Sets\n0:15 Hanging L-Sit Hold\nRest 0:30\n0:45 Elbow Plank Hold\nRest 0:30\n0:45 Sorenson Hold\nRest 1:30', 10),
('2026-11-26', 'THU', '4', 'accessory', NULL, E'* Mobility\n5 Sets (Quality)\n10 Alter Hamstring Walkout\n10/10 Single Leg Calf Raise\n10/10 Copenhagen Plank Hip Taps', 11);

-- FRI 2026-11-27
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-27', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-27', 'FRI', 'A', 'strength', 'Shoulder Press', E'8 x 2 @ 60%\n* Rest 1:30 b/w sets', 2),
('2026-11-27', 'FRI', 'B', 'skill', 'EMOM 10', E'Odd, 1 Legless Rope Climb\nEven, 15 GHD Sit ups', 3),
('2026-11-27', 'FRI', 'B', 'skill', NULL, E'— Followed by —\nEMOM 5\n0:40 Max Rope Climbs\nRest 0:20', 4),
('2026-11-27', 'FRI', 'C', 'accessory', NULL, E'3 Sets\n5/5 KB Windmills\nRest 1:00\n5/5 Pallof Presses\nRest 1:00', 5),
('2026-11-27', 'FRI', 'D', 'cardio', NULL, E'* Run\n10:00 Easy Run (Warm up)', 6),
('2026-11-27', 'FRI', 'D', 'cardio', NULL, E'Rest 3:00\n6 Sets\n400m Run @ RPE 8~9\n1:30 Jog\n* After Last Set + 5:00 Jog', 7),
('2026-11-27', 'FRI', 'S2', 'note', 'Session 2', NULL, 8),
('2026-11-27', 'FRI', '1', 'metcon', NULL, E'2 Sets\n(AMRAP 4)\n30 Wallball 14lb\n30 WB Box Step Overs 20inch\nMax Ring Muscle ups', 9),
('2026-11-27', 'FRI', '1', 'metcon', NULL, E'Rest 2:00\nAMRAP 4\n30 Cal Row\n60 Double Unders\nMax Ring Muscle ups\n* Rest 2:00', 10),
('2026-11-27', 'FRI', '2', 'accessory', NULL, E'3 Sets\n20 Alter Landmine Rotations\nRest 0:30\n10/10 Wide Stance Band Rotation\nRest 1:00', 11),
('2026-11-27', 'FRI', '3', 'accessory', NULL, E'3 Sets (Quality)\n10/10 KB Front Rack RNT Split Squat\n10/10 Banded Clamshells\n10 Banded External Rotation to Facepull\n1:00 Passive Hang', 12);
