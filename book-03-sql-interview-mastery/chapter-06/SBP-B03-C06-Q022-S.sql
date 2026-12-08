-- SBP-B03-C06-Q022-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q022 · Hard · Code · Login streaks
-- model answer

WITH days AS (
  SELECT DISTINCT member_id, logged_in_at::date AS day
  FROM logins
),
keyed AS (
  SELECT member_id, day,
         day - ROW_NUMBER() OVER (PARTITION BY member_id ORDER BY day)::int AS streak_key
  FROM days
)
SELECT member_id, MIN(day) AS first_day, MAX(day) AS last_day, COUNT(*) AS days
FROM keyed
GROUP BY member_id, streak_key
HAVING COUNT(*) >= 3
ORDER BY member_id, first_day;
