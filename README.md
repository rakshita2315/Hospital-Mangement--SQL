# Hospital Management & Patient Records System

A MySQL portfolio project that models hospital departments, doctors, patients, appointments, medical records, prescriptions and bills. It demonstrates practical SQL querying and relational database design.

## Technology
- MySQL 8.0+
- MySQL Workbench

## Database tables
- `departments`: hospital departments.
- `doctors`: doctor profiles and consultation fees.
- `patients`: patient registration details.
- `appointments`: patient-doctor appointments and status.
- `medical_records`: diagnoses and clinical notes.
- `prescriptions`: medicine and dosage instructions.
- `bills`: consultation charges and payment status.
- `appointment_status_audit`: appointment status change history.

## Setup
Execute scripts in this order:
1. `database/schema.sql`
2. `data/sample_data.sql`
3. SQL files inside `queries/`
4. `advanced/views.sql`
5. `advanced/procedures.sql`
6. `advanced/triggers.sql`
7. `advanced/transactions.sql`

Run each script in MySQL Workbench. The trigger is created after sample data so that its audit table is ready for future appointment status updates.

## Example business questions
- Which doctors handle the most appointments?
- Which patients have multiple visits?
- What diagnoses are recorded for completed appointments?
- How much revenue has been collected from paid bills?
- Which bills are still pending?
- What is each patient's visit history?

## SQL skills demonstrated
DDL, DML, primary and foreign keys, constraints, joins, aggregate functions, GROUP BY, HAVING, subqueries, EXISTS, CTEs, window functions, views, stored procedures, triggers, indexes and transactions.

## Important note
All sample records and prescription names are fictional and for SQL learning only. This project is not a clinical system and must not be used to make medical decisions or store real patient information.
