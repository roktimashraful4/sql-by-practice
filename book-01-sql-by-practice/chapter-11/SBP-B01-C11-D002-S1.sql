-- SBP-B01-C11-D002-S1
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective: The query that wanted one order

SELECT c.name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
ORDER BY c.customer_id, o.order_id;
