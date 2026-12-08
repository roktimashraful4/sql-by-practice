-- SBP-B01-C13-D005-S1
-- SQL by Practice, Book 01 · Chapter 13
-- SQL Detective: The tidy CTE that fanned out

WITH customer_values AS (
    SELECT o.customer_id,
           SUM(oi.quantity * oi.unit_price) AS customer_value
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.customer_id
)
SELECT SUM(customer_value) AS total_value
FROM customer_values;
