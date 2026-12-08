-- SBP-B03-C03-Q033-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q033 · Hard · Code · Charges outside their subscription's dates
-- model answer

SELECT c.charge_id, c.subscription_id, c.status, c.charged_at,
       s.started_on, s.ended_on
FROM charges AS c
JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
WHERE c.charged_at < s.started_on
   OR (s.ended_on IS NOT NULL AND c.charged_at >= s.ended_on)
ORDER BY c.charge_id;
