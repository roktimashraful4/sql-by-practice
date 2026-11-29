-- SBP-B01-C09-X010
-- SQL by Practice, Book 01 · Chapter 09
-- worked example: customers and their orders

SELECT c.customer_id, c.name, o.order_id, o.status
FROM customers AS c
LEFT JOIN orders AS o
  ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
