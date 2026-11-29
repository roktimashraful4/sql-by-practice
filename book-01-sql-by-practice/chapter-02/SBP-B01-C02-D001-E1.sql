-- SBP-B01-C02-D001-E1
-- SQL by Practice, Book 01 · Chapter 02
-- SQL Detective evidence: The customer with too many orders

SELECT c.name, o.order_id, o.ordered_at
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
WHERE c.name = 'Alice Chen'
ORDER BY o.order_id;
