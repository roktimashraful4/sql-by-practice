-- SBP-B01-C13-X001
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: order values above $150, as a named step

WITH order_values AS (
    SELECT order_id,
           SUM(quantity * unit_price) AS order_value
    FROM order_items
    GROUP BY order_id
)
SELECT order_id, order_value
FROM order_values
WHERE order_value > 150
ORDER BY order_value DESC, order_id;
