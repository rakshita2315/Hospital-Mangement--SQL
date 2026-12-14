USE hospital_management;
-- Audit changes to appointment status.
CREATE TABLE appointment_status_audit (
 audit_id INT AUTO_INCREMENT PRIMARY KEY,
 appointment_id INT NOT NULL,
 old_status VARCHAR(20) NOT NULL,
 new_status VARCHAR(20) NOT NULL,
 changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER //
CREATE TRIGGER trg_appointment_status_audit
AFTER UPDATE ON appointments
FOR EACH ROW
BEGIN
 IF OLD.status <> NEW.status THEN
  INSERT INTO appointment_status_audit(appointment_id,old_status,new_status)
  VALUES(OLD.appointment_id,OLD.status,NEW.status);
 END IF;
END //
DELIMITER ;
-- Test: UPDATE appointments SET status='COMPLETED' WHERE appointment_id=6;
-- Then inspect: SELECT * FROM appointment_status_audit;
