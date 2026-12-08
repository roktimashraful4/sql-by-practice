-- SBP-B03-C11-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q009 · Medium · Debug · Ava paid twelve dollars?
-- model answer

SELECT s.member_id, COUNT(*) AS paid_charges, SUM(c.amount) AS total_paid
FROM charges AS c
JOIN subscriptions AS s ON s.subscription_id = c.subscription_id
WHERE c.status = 'paid' AND s.member_id = 301
GROUP BY s.member_id;
