/* Activity 14: Using LIKE
-- Objective: Perform pattern matching using % and _.
*/
SELECT * FROM Students WHERE StudentName LIKE 'A%';
SELECT * FROM Students WHERE StudentName LIKE '%a';
SELECT * FROM Students WHERE StudentName LIKE '%an%';
SELECT * FROM Students WHERE StudentName LIKE '_a%';
SELECT * FROM TrainingPrograms WHERE ProgramName LIKE '%Java%';
SELECT * FROM Students WHERE StudentName LIKE '_____';