-- SBP-B03-C06-Q016-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q016 · Medium · Predict · NTILE and tied values
-- model answer

WITH q AS (
  SELECT minutes, NTILE(4) OVER (ORDER BY minutes) AS quartile
  FROM workouts
)
SELECT quartile, COUNT(*) AS workouts,
       MIN(minutes) AS shortest, MAX(minutes) AS longest,
       COUNT(*) FILTER (WHERE minutes = 30) AS thirty_minute
FROM q
GROUP BY quartile
ORDER BY quartile;
