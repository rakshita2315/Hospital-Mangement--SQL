USE hospital_management;
-- Patients who have booked more than one appointment.
SELECT patient_id,patient_name FROM patients
WHERE patient_id IN (
 SELECT patient_id FROM appointments GROUP BY patient_id HAVING COUNT(*)>1
);
-- Doctors charging above the average consultation fee.
SELECT doctor_name,consultation_fee FROM doctors
WHERE consultation_fee>(SELECT AVG(consultation_fee) FROM doctors);
-- Patients who have at least one completed appointment.
SELECT patient_id,patient_name FROM patients p
WHERE EXISTS (SELECT 1 FROM appointments a
 WHERE a.patient_id=p.patient_id AND a.status='COMPLETED');
