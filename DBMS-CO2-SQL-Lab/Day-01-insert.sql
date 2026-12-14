CREATE DATABASE placement_management;
USE placement_management;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);
CREATE TABLE TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100),
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration int
);
CREATE TABLE Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(30),
    Score DECIMAL(5,2),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID)
);
CREATE TABLE ScholarshipStudents (
    StudentID INT,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);

show tables;
/* Activity 1: Inserting records into tables
-- Objective: Insert sample data into Students, TrainingPrograms, and Registrations tables.
-- 1. Insert 10 students
*/
INSERT INTO Students VALUES
(101, 'Arun Kumar', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Anjali Menon', 'Female', 'MCA', 4, 9.10, 'Ernakulam'),
(103, 'Rahul Nair', 'Male', 'MBA', 2, 7.20, 'Idukki'),
(104, 'Meera Raj', 'Female', 'BCA', 4, 6.80, 'Kottayam'),
(105, 'Anoop Thomas', 'Male', 'MCA', 2, 8.00, 'Thrissur'),
(106, 'Diya Varghese', 'Female', 'MBA', 4, 5.90, 'Ernakulam'),
(107, 'Kiran Das', 'Male', 'BCA', 2, 7.50, NULL),
(108, 'Sneha Paul', 'Female', 'MCA', 4, 8.80, 'Idukki'),
(109, 'Alan Jose', 'Male', 'MBA', 2, 6.40, 'Kottayam'),
(110, 'Nandana S', 'Female', 'BCA', 3, 7.90, 'Alappuzha');

-- 2. Insert 4 training programmes
INSERT INTO TrainingPrograms VALUES
(201, 'Java Full Stack', 'Suresh Babu', 6000.00, '3 Months'),
(202, 'Python Data Science', 'Anita Roy', 7500.00, '4 Months'),
(203, 'Soft Skills & Aptitude', 'John Mathew', 2500.00, '1 Month'),
(204, 'Web Development', 'Suresh Babu', 4500.00, '2 Months');

-- 3. Insert 12 registrations
INSERT INTO Registrations VALUES
(301, 101, 201, '2026-01-10', 'Completed', 85),
(302, 102, 202, '2026-01-11', 'Completed', 92),
(303, 103, 203, '2026-01-12', 'Registered', NULL),
(304, 104, 204, '2026-01-13', 'Cancelled', NULL),
(305, 105, 201, '2026-01-14', 'Completed', 78),
(306, 106, 203, '2026-01-15', 'Registered', 45),
(307, 107, 204, '2026-01-16', 'Completed', 65),
(308, 108, 202, '2026-01-17', 'Registered', 88),
(309, 109, 203, '2026-01-18', 'Cancelled', NULL),
(310, 110, 201, '2026-01-19', 'Completed', 72),
(311, 101, 203, '2026-01-20', 'Registered', NULL),
(312, 102, 201, '2026-01-21', 'Completed', 95);

-- Verify inserted records
SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;
alter table TrainingPrograms modify Duration varchar(20);