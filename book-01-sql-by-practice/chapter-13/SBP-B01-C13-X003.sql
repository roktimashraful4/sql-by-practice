-- SBP-B01-C13-X003
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: orders numbered by time

SELECT order_id,
       ordered_at,
       ROW_NUMBER() OVER (ORDER BY ordered_at, order_id) AS order_number
FROM orders
ORDER BY ordered_at, order_id
LIMIT 5;
