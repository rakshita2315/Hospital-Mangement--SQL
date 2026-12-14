USE hospital_management;
CREATE OR REPLACE VIEW patient_visit_history AS
SELECT p.patient_id,p.patient_name,a.appointment_id,a.appointment_date,
d.doctor_name,a.status,m.diagnosis
FROM patients p
JOIN appointments a ON p.patient_id=a.patient_id
JOIN doctors d ON a.doctor_id=d.doctor_id
LEFT JOIN medical_records m ON a.appointment_id=m.appointment_id;
SELECT * FROM patient_visit_history;
