/* Activity 19: Combining logical operators
-- Objective: Use AND, OR, NOT with parentheses for operator precedence.
*/
-- 1. MCA students with CGPA > 8.0 in Semester 2 or 4
SELECT * FROM Students 
WHERE Department = 'MCA' AND CGPA > 8.0 AND (Semester = 2 OR Semester = 4);

-- 2. MCA or MBA students with CGPA > 7.5
SELECT * FROM Students 
WHERE (Department = 'MCA' OR Department = 'MBA') AND CGPA > 7.5;

-- 3. Registrations Completed with score > 70 OR Registered with score > 80
SELECT * FROM Registrations 
WHERE (Status = 'Completed' AND Score > 70) OR (Status = 'Registered' AND Score > 80);

-- 4. Students NOT from Kottayam with CGPA > 7.0
SELECT * FROM Students 
WHERE NOT City = 'Kottayam' AND CGPA > 7.0;

-- 5. Students with CGPA between 7.0 and 9.0 in MCA or MBA
SELECT * FROM Students 
WHERE (CGPA BETWEEN 7.0 AND 9.0) AND Department IN ('MCA', 'MBA');