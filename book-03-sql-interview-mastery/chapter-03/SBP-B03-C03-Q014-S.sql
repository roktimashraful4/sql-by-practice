-- SBP-B03-C03-Q014-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q014 · Medium · Code · Members with an active subscription on a date
-- model answer

SELECT COUNT(*) AS active_subscriptions,
       COUNT(DISTINCT member_id) AS active_members
FROM subscriptions
WHERE started_on <= DATE '2026-03-10'
  AND (ended_on IS NULL OR ended_on > DATE '2026-03-10');
