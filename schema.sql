CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

CREATE TABLE departments (
 department_id INT AUTO_INCREMENT PRIMARY KEY,
 department_name VARCHAR(80) NOT NULL UNIQUE
);
CREATE TABLE doctors (
 doctor_id INT AUTO_INCREMENT PRIMARY KEY,
 doctor_name VARCHAR(100) NOT NULL,
 specialization VARCHAR(100) NOT NULL,
 department_id INT NOT NULL,
 consultation_fee DECIMAL(10,2) NOT NULL CHECK (consultation_fee >= 0),
 FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
CREATE TABLE patients (
 patient_id INT AUTO_INCREMENT PRIMARY KEY,
 patient_name VARCHAR(100) NOT NULL,
 date_of_birth DATE,
 gender ENUM('F','M','OTHER'),
 phone VARCHAR(20) UNIQUE,
 city VARCHAR(80),
 registered_on DATE NOT NULL
);
CREATE TABLE appointments (
 appointment_id INT AUTO_INCREMENT PRIMARY KEY,
 patient_id INT NOT NULL,
 doctor_id INT NOT NULL,
 appointment_date DATETIME NOT NULL,
 reason VARCHAR(255),
 status ENUM('SCHEDULED','COMPLETED','CANCELLED') DEFAULT 'SCHEDULED',
 FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
 FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);
CREATE TABLE medical_records (
 record_id INT AUTO_INCREMENT PRIMARY KEY,
 appointment_id INT NOT NULL UNIQUE,
 diagnosis VARCHAR(255) NOT NULL,
 notes TEXT,
 recorded_on DATE NOT NULL,
 FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
CREATE TABLE prescriptions (
 prescription_id INT AUTO_INCREMENT PRIMARY KEY,
 record_id INT NOT NULL,
 medicine_name VARCHAR(120) NOT NULL,
 dosage VARCHAR(100),
 duration_days INT CHECK (duration_days > 0),
 FOREIGN KEY (record_id) REFERENCES medical_records(record_id)
);
CREATE TABLE bills (
 bill_id INT AUTO_INCREMENT PRIMARY KEY,
 appointment_id INT NOT NULL UNIQUE,
 bill_date DATE NOT NULL,
 consultation_amount DECIMAL(10,2) NOT NULL CHECK (consultation_amount >= 0),
 other_charges DECIMAL(10,2) DEFAULT 0 CHECK (other_charges >= 0),
 payment_status ENUM('PENDING','PAID','REFUNDED') DEFAULT 'PENDING',
 FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);
CREATE INDEX idx_appointments_date ON appointments(appointment_date);
CREATE INDEX idx_appointments_doctor ON appointments(doctor_id);
