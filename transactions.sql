USE hospital_management;
-- Demonstrate a transaction by temporarily changing a bill's payment status.
START TRANSACTION;
UPDATE bills SET payment_status='PAID'
WHERE bill_id=5 AND payment_status='PENDING';
SELECT * FROM bills WHERE bill_id=5;
ROLLBACK;
-- Use COMMIT instead of ROLLBACK only when you intend to save the change.
