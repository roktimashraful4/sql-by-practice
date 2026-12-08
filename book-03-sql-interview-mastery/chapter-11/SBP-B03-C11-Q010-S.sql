-- SBP-B03-C11-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q010 · Medium · Debug · An empty report
-- model answer

SELECT s.plan, COUNT(*) AS paid_charges, SUM(c.amount) AS paid
FROM charges AS c
JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
WHERE c.status = 'paid'
GROUP BY s.plan
ORDER BY s.plan;
