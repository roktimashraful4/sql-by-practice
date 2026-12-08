-- SBP-B03-C06-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q020 · Hard · Code · Three improvements in a row
-- model answer

WITH steps AS (
  SELECT member_id, workout_id, started_at, minutes,
         minutes > LAG(minutes) OVER (PARTITION BY member_id ORDER BY started_at) AS improved
  FROM workouts
),
runs AS (
  SELECT *,
         improved
           AND LAG(improved, 1) OVER (PARTITION BY member_id ORDER BY started_at)
           AND LAG(improved, 2) OVER (PARTITION BY member_id ORDER BY started_at)
           AS third_in_a_row
  FROM steps
)
SELECT member_id, workout_id, started_at::date AS day, minutes
FROM runs
WHERE third_in_a_row
ORDER BY member_id, started_at;
