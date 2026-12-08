-- SBP-B03-C04-Q021-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q021 · Hard · Code · Monthly recurring revenue on a date
-- model answer

SELECT COUNT(*) AS active_subscriptions,
       ROUND(SUM(CASE plan WHEN 'monthly' THEN price
                           ELSE price / 12 END), 2) AS mrr
FROM subscriptions
WHERE started_on <= DATE '2026-03-31'
  AND (ended_on IS NULL OR ended_on > DATE '2026-03-31');
