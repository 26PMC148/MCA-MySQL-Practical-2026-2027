/* Activity 4: Inserting records using a subquery
-- Objective: Populate ScholarshipStudents table with students having CGPA >= 8.0.
*/
-- 1. Insert eligible students using subquery
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- 2. Display all records in ScholarshipStudents
SELECT * FROM ScholarshipStudents;

-- 3. Update CGPA of a student in Students table to make them eligible
UPDATE Students SET CGPA = 8.20 WHERE StudentID = 110;

-- 4. Insert newly eligible students (avoiding duplicates)
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0 AND StudentID NOT IN (SELECT StudentID FROM ScholarshipStudents);

-- 5. Verify records
SELECT * FROM ScholarshipStudents;