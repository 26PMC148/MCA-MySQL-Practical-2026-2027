/* Activity 12: Using IN
-- Objective: Match values against a specified list.
*/
SELECT * FROM Students WHERE Department IN ('MCA', 'MBA', 'BCA');
SELECT * FROM Students WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');
SELECT * FROM Registrations WHERE Status IN ('Registered', 'Completed');
SELECT * FROM TrainingPrograms WHERE Trainer IN ('Suresh Babu', 'Anita Roy');
SELECT * FROM Students WHERE Semester IN (2, 3, 4);