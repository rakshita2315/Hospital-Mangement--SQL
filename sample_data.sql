USE hospital_management;

INSERT INTO departments(department_name) VALUES
('Cardiology'),('Orthopedics'),('Dermatology'),('General Medicine');

INSERT INTO doctors(doctor_name,specialization,department_id,consultation_fee) VALUES
('Dr. Aditi Sharma','Cardiologist',1,800),
('Dr. Rahul Verma','Orthopedic Surgeon',2,700),
('Dr. Neha Rao','Dermatologist',3,600),
('Dr. Arjun Mehta','General Physician',4,500),
('Dr. Priya Nair','Cardiologist',1,900);

INSERT INTO patients(patient_name,date_of_birth,gender,phone,city,registered_on) VALUES
('Riya Singh','1998-04-12','F','9000000001','Delhi','2025-01-02'),
('Aman Kumar','1985-09-20','M','9000000002','Mumbai','2025-01-04'),
('Sara Khan','2001-02-15','F','9000000003','Pune','2025-01-08'),
('Vikram Das','1976-11-03','M','9000000004','Kolkata','2025-01-12'),
('Meera Iyer','1992-06-25','F','9000000005','Bengaluru','2025-01-15'),
('Kabir Patel','2003-08-09','M','9000000006','Hyderabad','2025-01-18'),
('Ananya Roy','1989-12-30','F','9000000007','Delhi','2025-01-20'),
('Dev Malhotra','1968-03-17','M','9000000008','Mumbai','2025-01-25');

INSERT INTO appointments(patient_id,doctor_id,appointment_date,reason,status) VALUES
(1,1,'2025-02-01 09:00:00','Routine heart checkup','COMPLETED'),
(2,2,'2025-02-02 10:00:00','Knee pain','COMPLETED'),
(3,3,'2025-02-03 11:00:00','Skin irritation','COMPLETED'),
(4,4,'2025-02-04 12:00:00','Fever','COMPLETED'),
(5,1,'2025-02-05 09:30:00','Chest discomfort','COMPLETED'),
(1,4,'2025-02-10 14:00:00','Follow-up consultation','SCHEDULED'),
(6,2,'2025-02-11 10:30:00','Shoulder pain','CANCELLED'),
(7,3,'2025-02-12 15:00:00','Acne consultation','COMPLETED'),
(8,1,'2025-02-13 09:00:00','Blood pressure review','COMPLETED'),
(2,4,'2025-02-15 11:30:00','General checkup','COMPLETED');

INSERT INTO medical_records(appointment_id,diagnosis,notes,recorded_on) VALUES
(1,'Routine assessment','No urgent concerns reported','2025-02-01'),
(2,'Joint inflammation','Follow-up advised','2025-02-02'),
(3,'Contact dermatitis','Avoid identified irritant','2025-02-03'),
(4,'Viral fever','Rest and hydration advised','2025-02-04'),
(5,'Needs further evaluation','Diagnostic tests recommended','2025-02-05'),
(8,'Mild acne','Skincare follow-up advised','2025-02-12'),
(9,'Elevated blood pressure','Monitor readings','2025-02-13'),
(10,'General assessment','Routine advice provided','2025-02-15');

INSERT INTO prescriptions(record_id,medicine_name,dosage,duration_days) VALUES
(1,'Example Medicine A','As directed by clinician',5),
(2,'Example Medicine B','As directed by clinician',7),
(3,'Example Medicine C','As directed by clinician',5),
(4,'Example Medicine D','As directed by clinician',3),
(6,'Example Medicine E','As directed by clinician',14);

INSERT INTO bills(appointment_id,bill_date,consultation_amount,other_charges,payment_status) VALUES
(1,'2025-02-01',800,200,'PAID'),
(2,'2025-02-02',700,150,'PAID'),
(3,'2025-02-03',600,100,'PAID'),
(4,'2025-02-04',500,50,'PAID'),
(5,'2025-02-05',800,500,'PENDING'),
(8,'2025-02-12',600,0,'PAID'),
(9,'2025-02-13',800,100,'PAID'),
(10,'2025-02-15',500,0,'PENDING');
