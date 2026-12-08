-- SBP-B03-C02-Q026-T
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q026 · Medium · Predict · AND before OR
-- additional query in the answer

SELECT COUNT(*) AS as_intended
FROM workouts
WHERE activity IN ('run', 'ride')
  AND minutes > 60;
