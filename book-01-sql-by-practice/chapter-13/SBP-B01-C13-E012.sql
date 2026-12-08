-- SBP-B01-C13-E012
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Share of the customer's total

WITH order_values AS (
    SELECT o.customer_id, o.order_id,
           SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.customer_id, o.order_id
)
SELECT customer_id, order_id, order_value,
       SUM(order_value) OVER (PARTITION BY customer_id) AS customer_total,
       ROUND(100.0 * order_value
             / SUM(order_value) OVER (PARTITION BY customer_id), 1)
         AS share_pct
FROM order_values
ORDER BY customer_id, order_id;
