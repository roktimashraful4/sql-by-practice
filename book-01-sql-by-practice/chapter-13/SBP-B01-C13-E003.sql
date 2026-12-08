-- SBP-B01-C13-E003
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Line totals step

WITH line_totals AS (
    SELECT order_id, SUM(quantity * unit_price) AS line_value
    FROM order_items
    GROUP BY order_id
)
SELECT o.order_id, c.name, lt.line_value
FROM orders AS o
JOIN customers   AS c  ON c.customer_id = o.customer_id
JOIN line_totals AS lt ON lt.order_id   = o.order_id
ORDER BY o.order_id;
