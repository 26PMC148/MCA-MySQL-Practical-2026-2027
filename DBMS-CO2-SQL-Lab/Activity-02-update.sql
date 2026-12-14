/* Activity 2: Updating existing records
-- Objective: Modify student details, programme fees, and registration statuses.
*/
-- 1. Change the city of a student
UPDATE Students SET City = 'Kochi' WHERE StudentID = 105;

-- 2. Update the CGPA of a particular student
UPDATE Students SET CGPA = 7.80 WHERE StudentID = 103;

-- 3. Increase the fee of a selected training programme by 10%
UPDATE TrainingPrograms SET Fee = Fee * 1.10 WHERE ProgramID = 201;

-- 4. Change the status of a student's registration from Registered to Completed
UPDATE Registrations SET Status = 'Completed' WHERE RegistrationID = 303;

-- 5. Update the scores of all students registered for a particular training programme
UPDATE Registrations SET Score = Score + 5 WHERE ProgramID = 201 AND Score IS NOT NULL;

-- 6. Update the status of all registrations belonging to a particular programme
UPDATE Registrations SET Status = 'Completed' WHERE ProgramID = 203;

-- Verify updates
SELECT * FROM Students WHERE StudentID IN (103, 105);
SELECT * FROM TrainingPrograms WHERE ProgramID = 201;
SELECT * FROM Registrations WHERE ProgramID IN (201, 203);