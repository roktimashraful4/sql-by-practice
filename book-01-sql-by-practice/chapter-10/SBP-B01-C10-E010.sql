-- SBP-B01-C10-E010
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Line value per customer

SELECT c.customer_id, c.name,
       SUM(oi.quantity * oi.unit_price) AS line_value
FROM customers AS c
JOIN orders      AS o  ON o.customer_id = c.customer_id
JOIN order_items AS oi ON oi.order_id   = o.order_id
WHERE o.status <> 'canceled'
GROUP BY c.customer_id, c.name
ORDER BY line_value DESC, c.customer_id;
