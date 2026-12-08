-- SBP-B03-C02-Q019-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q019 · Hard · Predict · Aggregates over no rows
-- model answer

SELECT COUNT(*) AS n,
       SUM(minutes) AS total_minutes,
       AVG(minutes) AS avg_minutes
FROM workouts
WHERE minutes > 500;
