-- SBP-B01-C07-X002
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: how many orders were delivered

SELECT COUNT(*) AS delivered_orders
FROM orders
WHERE status = 'delivered';
