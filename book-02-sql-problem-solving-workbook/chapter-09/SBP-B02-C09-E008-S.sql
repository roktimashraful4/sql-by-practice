-- SBP-B02-C09-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E008 · Medium · Who came back
-- solution

SELECT customer_id,
       COUNT(*) AS orders,
       MIN(ordered_at)::date AS first_order,
       MAX(ordered_at)::date AS last_order,
       ROUND((MAX(ordered_at)::date
              - MIN(ordered_at)::date)::numeric / (COUNT(*) - 1), 1)
           AS avg_days_between
FROM orders
WHERE status <> 'canceled'
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY orders DESC, customer_id;
