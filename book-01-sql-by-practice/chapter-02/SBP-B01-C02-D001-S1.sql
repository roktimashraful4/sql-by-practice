-- SBP-B01-C02-D001-S1
-- SQL by Practice, Book 01 · Chapter 02
-- SQL Detective: The customer with too many orders

SELECT o.customer_id, c.email, o.order_id
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.name = 'Alice Chen'
ORDER BY o.customer_id, o.order_id;
