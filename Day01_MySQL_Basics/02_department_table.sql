use college_db;
create table department
(
department_id int primary key auto_increment,
department_name varchar(50) not null unique,
building varchar(50) default 'Main Block'
);