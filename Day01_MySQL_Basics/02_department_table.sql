/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : department table
Purpose : Creates a database named college_db
Author  : saniya mol b
Date    : 03-12-2026
--------------------------------------------------
*/
use college_db;
create table department
(
department_id int primary key auto_increment,
department_name varchar(50) not null unique,
building varchar(50) default 'Main Block'
);
describe department;