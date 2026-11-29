-- SBP-B01-C04-X007
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: orders that still need action

SELECT order_id, status
FROM orders
WHERE status IN ('pending', 'paid');
