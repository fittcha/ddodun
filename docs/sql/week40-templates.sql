-- 11월 5주차 (11.30~12.04) 운동 템플릿
-- 하루 두 세션(Session 1 / Session 2). 세션 경계는 workout_type='note' + title 인 구분선 행(section 'S1','S2').
-- Session 1 의 섹션은 A,B,C…, Session 2 는 1,2,3… 으로 센다.
-- 섹션 소제목("For reps", "Machine & BB Endurance", "Run")은 해당 섹션 첫 줄 * 노트로 넣는다.
-- 이미지의 "0:40 Rest" 형식은 노트로 잡히도록 "Rest 0:40" 으로 바꿔 적는다.
-- 세트 중간의 AMRAP(이미 N Sets 가 setInfo)은 운동 줄 끝에 "(AMRAP 1)" 로 붙인다.
-- THU 이미지의 C 중복은 순차 재할당(C,D,E,F).
-- MON 2026-11-30
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-11-30', 'MON', 'S1', 'note', 'Session 1', NULL, 1),
('2026-11-30', 'MON', 'A', 'strength', NULL, E'4 Sets\n1 Pause (5''s) Front Squat\n3 Front Squat, Climbing\n* Rest 3:00 b/w sets', 2),
('2026-11-30', 'MON', 'B', 'metcon', NULL, E'* For reps\nAMRAP 60''s\nMax reps, Thruster @ 60% of Last Heavy Single', 3),
('2026-11-30', 'MON', 'B', 'metcon', NULL, E'Rest 60''s\nAMRAP 45''s\nMax reps, Thruster @ 60% of Last Heavy Single', 4),
('2026-11-30', 'MON', 'B', 'metcon', NULL, E'Rest 45''s\nAMRAP 30''s\nMax reps, Thruster @ 60% of Last Heavy Single', 5),
('2026-11-30', 'MON', 'C', 'accessory', NULL, E'4 Sets\n8/8 Front Foot Elevated DB(2) Lunges\n* Rest 20''s b/w leg\nRest 0:45\n10 Barbell Hip Thrust w/ Pause 1''s at top\nRest 2:00', 6),
('2026-11-30', 'MON', 'D', 'metcon', NULL, E'* For reps\n3:00 Max Toes to bar\n3:00 Max Bike-erg\n1:00 Max Distance Husafell Carry 100lb\nRest 1:00\n2:00 Max Toes to bar\n2:00 Max Bike-erg\n1:00 Max Distance Husafell Carry 100lb\nRest 1:00\n1:00 Max Toes to bar\n1:00 Max Bike-erg\n1:00 Max Distance Husafell Carry 100lb', 7),
('2026-11-30', 'MON', 'S2', 'note', 'Session 2', NULL, 8),
('2026-11-30', 'MON', '1', 'strength', 'EMOM 10', E'2 Front Squat @ 63(5) / 68(5)%', 9),
('2026-11-30', 'MON', '2', 'weightlifting', 'E2MOM x 6', E'1 Power Snatch + 2 Overhead Squat + 1 TnG Squat Snatch\n* Load : 50% ~ Climbing', 10),
('2026-11-30', 'MON', '3', 'metcon', NULL, E'* Machine & BB Endurance\n3 Sets\n(AMRAP 2)\n12 Cal Row\n12 Power Snatch 65lb\nMax Overhead Squat\nRest 2:00', 11),
('2026-11-30', 'MON', '4', 'accessory', NULL, E'3 Sets (Quality)\n8 Seated Barbell Press\n12 DB Reverse Fly\n0:45 Ring Full Plank Hold', 12);

-- TUE 2026-12-01
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-12-01', 'TUE', 'S1', 'note', 'Session 1', NULL, 1),
('2026-12-01', 'TUE', 'A', 'strength', 'Bench Press', E'* Build to a Single @ 90~92% of Last Week', 2),
('2026-12-01', 'TUE', 'B', 'strength', 'Bench Press', E'3 x 5 @ 80% of Today Heavy Single\n* Rest 2:00 b/w sets', 3),
('2026-12-01', 'TUE', 'C', 'accessory', NULL, E'3 Sets\n8 Reverse Grip Barbell Row\nRest 0:45\n8 Inverted Row (Chest to Barbell)\nRest 1:30', 4),
('2026-12-01', 'TUE', 'D', 'cardio', 'EMOM 20', E'1. 0:30 Max Shuttle Run (7.5m)\n2. 0:30 Max Double Unders\n3~4. 20~24 Cal Row @ Hard Pace', 5),
('2026-12-01', 'TUE', 'S2', 'note', 'Session 2', NULL, 6),
('2026-12-01', 'TUE', '1', 'skill', 'AMRAP 10', E'0:30 Wall Facing Handstand Hold\n10m Handstand Walk', 7),
('2026-12-01', 'TUE', '2', 'metcon', NULL, E'3 Sets\n7 Wall Walks\n14 Chest to bar\n7 Bar Muscle ups\n14 Wallball 20lb\n* Rest 1:1 b/w sets', 8),
('2026-12-01', 'TUE', '3', 'accessory', NULL, E'3 Sets\n0:15 Ring Support Hold\nRest 0:30\n0:15 Ring Bottom Hold\nRest 0:30\n0:20 DB Head Pinch Hold\nRest 1:00', 9),
('2026-12-01', 'TUE', '4', 'accessory', NULL, E'3 Sets\n21s EZ Bar Curls\n* Rest 3:00 b/w sets\n* 7 reps "Bottom to Half"\n* 7 reps "Half to Full"\n* 7 reps "Full ROM"', 10);

-- WED 2026-12-02
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-12-02', 'WED', 'S1', 'note', 'Session 1', NULL, 1),
('2026-12-02', 'WED', 'A', 'weightlifting', 'Power Snatch', E'6 x 5 reps (Time Cap 0:30)\n* Rest 2:00 b/w Sets\n* Load : 68% ~ Climbing\n* Heavier than Last Week', 2),
('2026-12-02', 'WED', 'B', 'strength', NULL, E'2 Sets\n(Every 0:30 for 5 sets)\n3 Back Squat @ 84% of Last Week (Heavy 5)\n* Rest 3:00 b/w sets', 3),
('2026-12-02', 'WED', 'C', 'strength', NULL, E'Every 1:30 for 8 Sets\n12m York Walk', 4),
('2026-12-02', 'WED', 'D', 'metcon', 'AMRAP 10', E'6 Strict Handstand Push ups\n8 Cal Assault Bike\n10 Toes to bar', 5),
('2026-12-02', 'WED', 'E', 'accessory', NULL, E'3 Sets\n0:20 Hanging L-Sit Hold\nRest 0:45\n0:40 Elbow Plank Hold\nRest 0:45\n0:40 Sorenson Hold\nRest 2:00', 6),
('2026-12-02', 'WED', 'S2', 'note', 'Session 2', E'REST DAY · Mobility', 7),
('2026-12-02', 'WED', '1', 'accessory', NULL, E'3 Sets\n0:30 KB Bent Arm Lat Stretch\nRest 0:40', 8),
('2026-12-02', 'WED', '2', 'accessory', NULL, E'2 Sets\n0:40 ER Capacity Hold\nRest 0:40', 9),
('2026-12-02', 'WED', '3', 'accessory', NULL, E'2 Sets\n0:30 Elevated Pigeon Stretch (Per Side)\nRest 0:30', 10),
('2026-12-02', 'WED', '4', 'accessory', NULL, E'2 Sets\n3 Weighted Adductor Stretch (Per Side)\n* 3''s Eccentric\nRest 1:00', 11),
('2026-12-02', 'WED', '5', 'accessory', NULL, E'2 Sets\n8 Deficit RDL\n* 3s eccentric + 1''s Pause in the bottom\nRest 1:00', 12);

-- THU 2026-12-03
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-12-03', 'THU', 'S1', 'note', 'Session 1', NULL, 1),
('2026-12-03', 'THU', 'A', 'metcon', 'EMOM 40', NULL, 2),
('2026-12-03', 'THU', 'B', 'weightlifting', 'E2MOM x 8', E'Power Clean + Hang Power Clean + Front Squat + Split Jerk @ 55~65% of 1RM', 3),
('2026-12-03', 'THU', 'C', 'weightlifting', NULL, E'Every 0:30 for 15 sets\n1 Squat Snatch @ 72(5) / 75(5) / 78(5)%', 4),
('2026-12-03', 'THU', 'D', 'strength', 'TnG Deadlift', E'3 x 12 @ 55~65% of Last Week (Heavy 2)\n* Rest 2:00 b/w sets', 5),
('2026-12-03', 'THU', 'E', 'metcon', NULL, E'5 Sets\n8 Cal Ski-erg\n12 GHD Sit ups\nMax Ring Muscle ups (AMRAP 1)\n* Rest 2:00 b/w sets', 6),
('2026-12-03', 'THU', 'F', 'accessory', NULL, E'3 Sets\n20 Russian Twist\nRest 0:15\n20 Tuck ups\nRest 0:15\n20''s Hollow Rock Hold\nRest 3:00', 7),
('2026-12-03', 'THU', 'S2', 'note', 'Session 2', NULL, 8),
('2026-12-03', 'THU', '1', 'weightlifting', 'E2MOM x 5', E'1 Push Press + 2 Push Jerk + 3 Split Jerk @ 70~80%\n* Based on Push Press', 9),
('2026-12-03', 'THU', '2', 'metcon', NULL, E'4 Sets\n12 Cal Bike-erg\n9m DB(2) Front Rack Lunges 25lb\n12 DB Push ups\n9m Barbell Front Rack Walking Lunges 55lb\n* Rest 2:00 b/w sets', 10),
('2026-12-03', 'THU', '3', 'accessory', NULL, E'4 Sets\n8 DB Incline Bench Press\nRest 1:00\n8 Chest Supported Incline DB Row\nRest 2:00', 11),
('2026-12-03', 'THU', '4', 'accessory', NULL, E'3 Sets\n16 KB Halo''s from standing\nRest 1:00\n16 Alter Kneeling Landmine Rotation\nRest 1:00', 12);

-- FRI 2026-12-04
INSERT INTO ddodun.workout_templates (date, day_of_week, section, workout_type, title, description, sort_order) VALUES
('2026-12-04', 'FRI', 'S1', 'note', 'Session 1', NULL, 1),
('2026-12-04', 'FRI', 'A', 'strength', 'Shoulder Press', E'8 x 3 @ 60%\n* Rest 1:30 b/w sets', 2),
('2026-12-04', 'FRI', 'B', 'skill', 'EMOM 12', E'Odd, 1 Legless Rope Climb\nEven, 15 GHD Sit ups', 3),
('2026-12-04', 'FRI', 'B', 'skill', NULL, E'Rest 3:00\n3 Sets\n20 GHD Sit ups\nRest 0:30\nMax Rope Climbs (AMRAP 1:30)\n* Rest 3:00 b/w sets', 4),
('2026-12-04', 'FRI', 'C', 'strength', NULL, E'5 Sets\n3~5 Weighted Strict Pull ups\nRest 1:00\n0:30 Max Kipping HSPU\nRest 2:00', 5),
('2026-12-04', 'FRI', 'D', 'cardio', NULL, E'* Run\n10:00 Run @ Speed 8~9', 6),
('2026-12-04', 'FRI', 'D', 'cardio', NULL, E'Rest 3:00\n8 Sets\n400m Run @ Speed 10~11\n1:30 Run @ Speed 6~7\n* After Last Set + 5:00 @ Speed 8~9', 7),
('2026-12-04', 'FRI', 'S2', 'note', 'Session 2', NULL, 8),
('2026-12-04', 'FRI', '1', 'cardio', NULL, E'4 Sets\n6 Cal Ski-erg @ RPE 10\n12 Cal Ski-erg @ RPE 8~9\n18 Cal Ski-erg @ RPE 7~8\nRest 2:30\n6 Cal Assault Bike @ RPE 10\n12 Cal Assault Bike @ RPE 8~9\n18 Cal Assault Bike @ RPE 7~8', 9),
('2026-12-04', 'FRI', '2', 'accessory', NULL, E'3 Sets\n30 Alter Landmine Rotations\nRest 0:30\n15/15 Wide Stance Band Rotation\nRest 1:00', 10),
('2026-12-04', 'FRI', '3', 'accessory', NULL, E'3 Sets (Quality)\n15/15 KB Front Rack RNT Split Squat\n15/15 Banded Clamshells\n15 Banded External Rotation to Facepull\n1:00 Passive Hang', 11);
