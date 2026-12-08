-- SBP-B03-C11-Q014-T
-- SQL Interview Mastery (Book 03) · Chapter 11
-- Q014 · Hard · Debug · An UPDATE that touched everything
-- additional query in the answer

SELECT COUNT(*) AS pairs,
       COUNT(DISTINCT s.subscription_id) AS subscriptions
FROM subscriptions AS s, charges AS c
WHERE c.status = 'paid';
