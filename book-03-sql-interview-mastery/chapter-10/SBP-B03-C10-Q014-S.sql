-- SBP-B03-C10-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q014 · Hard · Code · Paying members on each day
-- model answer

WITH days AS (
  SELECT d::date AS day
  FROM generate_series(DATE '2026-03-01', DATE '2026-03-31', INTERVAL '1 day') AS d
)
SELECT days.day,
       COUNT(DISTINCT s.member_id) AS paying_members,
       COUNT(s.subscription_id) AS subscriptions
FROM days
LEFT JOIN subscriptions AS s
       ON s.started_on <= days.day
      AND (s.ended_on IS NULL OR days.day < s.ended_on)
GROUP BY days.day
ORDER BY days.day;
