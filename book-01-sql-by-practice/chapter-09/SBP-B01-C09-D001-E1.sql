-- SBP-B01-C09-D001-E1
-- SQL by Practice, Book 01 · Chapter 09
-- SQL Detective evidence: Nobody has ordered anything

SELECT c.name, o.order_id
FROM customers AS c
JOIN orders AS o
  ON o.order_id = c.customer_id;
