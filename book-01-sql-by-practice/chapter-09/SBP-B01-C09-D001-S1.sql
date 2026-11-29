-- SBP-B01-C09-D001-S1
-- SQL by Practice, Book 01 · Chapter 09
-- SQL Detective: Nobody has ordered anything

SELECT c.name, o.order_id
FROM customers AS c
JOIN orders AS o
  ON o.customer_id = c.customer_id
ORDER BY o.order_id;
