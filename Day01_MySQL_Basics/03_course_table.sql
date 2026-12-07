/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : course table 
Purpose : Creates a database named college_db
Author  : saniya mol b
Date    : 03-12-2026
--------------------------------------------------
*/

use college_db;
create table coursee
(
course_id int primary key auto_increment,
course_name varchar(50),
course_code varchar(20) unique not null,
duration int check (duration > 0),
fee decimal(10, 2) check (fee >= 0),
status varchar(20) default 'Active'

);
use college_db;
show tables;
describe coursee;
