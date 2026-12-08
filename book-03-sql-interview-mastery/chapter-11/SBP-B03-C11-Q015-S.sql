-- SBP-B03-C11-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q015 · Hard · Debug · No long workouts at all
-- model answer

SELECT CASE WHEN minutes >= 60 THEN 'long'
            WHEN minutes >= 30 THEN 'medium'
            ELSE 'short' END AS bucket,
       COUNT(*) AS workouts
FROM workouts
GROUP BY 1
ORDER BY MIN(minutes) DESC;
