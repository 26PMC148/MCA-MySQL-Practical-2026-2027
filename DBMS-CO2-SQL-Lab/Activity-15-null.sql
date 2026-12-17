/* Activity 15: Using IS NULL and IS NOT NULL
-- Objective: Identify missing and available values.
*/
SELECT * FROM Students WHERE City IS NULL;
SELECT * FROM Students WHERE City IS NOT NULL;
SELECT * FROM Registrations WHERE Score IS NULL;
SELECT * FROM Registrations WHERE Score IS NOT NULL;
SELECT * FROM Students WHERE CGPA IS NULL;