/* Activity 5: Transaction management – COMMIT
-- Objective: Permanently save a fee update using COMMIT.
*/
START TRANSACTION;

-- 1. Display existing fee
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 202;

-- 2. Increase programme fee by 500
UPDATE TrainingPrograms SET Fee = Fee + 500 WHERE ProgramID = 202;

-- 3. Verify updated fee
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 202;

-- 4. Execute COMMIT to permanently save
COMMIT;

-- 5. Verify fee remains saved after transaction ends
SELECT ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 202;