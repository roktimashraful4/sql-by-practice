-- SBP-B01-C07-D003-E1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective evidence: The customer with four orders

SELECT c.name, COUNT(*) AS order_count
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY order_count DESC, c.name;
