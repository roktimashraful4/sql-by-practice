-- SBP-B03-C06-Q018-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q018 · Medium · Code · Longest break between workouts
-- model answer

WITH gaps AS (
  SELECT member_id,
         started_at::date
           - LAG(started_at::date) OVER (PARTITION BY member_id ORDER BY started_at)
           AS days_since_previous
  FROM workouts
)
SELECT member_id, COUNT(*) AS workouts,
       MAX(days_since_previous) AS longest_break
FROM gaps
GROUP BY member_id
ORDER BY longest_break DESC NULLS LAST, member_id;
