/* Activity 20: Consolidated Challenge – Placement Officer's Report
-- Objective: Integrated SQL queries covering all Module 2 concepts.
*/
-- 1. Display all students belonging to MCA and MBA
SELECT * FROM Students WHERE Department IN ('MCA', 'MBA');

-- 2. Identify students with CGPA above 8.0
SELECT * FROM Students WHERE CGPA > 8.0;

-- 3. Students whose CGPA is higher than every student in BCA
SELECT * FROM Students WHERE CGPA > ALL (SELECT CGPA FROM Students WHERE Department = 'BCA');

-- 4. Display students from Kottayam, Idukki and Ernakulam
SELECT * FROM Students WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- 5. Names starting with 'A' and CGPA above 7.0
SELECT * FROM Students WHERE StudentName LIKE 'A%' AND CGPA > 7.0;

-- 6. CGPA between 7.0 and 9.0, excluding Kottayam
SELECT * FROM Students WHERE (CGPA BETWEEN 7.0 AND 9.0) AND City <> 'Kottayam';

-- 7. Completed training with score above 75
SELECT * FROM Registrations WHERE Status = 'Completed' AND Score > 75;

-- 8. Students who have not yet received scores
SELECT * FROM Registrations WHERE Score IS NULL;

-- 9. Calculate training fee after 10% discount
SELECT ProgramName, Fee, Fee * 0.90 AS DiscountedFee FROM TrainingPrograms;

-- 10. Insert eligible students into ScholarshipStudents using subquery
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA FROM Students
WHERE CGPA >= 8.0 AND StudentID NOT IN (SELECT StudentID FROM ScholarshipStudents);

-- 11. Update status of selected registrations
UPDATE Registrations SET Status = 'Completed' WHERE RegistrationID = 306;
set sql_safe_updates=0;
-- 12. Delete cancelled registrations
DELETE FROM Registrations WHERE Status = 'Cancelled';

-- 13. Demonstrate transaction using COMMIT
START TRANSACTION;
UPDATE TrainingPrograms SET Fee = Fee + 200 WHERE ProgramID = 204;
COMMIT;

-- 14. Demonstrate transaction using ROLLBACK
START TRANSACTION;
DELETE FROM TrainingPrograms WHERE ProgramID = 204;
ROLLBACK;