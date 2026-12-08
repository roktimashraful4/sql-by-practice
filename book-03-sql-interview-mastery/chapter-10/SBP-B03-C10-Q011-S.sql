-- SBP-B03-C10-Q011-S
-- SQL Interview Mastery (Book 03) · Chapter 10
-- Q011 · Medium · Code · Refund rate
-- model answer

SELECT COUNT(*) FILTER (WHERE status = 'paid') AS paid_charges,
       COUNT(*) FILTER (WHERE status = 'refunded') AS refunds,
       SUM(amount) FILTER (WHERE status = 'paid') AS paid_amount,
       SUM(amount) FILTER (WHERE status = 'refunded') AS refunded_amount,
       ROUND(100 * SUM(amount) FILTER (WHERE status = 'refunded')
                 / SUM(amount) FILTER (WHERE status = 'paid'), 2) AS refund_pct_of_amount
FROM charges;
