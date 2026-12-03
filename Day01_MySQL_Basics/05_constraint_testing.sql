/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : constraint testing
Purpose : Creates a database named college_db
Author  : saniya mol b
Date    : 03-12-2026
--------------------------------------------------
*/
USE college_db;

INSERT INTO department (department_name, building) VALUES 
('Computer Applications', 'Block A'), 
('Commerce', 'Block B');

INSERT INTO student (student_name, email, age, admission_date, department_id) VALUES 
('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);
INSERT INTO student (student_id, student_name, email, age, admission_date, department_id) VALUES (1, 'Test', 'test@gmail.com', 20, '2026-06-01', 1);
INSERT INTO student (student_name, email, age, admission_date, department_id) VALUES (NULL, 'test2@gmail.com', 20, '2026-06-01', 1);
insert INTO student (student_name, email, age, admission_date, department_id) VALUES ('Binu', 'arun@gmail.com', 22, '2026-06-01', 1);
INSERT INTO student (student_name, email, age, admission_date, department_id) VALUES ('Chandu', 'chandu@gmail.com', 15, '2026-06-01', 1);
INSERT INTO student (student_name, email, age, admission_date, department_id) VALUES ('Deepu', 'deepu@gmail.com', 21, '2026-06-01', 99);