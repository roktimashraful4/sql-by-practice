-- SBP-B01-C04-X003
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: delivered orders

SELECT order_id, customer_id, status
FROM orders
WHERE status = 'delivered';
