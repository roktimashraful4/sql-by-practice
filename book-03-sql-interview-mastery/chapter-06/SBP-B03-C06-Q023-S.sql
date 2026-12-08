-- SBP-B03-C06-Q023-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q023 · Hard · Code · Each member's longest streak
-- model answer

WITH days AS (
  SELECT DISTINCT member_id, logged_in_at::date AS day
  FROM logins
),
streaks AS (
  SELECT member_id, MIN(day) AS first_day, MAX(day) AS last_day, COUNT(*) AS days
  FROM (SELECT member_id, day,
               day - ROW_NUMBER() OVER (PARTITION BY member_id ORDER BY day)::int AS streak_key
        FROM days) AS keyed
  GROUP BY member_id, streak_key
),
best AS (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY member_id ORDER BY days DESC, last_day DESC) AS rn
  FROM streaks
)
SELECT member_id, days AS longest_streak, first_day, last_day
FROM best
WHERE rn = 1
ORDER BY longest_streak DESC, member_id;
