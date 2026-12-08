-- SBP-B01-C13-E001
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: A first CTE

WITH order_values AS (
    SELECT order_id, SUM(quantity * unit_price) AS order_value
    FROM order_items
    GROUP BY order_id
)
SELECT order_id, order_value
FROM order_values
WHERE order_value >= 120
ORDER BY order_id;
