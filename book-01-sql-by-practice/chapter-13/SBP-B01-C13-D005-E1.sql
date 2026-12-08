-- SBP-B01-C13-D005-E1
-- SQL by Practice, Book 01 · Chapter 13
-- SQL Detective evidence: The tidy CTE that fanned out

WITH customer_values AS (
    SELECT o.customer_id,
           SUM(oi.quantity * oi.unit_price) AS customer_value
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    GROUP BY o.customer_id
)
SELECT SUM(cv.customer_value) AS summed_values
FROM customer_values AS cv
JOIN orders AS o       ON o.customer_id = cv.customer_id
JOIN order_items AS oi ON oi.order_id   = o.order_id;
