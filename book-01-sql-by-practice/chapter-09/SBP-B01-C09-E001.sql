-- SBP-B01-C09-E001
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Orders with customer names

SELECT o.order_id, c.name
FROM orders AS o
JOIN customers AS c
  ON c.customer_id = o.customer_id
ORDER BY o.order_id;
