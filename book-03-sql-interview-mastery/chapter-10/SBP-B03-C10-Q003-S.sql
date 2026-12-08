-- SBP-B03-C10-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q003 · Hard · Scenario · Who counts as a power user
-- model answer

WITH per_member AS (
  SELECT member_id, COUNT(DISTINCT started_at::date) AS active_days
  FROM workouts
  GROUP BY member_id
)
SELECT active_days, COUNT(*) AS members
FROM per_member
GROUP BY active_days
ORDER BY active_days DESC;
