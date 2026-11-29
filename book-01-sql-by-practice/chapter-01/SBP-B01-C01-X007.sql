-- SBP-B01-C01-X007
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Every order that points to customer 1

SELECT order_id, customer_id, ordered_at, status
FROM orders
WHERE customer_id = 1
ORDER BY order_id;
