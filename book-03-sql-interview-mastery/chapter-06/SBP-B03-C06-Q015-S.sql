-- SBP-B03-C06-Q015-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q015 · Hard · Code · Running count of distinct members
-- model answer

WITH firsts AS (
  SELECT member_id, MIN(logged_in_at::date) AS first_day
  FROM logins
  GROUP BY member_id
),
days AS (
  SELECT DISTINCT logged_in_at::date AS day
  FROM logins
)
SELECT days.day,
       COUNT(firsts.member_id) AS new_members,
       SUM(COUNT(firsts.member_id)) OVER (ORDER BY days.day) AS members_so_far
FROM days
LEFT JOIN firsts ON firsts.first_day = days.day
GROUP BY days.day
ORDER BY days.day;
