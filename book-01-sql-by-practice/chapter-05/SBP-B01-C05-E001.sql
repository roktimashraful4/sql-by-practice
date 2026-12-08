-- SBP-B01-C05-E001
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Oldest orders first

SELECT order_id, ordered_at
FROM orders
ORDER BY ordered_at, order_id;
