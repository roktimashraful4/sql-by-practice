-- SBP-B03-C02-Q019-T
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q019 · Hard · Predict · Aggregates over no rows
-- additional query in the answer

SELECT activity, COUNT(*) AS n
FROM workouts
WHERE minutes > 500
GROUP BY activity;
