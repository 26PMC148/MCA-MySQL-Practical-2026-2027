# DBMS-CO2-SQL-Lab
## Module 2: DML Commands and Basic SELECT Statements

### Student Details
* **Name:** Saniya Mol B
* **Register Number:** 26pmc148
* **Course:** MCA (2026–2027)

---

### 1. Scenario
**College Student Training and Placement Management System**  
This repository contains SQL lab exercises demonstrating Data Manipulation Language (DML) commands, transaction control (`COMMIT`, `ROLLBACK`), and `SELECT` queries with various operators and conditions.

### 2. Database Structure
* **`Students`** (`StudentID`, `StudentName`, `Gender`, `Department`, `Semester`, `CGPA`, `City`)
* **`TrainingPrograms`** (`ProgramID`, `ProgramName`, `Trainer`, `Fee`, `Duration`)
* **`Registrations`** (`RegistrationID`, `StudentID`, `ProgramID`, `RegistrationDate`, `Status`, `Score`)
* **`ScholarshipStudents`** (`StudentID`, `StudentName`, `Department`, `CGPA`)

---

### 3. Lab Activities List

| Activity | Topic / SQL Concept | File Name |
| :--- | :--- | :--- |
| **Activity 01** | Inserting records (`INSERT INTO`) | `Activity-01-Insert.sql` |
| **Activity 02** | Updating existing records (`UPDATE`) | `Activity-02-Update.sql` |
| **Activity 03** | Deleting records (`DELETE`) | `Activity-03-Delete.sql` |
| **Activity 04** | Inserting records using a subquery | `Activity-04-Insert-Subquery.sql` |
| **Activity 05** | Transaction management – `COMMIT` | `Activity-05-Commit.sql` |
| **Activity 06** | Transaction management – `ROLLBACK` | `Activity-06-Rollback.sql` |
| **Activity 07** | Simple `SELECT` statements | `Activity-07-Simple-Select.sql` |
| **Activity 08** | Arithmetic operators (`+`, `-`, `*`, `/`) | `Activity-08-Arithmetic.sql` |
| **Activity 09** | Using `DISTINCT` | `Activity-09-Distinct.sql` |
| **Activity 10** | Comparison operators (`>`, `<`, `=`, `<>`, `>=`, `<=`) | `Activity-10-Comparison.sql` |
| **Activity 11** | Using `BETWEEN` | `Activity-11-Between.sql` |
| **Activity 12** | Using `IN` | `Activity-12-In.sql` |
| **Activity 13** | Using `ALL` with a subquery | `Activity-13-All.sql` |
| **Activity 14** | Pattern matching using `LIKE` (`%`, `_`) | `Activity-14-Like.sql` |
| **Activity 15** | Using `IS NULL` and `IS NOT NULL` | `Activity-15-Null.sql` |
| **Activity 16** | Logical operator – `AND` | `Activity-16-And.sql` |
| **Activity 17** | Logical operator – `OR` | `Activity-17-Or.sql` |
| **Activity 18** | Logical operator – `NOT` | `Activity-18-Not.sql` |
| **Activity 19** | Combining logical operators | `Activity-19-Combined-Queries.sql` |
| **Activity 20** | Consolidated Challenge – Placement Officer's Report | `Activity-20-Placement-Challenge.sql` |