-- SBP-B01-C08-E008
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Canceled orders per month

SELECT date_trunc('month', ordered_at) AS month_start,
       COUNT(*) AS orders,
       SUM(CASE WHEN status = 'canceled' THEN 1 ELSE 0 END)
           AS canceled_orders
FROM orders
GROUP BY date_trunc('month', ordered_at)
ORDER BY month_start;
