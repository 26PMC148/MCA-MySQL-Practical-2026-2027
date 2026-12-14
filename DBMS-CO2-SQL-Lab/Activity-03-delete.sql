/* Activity 3: Deleting records
-- Objective: Remove withdrawn registrations and observe referential integrity.
*/
set sql_safe_updates =0;
-- 1. Delete a registration using its RegistrationID
DELETE FROM Registrations WHERE RegistrationID = 304;

-- 2. Delete all cancelled registrations
DELETE FROM Registrations WHERE Status = 'Cancelled';

-- 3. Delete registrations belonging to a particular training programme
DELETE FROM Registrations WHERE ProgramID = 204;

-- 4. Verify deletions
SELECT * FROM Registrations;

-- 5. Attempt to delete a student who has an associated registration
-- Note: This will fail with a Foreign Key Constraint error if ON DELETE CASCADE is not set.
DELETE FROM Students WHERE StudentID = 101;