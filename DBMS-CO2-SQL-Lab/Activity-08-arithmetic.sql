/* Activity 8: Arithmetic operators in SQL statements
-- Objective: Perform calculations on fees, CGPAs, and scores.
*/
-- 1. Fee with additional 500 charge
SELECT ProgramName, Fee, Fee + 500 AS FeeWithAdminCharge FROM TrainingPrograms;

-- 2. Fee after 10% increase
SELECT ProgramName, Fee, Fee * 1.10 AS IncreasedFee FROM TrainingPrograms;

-- 3. Fee after 15% discount
SELECT ProgramName, Fee, Fee - (Fee * 0.15) AS DiscountedFee FROM TrainingPrograms;

-- 4. CGPA multiplied by 10
SELECT StudentName, CGPA, CGPA * 10 AS PercentageIndicator FROM Students;

-- 5. Difference between CGPA and 8.0
SELECT StudentName, CGPA, CGPA - 8.0 AS DifferenceFrom8 FROM Students;

-- 6. Registration score increased by 5 bonus marks
SELECT RegistrationID, Score, Score + 5 AS BonusScore FROM Registrations;

-- 7. Remaining fee after deducting 1000 advance
SELECT ProgramName, Fee, Fee - 1000 AS RemainingFee FROM TrainingPrograms;