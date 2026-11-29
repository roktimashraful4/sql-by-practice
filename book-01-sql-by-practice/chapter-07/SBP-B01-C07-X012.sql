-- SBP-B01-C07-X012
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: orders per month

SELECT date_trunc('month', ordered_at) AS month_start,
       COUNT(*)                        AS order_count
FROM orders
GROUP BY date_trunc('month', ordered_at)
ORDER BY month_start;
