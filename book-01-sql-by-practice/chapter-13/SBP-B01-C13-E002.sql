-- SBP-B01-C13-E002
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Two steps

WITH order_values AS (
    SELECT order_id, SUM(quantity * unit_price) AS order_value
    FROM order_items
    GROUP BY order_id
),
customer_values AS (
    SELECT o.customer_id, SUM(ov.order_value) AS customer_value
    FROM order_values AS ov
    JOIN orders AS o ON o.order_id = ov.order_id
    GROUP BY o.customer_id
)
SELECT customer_id, customer_value
FROM customer_values
WHERE customer_value > 300
ORDER BY customer_id;
