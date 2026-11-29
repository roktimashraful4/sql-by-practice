-- SBP-B01-C05-E008
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution

SELECT order_id, ordered_at, status
FROM orders
ORDER BY ordered_at, order_id
LIMIT 5 OFFSET 5;
