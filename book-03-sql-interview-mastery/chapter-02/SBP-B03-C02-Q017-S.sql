-- SBP-B03-C02-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q017 · Medium · Predict · CASE without ELSE
-- model answer

SELECT CASE WHEN minutes >= 60 THEN 'long'
            WHEN minutes >= 30 THEN 'medium'
       END AS bucket,
       COUNT(*) AS workouts
FROM workouts
GROUP BY 1
ORDER BY 1;
