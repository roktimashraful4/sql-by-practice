-- SBP-B03-C05-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q005 · Easy · Code · Name a step with a CTE
-- model answer

WITH march_signups AS (
    SELECT member_id
    FROM members
    WHERE signed_up_at >= '2026-03-01'
      AND signed_up_at < '2026-04-01'
)
SELECT COUNT(*) AS signups,
       COUNT(*) FILTER (WHERE EXISTS (SELECT 1
                                      FROM subscriptions AS s
                                      WHERE s.member_id = ms.member_id)) AS subscribed
FROM march_signups AS ms;
