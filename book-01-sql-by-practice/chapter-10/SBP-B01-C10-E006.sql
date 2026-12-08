-- SBP-B01-C10-E006
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Order value with the customer

SELECT o.order_id, c.name,
       SUM(oi.quantity * oi.unit_price) AS line_value
FROM orders AS o
JOIN customers   AS c  ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id   = o.order_id
GROUP BY o.order_id, c.name
ORDER BY o.order_id;
