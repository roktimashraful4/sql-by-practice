-- SBP-B03-C06-Q014-X
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q014 · Hard · Code · A three-day moving average with gaps
-- the wrong answer the text discusses

WITH daily AS (
  SELECT started_at::date AS day, SUM(minutes) AS minutes
  FROM workouts
  WHERE member_id = 301
  GROUP BY 1
)
SELECT day, minutes,
       ROUND(AVG(minutes) OVER (ORDER BY day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 1)
         AS avg_last_3_rows
FROM daily
ORDER BY day;
