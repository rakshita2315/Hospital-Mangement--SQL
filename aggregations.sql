USE hospital_management;
-- Appointments handled by each doctor.
SELECT d.doctor_name,COUNT(a.appointment_id) AS total_appointments
FROM doctors d LEFT JOIN appointments a ON d.doctor_id=a.doctor_id
GROUP BY d.doctor_id,d.doctor_name ORDER BY total_appointments DESC;
-- Doctors with more than one appointment.
SELECT d.doctor_name,COUNT(*) AS total_appointments
FROM doctors d JOIN appointments a ON d.doctor_id=a.doctor_id
GROUP BY d.doctor_id,d.doctor_name HAVING COUNT(*)>1;
-- Revenue collected from paid bills.
SELECT SUM(consultation_amount+other_charges) AS collected_revenue
FROM bills WHERE payment_status='PAID';
-- Billing totals by payment status.
SELECT payment_status,COUNT(*) AS bill_count,
SUM(consultation_amount+other_charges) AS bill_value
FROM bills GROUP BY payment_status;
