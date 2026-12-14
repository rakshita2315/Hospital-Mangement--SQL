USE hospital_management;
-- CTE: appointment count by doctor.
WITH doctor_stats AS (
 SELECT doctor_id,COUNT(*) AS total_appointments
 FROM appointments GROUP BY doctor_id
)
SELECT d.doctor_name,COALESCE(s.total_appointments,0) AS total_appointments
FROM doctors d LEFT JOIN doctor_stats s ON d.doctor_id=s.doctor_id;
-- Rank doctors by number of appointments.
WITH doctor_stats AS (
 SELECT d.doctor_id,d.doctor_name,COUNT(a.appointment_id) AS total_appointments
 FROM doctors d LEFT JOIN appointments a ON d.doctor_id=a.doctor_id
 GROUP BY d.doctor_id,d.doctor_name
)
SELECT doctor_name,total_appointments,
DENSE_RANK() OVER(ORDER BY total_appointments DESC) AS appointment_rank
FROM doctor_stats;
-- Number appointments chronologically for each patient.
SELECT patient_id,appointment_id,appointment_date,
ROW_NUMBER() OVER(PARTITION BY patient_id ORDER BY appointment_date) AS visit_number
FROM appointments;
