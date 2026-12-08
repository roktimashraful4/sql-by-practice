-- SBP-B03-C10-Q013-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q013 · Hard · Code · Recovering failed payments
-- model answer

SELECT f.subscription_id,
       f.charged_at::date AS failed_on,
       (SELECT MIN(p.charged_at)::date
        FROM charges AS p
        WHERE p.subscription_id = f.subscription_id
          AND p.status = 'paid'
          AND p.charged_at > f.charged_at) AS recovered_on
FROM charges AS f
WHERE f.status = 'failed'
ORDER BY f.charged_at;
