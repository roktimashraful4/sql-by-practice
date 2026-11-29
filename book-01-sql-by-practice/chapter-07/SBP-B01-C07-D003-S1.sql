-- SBP-B01-C07-D003-S1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective: The customer with four orders

SELECT o.customer_id, c.name, COUNT(*) AS order_count
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
GROUP BY o.customer_id, c.name
ORDER BY order_count DESC, o.customer_id;
