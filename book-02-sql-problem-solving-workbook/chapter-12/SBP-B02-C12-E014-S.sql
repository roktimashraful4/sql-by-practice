-- SBP-B02-C12-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E014 · Expert · What each customer is worth
-- solution

WITH ord AS (
    SELECT customer_id, COUNT(*) AS orders,
           MIN(ordered_at)::date AS first_order,
           MAX(ordered_at)::date AS last_order
    FROM orders WHERE status <> 'canceled' GROUP BY customer_id
),
pay AS (
    SELECT o.customer_id, SUM(p.amount) AS paid
    FROM payments AS p JOIN orders AS o ON o.order_id = p.order_id
    WHERE p.status = 'succeeded' GROUP BY o.customer_id
),
ref AS (
    SELECT o.customer_id, SUM(r.amount) AS refunded
    FROM refunds AS r
    JOIN payments AS p ON p.payment_id = r.payment_id
    JOIN orders   AS o ON o.order_id = p.order_id
    WHERE r.status = 'succeeded' GROUP BY o.customer_id
)
SELECT c.customer_id, c.name,
       COALESCE(o.orders, 0) AS orders,
       COALESCE(p.paid, 0) AS paid,
       COALESCE(r.refunded, 0) AS refunded,
       COALESCE(p.paid, 0) - COALESCE(r.refunded, 0) AS net,
       o.first_order, o.last_order
FROM customers AS c
LEFT JOIN ord AS o ON o.customer_id = c.customer_id
LEFT JOIN pay AS p ON p.customer_id = c.customer_id
LEFT JOIN ref AS r ON r.customer_id = c.customer_id
ORDER BY net DESC, c.customer_id;
