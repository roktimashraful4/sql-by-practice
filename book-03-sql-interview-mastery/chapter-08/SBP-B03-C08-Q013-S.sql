-- SBP-B03-C08-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 08
-- Q013 · Expert · Scenario · The dashboard got slow
-- model answer

SELECT logged_in_at::date AS day,
       COUNT(DISTINCT member_id) AS active_members
FROM logins
WHERE logged_in_at >= TIMESTAMPTZ '2026-03-08 00:00+00'
  AND logged_in_at <  TIMESTAMPTZ '2026-03-15 00:00+00'
GROUP BY 1
ORDER BY 1;
