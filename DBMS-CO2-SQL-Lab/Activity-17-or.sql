/* Activity 17: Using OR
-- Objective: Retrieve records matching at least one condition.
*/
SELECT * FROM Students WHERE Department = 'MCA' OR Department = 'MBA';
SELECT * FROM Students WHERE City = 'Kottayam' OR City = 'Idukki';
SELECT * FROM Students WHERE CGPA > 8.5 OR Semester = 4;
SELECT * FROM Registrations WHERE Status = 'Registered' OR Status = 'Completed';