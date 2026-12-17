/* Activity 9: Using DISTINCT
-- Objective: Retrieve unique values from tables.
*/
-- 1. Different departments
SELECT DISTINCT Department FROM Students;

-- 2. Different cities
SELECT DISTINCT City FROM Students;

-- 3. Different registration statuses
SELECT DISTINCT Status FROM Registrations;

-- 4. Different semesters
SELECT DISTINCT Semester FROM Students;

-- 5. Unique combinations of Department and City
SELECT DISTINCT Department, City FROM Students;

-- 6. Different training programmes registered
SELECT DISTINCT ProgramID FROM Registrations;