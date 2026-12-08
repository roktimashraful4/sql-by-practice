-- SBP-B01-C04-E005
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Shipped or delivered

SELECT order_id, status
FROM orders
WHERE status IN ('shipped', 'delivered');
