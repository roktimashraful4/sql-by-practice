-- SBP-B01-C01-X001
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: The orders row for receipt 1001

SELECT order_id, customer_id, ordered_at, status, currency_code
FROM orders
WHERE order_id = 1001;
