-- SBP-B01-C04-K001-S1
-- SQL by Practice, Book 01 · Chapter 04
-- case solution: Order status

SELECT order_id, customer_id, status
FROM orders
WHERE status IN ('pending', 'paid');
