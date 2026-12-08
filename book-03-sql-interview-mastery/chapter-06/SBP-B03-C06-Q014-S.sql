-- SBP-B03-C06-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q014 · Hard · Code · A three-day moving average with gaps
-- model answer

WITH days AS (
  SELECT d::date AS day
  FROM generate_series(DATE '2026-03-01', DATE '2026-03-10', INTERVAL '1 day') AS d
),
daily AS (
  SELECT started_at::date AS day, SUM(minutes) AS minutes
  FROM workouts
  WHERE member_id = 301
  GROUP BY 1
)
SELECT days.day, COALESCE(daily.minutes, 0) AS minutes,
       CASE WHEN COUNT(*) OVER w = 3
            THEN ROUND(AVG(COALESCE(daily.minutes, 0)) OVER w, 1)
       END AS avg_3_days
FROM days
LEFT JOIN daily ON daily.day = days.day
WINDOW w AS (ORDER BY days.day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW)
ORDER BY days.day;
