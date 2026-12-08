-- SBP-B03-C04-Q009-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q009 · Medium · Code · Charges by outcome, one row per month
-- model answer

SELECT date_trunc('month', charged_at)::date AS month,
       COUNT(*) FILTER (WHERE status = 'paid') AS paid,
       COUNT(*) FILTER (WHERE status = 'failed') AS failed,
       COUNT(*) FILTER (WHERE status = 'refunded') AS refunded
FROM charges
GROUP BY 1
ORDER BY 1;
