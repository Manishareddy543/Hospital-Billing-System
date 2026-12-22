CREATE DATABASE hospitalbilling;
use hospitalbilling;

drop database hospitalbilling;
CREATE TABLE patient(patient_id int auto_increment primary key,patient_name varchar(20) NOT NULL,patient_age int,patient_gender varchar(20),patient_phone varchar(11),patient_address varchar(50));
CREATE TABLE doctor(doctor_id int auto_increment primary key,doctor_name varchar(20) NOT NULL,specilization varchar(20),phone varchar(20),counsultency_fee decimal(10,2));
CREATE TABLE appointment(appointment_id int auto_increment primary key,patient_id INT NOT NULL,doctor_id INT NOT NULL,appointment_date date,consultency_fee DECIMAL(10,2),
foreign key(patient_id) references patient(patient_id),
foreign key(doctor_id) references doctor(doctor_id));
CREATE TABLE treatment(treatment_id int auto_increment primary key,treatment_name varchar(20) NOT NULL,cost decimal(10,2) NOT NULL);
CREATE TABLE bill(bill_id int auto_increment primary key,patient_id INT NOT NULL,doctor_id INT NOT NULL,treatment_id INT NOT NULL,bill_date date,total_amount DECIMAL(10,2),
payment_status varchar(20) default 'pending',
foreign key(patient_id) references patient(patient_id),
foreign key(doctor_id) references doctor(doctor_id),
foreign key(treatment_id) references treatment(treatment_id));

INSERT INTO patient(patient_name, patient_age, patient_gender, patient_phone, patient_address) VALUES("Ramesh",25,"Male",9876123456,"Hyderabad"),("Anu",22,"Female",7654895431,"Banglore"),("Anand",30,"Male",8968923476,"Chennai"),("Priya",34,"Female",8764987123,"Pune");
INSERT INTO doctor(doctor_name,specilization,phone,counsultency_fee) VALUES("Ajith","Ophthalmology",9856743879,500.00),("Swetha","Dermatologist",8765349876,400.00),("Manasa","Dentist",8745698532,600.00),("Akshay","Cardiologist",9875436758,800.00);
INSERT INTO treatment(treatment_name,cost) VALUES("Eye pressure test",400.00),("Acne Treatment",500.00),("Tooth extraction",1000.00),("ECG",700.00);
INSERT INTO appointment(patient_id,doctor_id,appointment_date,consultency_fee) VALUES(1,1,'2026-10-20',500.00);
INSERT INTO bill(patient_id,doctor_id,treatment_id,bill_date,total_amount,payment_status) VALUES(1,1,4,CURDATE(),700.00,"pending");


SELECT * FROM patient;
SELECT * FROM doctor;
SELECT * FROM treatment;
SELECT * FROM appointment;
SELECT * FROM bill;
DESC patient;
DESC doctor;
DESC treatment;
DESC bill;
SHOW COLUMNS FROM bill;
DELETE FROM bill;
