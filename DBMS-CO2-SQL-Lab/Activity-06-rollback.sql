/* Activity 6: Transaction management – ROLLBACK
-- Objective: Undo an accidental update using ROLLBACK.
*/
use placement_management;
START TRANSACTION;

-- 1. Display current fee
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 203;

-- 2. Update fee to an incorrect amount
UPDATE TrainingPrograms SET Fee = 99999.00 WHERE ProgramID = 203;

-- 3. Display modified fee
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 203;

-- 4. Execute ROLLBACK to undo change
ROLLBACK;

-- 5. Verify original value is restored
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 203;

-- 6. Perform valid update and COMMIT
START TRANSACTION;
UPDATE TrainingPrograms SET Fee = 3000.00 WHERE ProgramID = 203;
COMMIT;

SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 203;