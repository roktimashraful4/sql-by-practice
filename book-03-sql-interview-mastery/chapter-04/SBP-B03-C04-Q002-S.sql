-- SBP-B03-C04-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q002 · Easy · Predict · Average calories with missing values
-- model answer

SELECT ROUND(AVG(calories), 2) AS avg_known,
       ROUND(AVG(COALESCE(calories, 0)), 2) AS avg_missing_as_zero,
       SUM(calories) / COUNT(*) AS integer_division
FROM workouts;
