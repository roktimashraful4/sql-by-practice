-- SBP-B03-C11-Q017-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q017 · Expert · Debug · An MRR of 714
-- model answer

WITH active AS (
  SELECT DISTINCT ON (member_id)
         member_id, plan, price
  FROM subscriptions
  WHERE started_on <= DATE '2026-03-12'
    AND (ended_on IS NULL OR ended_on > DATE '2026-03-12')
  ORDER BY member_id, started_on DESC
)
SELECT COUNT(*) AS paying_members,
       ROUND(SUM(CASE plan WHEN 'annual' THEN price / 12 ELSE price END), 2) AS mrr
FROM active;
