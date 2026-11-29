-- SBP-B01-C16-X002
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: stage 2: order metrics by month

WITH qualifying_orders AS (
    SELECT order_id, customer_id,
           date_trunc('month', ordered_at) AS month_start
    FROM orders
    WHERE status <> 'canceled'
      AND ordered_at >= '2026-01-01 00:00:00+00'
      AND ordered_at <  '2026-04-01 00:00:00+00'
),
line_values AS (
    SELECT order_id, SUM(quantity * unit_price) AS line_value
    FROM order_items
    GROUP BY order_id
)
SELECT q.month_start,
       COUNT(*)                     AS orders,
       COUNT(DISTINCT q.customer_id) AS ordering_customers,
       SUM(lv.line_value)           AS gross_order_value
FROM qualifying_orders AS q
JOIN line_values AS lv ON lv.order_id = q.order_id
GROUP BY q.month_start
ORDER BY q.month_start;
