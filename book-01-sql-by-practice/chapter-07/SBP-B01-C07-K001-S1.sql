-- SBP-B01-C07-K001-S1
-- SQL by Practice, Book 01 · Chapter 07
-- case solution: Weekly sales

SELECT date_trunc('week', paid_at) AS week_start,
       COUNT(*)                    AS payments,
       SUM(amount)                 AS collected
FROM payments
WHERE status = 'succeeded'
GROUP BY date_trunc('week', paid_at)
ORDER BY week_start;
