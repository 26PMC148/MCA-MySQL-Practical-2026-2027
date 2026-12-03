use college_db;
show databases;
create table studenta
(
student_id int primary key,
student_name varchar(50),
email varchar(100),
dateadm date,
semster int,
percentagemark float,
age int check(age>=18),
department_id int not null,
foreign key(department_id)references department(department_id)
);



