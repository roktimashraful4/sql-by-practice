-- SBP-B03-C02-Q026-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q026 · Medium · Predict · AND before OR
-- model answer

SELECT COUNT(*) AS as_written
FROM workouts
WHERE activity = 'run' OR activity = 'ride' AND minutes > 60;
