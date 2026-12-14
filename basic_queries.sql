USE hospital_management;
-- List all registered patients.
SELECT * FROM patients;
-- Find patients from Delhi.
SELECT patient_name, phone FROM patients WHERE city='Delhi';
-- Upcoming/scheduled appointments.
SELECT * FROM appointments WHERE status='SCHEDULED' ORDER BY appointment_date;
-- Count patients by city.
SELECT city, COUNT(*) AS patient_count FROM patients GROUP BY city;
-- Doctors charging more than Rs. 600.
SELECT doctor_name, consultation_fee FROM doctors WHERE consultation_fee > 600;
