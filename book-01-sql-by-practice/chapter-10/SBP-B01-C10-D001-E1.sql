-- SBP-B01-C10-D001-E1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective evidence: The $325 order

SELECT o.order_id,
       SUM(oi.quantity * oi.unit_price) AS line_value,
       SUM(p.amount)                    AS paid
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
WHERE o.order_id IN (1003, 1010)
GROUP BY o.order_id
ORDER BY o.order_id;
