create database if not exists citycare_db;
use citycare_db;
CREATE TABLE department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    floor_number INT NOT NULL
);
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    medical_reg_no VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(500) NOT NULL,
    email VARCHAR(500) NOT NULL,
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES department (department_id)
);
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    blood_group VARCHAR(5) NOT NULL,
    CHECK (blood_group IN ('A+' , 'A-',
        'B+',
        'B-',
        'AB+',
        'AB-',
        'O+',
        'O-'))
);
CREATE TABLE appoinment (
    appoinment_id INT AUTO_INCREMENT PRIMARY KEY,
    appoinment_time DATETIME NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    CHECK (status IN ('Scheduled' , 'Completed', 'Cancelled')),
    FOREIGN KEY (doctor_id)
        REFERENCES doctor (doctor_id),
    FOREIGN KEY (patient_id)
        REFERENCES patient (patient_id)
);
show tables;
describe department;
describe doctor;
describe patient;
describe appoinment;
insert into department (department_name, floor_number)values('cardiology',2),('pediatrics',3),('orthopedics',1);
insert into doctor(medical_reg_no,full_name, specialization ,email,department_id)values('MED1001','dr.arun menon','cardiologist','arun.menon@citycare.com',1),('MED10012', 'Dr. Priya Nair', 'Pediatrician', 'priya.nair@citycare.com', 2);
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group) VALUES ('Rahul Krishnan', '1990-05-14', '9876543210', 'O+'),('Meera Das', '1985-11-22', '9123456789', 'A+');
INSERT INTO appoinment (appoinment_time, doctor_id, patient_id) VALUES ('2026-12-10 10:30:00', 1, 1);
INSERT INTO appoinment (appoinment_time, doctor_id, patient_id, status) VALUES ('2026-12-11 14:00:00', 2, 2, 'Completed');
INSERT INTO doctor (medical_reg_no, full_name, specialization, email, department_id) VALUES ('MED1003', 'Dr. Suresh Kumar', 'Surgeon', 'suresh@citycare.com', 99);
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group) VALUES ('Anil Varma', '1995-08-10', '9988776655', 'C+');
INSERT INTO patient (full_name, date_of_birth, phone_number, blood_group) VALUES ('Kiran Raj', '1992-03-19', '9876543210', 'B+');
INSERT INTO doctor (medical_reg_no, specialization, email, department_id) VALUES ('MED1004', 'Orthopedist', 'ortho@citycare.com', 3);