-- SBP-B01-C02-D002-E1
-- SQL by Practice, Book 01 · Chapter 02
-- SQL Detective evidence: Which order is the order?

SELECT order_id, customer_id, ordered_at, status
FROM orders
WHERE customer_id = 3
ORDER BY order_id;
