 /* Activity 16: Using AND
-- Objective: Combine multiple mandatory conditions.
*/
SELECT * FROM Students WHERE CGPA > 7.5 AND Department = 'MCA';
SELECT * FROM Students WHERE CGPA > 8.0 AND Semester = 2;
SELECT * FROM Students WHERE City = 'Kottayam' AND CGPA > 7.0;
SELECT * FROM Registrations WHERE Status = 'Completed' AND Score > 70;