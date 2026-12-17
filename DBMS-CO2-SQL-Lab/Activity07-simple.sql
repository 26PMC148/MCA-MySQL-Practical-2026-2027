/* Activity 7: Simple SELECT statements
-- Objective: Retrieve specific columns and use column aliases.
*/
-- 1. Display all records from Students
SELECT * FROM Students;

-- 2. Display all records from TrainingPrograms
SELECT * FROM TrainingPrograms;

-- 3. Display all records from Registrations
SELECT * FROM Registrations;

-- 4. Display StudentName, Department and CGPA
SELECT StudentName, Department, CGPA FROM Students;

-- 5. Display ProgramName and Fee
SELECT ProgramName, Fee FROM TrainingPrograms;

-- 6. Display StudentID, ProgramID and Status
SELECT StudentID, ProgramID, Status FROM Registrations;

-- 7. Display names and CGPAs using aliases
SELECT StudentName AS 'Student Name', CGPA AS 'Grade Point' FROM Students;