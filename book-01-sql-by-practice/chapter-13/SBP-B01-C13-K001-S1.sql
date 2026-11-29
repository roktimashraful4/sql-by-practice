-- SBP-B01-C13-K001-S1
-- SQL by Practice, Book 01 · Chapter 13
-- case solution: Customer segmentation

WITH customer_values AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS line_value
    FROM orders AS o
    JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.status <> 'canceled'
    GROUP BY o.customer_id
),
all_customers AS (
    SELECT c.customer_id, c.name,
           COALESCE(cv.line_value, 0.00) AS line_value,
           cv.customer_id IS NULL        AS no_purchases
    FROM customers AS c
    LEFT JOIN customer_values AS cv ON cv.customer_id = c.customer_id
)
SELECT customer_id,
       name,
       line_value,
       RANK() OVER (ORDER BY line_value DESC) AS value_rank,
       CASE
           WHEN no_purchases       THEN 'none'
           WHEN line_value >= 300  THEN 'high'
           WHEN line_value >= 100  THEN 'medium'
           ELSE 'low'
       END AS segment
FROM all_customers
ORDER BY value_rank, customer_id;
