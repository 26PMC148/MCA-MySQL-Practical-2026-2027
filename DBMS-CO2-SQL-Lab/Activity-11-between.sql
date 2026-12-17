/* Activity 11: Using BETWEEN
-- Objective: Filter records within inclusive ranges.
*/
SELECT * FROM Students WHERE CGPA BETWEEN 7.0 AND 8.5;
SELECT * FROM Students WHERE CGPA BETWEEN 6.0 AND 7.5;
SELECT * FROM TrainingPrograms WHERE Fee BETWEEN 3000 AND 8000;
SELECT * FROM Registrations WHERE Score BETWEEN 60 AND 80;
SELECT * FROM Students WHERE Semester BETWEEN 2 AND 4;