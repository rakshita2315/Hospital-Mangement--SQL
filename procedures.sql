USE hospital_management;
DELIMITER //
CREATE PROCEDURE GetPatientAppointments(IN p_patient_id INT)
BEGIN
 SELECT a.appointment_id,a.appointment_date,a.status,d.doctor_name,d.specialization
 FROM appointments a JOIN doctors d ON a.doctor_id=d.doctor_id
 WHERE a.patient_id=p_patient_id ORDER BY a.appointment_date DESC;
END //
DELIMITER ;
-- Example: CALL GetPatientAppointments(1);
