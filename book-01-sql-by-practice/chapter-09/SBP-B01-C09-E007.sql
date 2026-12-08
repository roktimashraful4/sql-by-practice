-- SBP-B01-C09-E007
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Customers who never ordered

SELECT c.customer_id, c.name
FROM customers AS c
LEFT JOIN orders AS o
  ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id;
