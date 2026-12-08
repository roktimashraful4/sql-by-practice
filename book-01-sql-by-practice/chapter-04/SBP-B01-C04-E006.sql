-- SBP-B01-C04-E006
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Everything except canceled

SELECT order_id, status
FROM orders
WHERE status <> 'canceled';
