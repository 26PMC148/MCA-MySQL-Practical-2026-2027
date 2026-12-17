/* Activity 13: Using ALL with a subquery
-- Objective: Compare values against all values returned by a subquery.
*/
-- 1. Students with CGPA greater than ALL BCA students
SELECT * FROM Students 
WHERE CGPA > ALL (SELECT CGPA FROM Students WHERE Department = 'BCA');

-- 2. Registrations with score greater than ALL scores in Program 203
SELECT * FROM Registrations 
WHERE Score > ALL (SELECT Score FROM Registrations WHERE ProgramID = 203 AND Score IS NOT NULL);

-- 3. Programmes with fee greater than ALL programmes by trainer 'John Mathew'
SELECT * FROM TrainingPrograms 
WHERE Fee > ALL (SELECT Fee FROM TrainingPrograms WHERE Trainer = 'John Mathew');