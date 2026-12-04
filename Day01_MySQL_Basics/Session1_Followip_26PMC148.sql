/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Follow-up Exercise
Topic   : Managing and Querying College Database
Purpose : DML operations, ALTER TABLE, and SQL Queries
Author  : Saniya Binu
Date    : 04-12-2026
--------------------------------------------------
*/

USE college_db;
set sql_safe_updates = 0;
alter table studenta modify student_id int auto_increment;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE department;
SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO department (department_name, building) VALUES 
('Computer Applications', 'Block A'), 
('Commerce', 'Block B'),
('Science', 'Block C'),
('Arts', 'Block D');
-- 2. Insert additional students
INSERT INTO studenta (student_name, email, age, dateadm, department_id)
VALUES
('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
('Meera Joseph', 'meera@gmail.com', 20, '2026-07-10', 1),
('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 3);

-- 3. Insert courses
INSERT INTO coursee (course_name, course_code, duration, fee, status)
VALUES
('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
('BCom', 'CM101', 3, 30000.00, 'Active'),
('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Exercise 1: Update Arun Kumar's department_id to 2
UPDATE studenta 
SET department_id = 2 
WHERE student_name = 'Arun Kumar';

-- Exercise 2: Increase the fee of all courses by 10%
UPDATE coursee 
SET fee = fee * 1.10;

-- Exercise 3: Delete Amit Singh's record
DELETE FROM studenta 
WHERE student_name = 'Amit Singh';

-- Exercise 4: 
DELETE FROM department 
WHERE department_id = 3;

-- Exercise 5: Add phone_number column to student
ALTER TABLE studenta 
ADD COLUMN phone_number VARCHAR(15);

-- Exercise 6: Modify student_name to VARCHAR(100)
ALTER TABLE studenta
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- Exercise 7: Drop building column from department
ALTER TABLE department 
DROP COLUMN building;

-- Exercise 8: Students older than 20 AND in department_id 1
SELECT * FROM studenta
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Students whose email ends with @gmail.com
SELECT * FROM studenta 
WHERE email LIKE '%@gmail.com';

-- Exercise 10: List all students sorted by admission_date (newest first)
SELECT * FROM studenta 
ORDER BY dateadm DESC;

-- Exercise 11: Total number of students and average age
SELECT COUNT(*) AS total_students FROM studenta;
SELECT AVG(age) AS average_age FROM studenta;

-- Exercise 12: Number of students in each department
SELECT department_id, COUNT(*) AS student_count 
FROM studenta 
GROUP BY department_id;

-- Exercise 13: Display student name, email, and department name (INNER JOIN)
SELECT s.student_name, s.email, d.department_name 
FROM studenta s
INNER JOIN department d ON s.department_id = d.department_id;
