USE hospital_management;
-- Appointment schedule with patient and doctor names.
SELECT a.appointment_id,p.patient_name,d.doctor_name,a.appointment_date,a.status
FROM appointments a
JOIN patients p ON a.patient_id=p.patient_id
JOIN doctors d ON a.doctor_id=d.doctor_id;
-- Doctors and their departments.
SELECT d.doctor_name,d.specialization,dep.department_name
FROM doctors d JOIN departments dep ON d.department_id=dep.department_id;
-- Patient diagnoses.
SELECT p.patient_name,m.diagnosis,m.recorded_on
FROM medical_records m
JOIN appointments a ON m.appointment_id=a.appointment_id
JOIN patients p ON a.patient_id=p.patient_id;
-- Include doctors with no appointments.
SELECT d.doctor_name,COUNT(a.appointment_id) AS appointment_count
FROM doctors d LEFT JOIN appointments a ON d.doctor_id=a.doctor_id
GROUP BY d.doctor_id,d.doctor_name;
