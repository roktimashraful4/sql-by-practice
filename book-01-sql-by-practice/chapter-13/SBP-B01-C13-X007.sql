-- SBP-B01-C13-X007
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: each order beside its customer's total

WITH order_values AS (
    SELECT o.customer_id, o.order_id,
           SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.customer_id, o.order_id
)
SELECT customer_id,
       order_id,
       order_value,
       SUM(order_value) OVER (PARTITION BY customer_id) AS customer_total
FROM order_values
ORDER BY customer_id, order_id;
