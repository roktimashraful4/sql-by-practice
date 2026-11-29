-- SBP-B01-C08-X001
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: an aggregate in WHERE
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT status, COUNT(*) AS order_count
FROM orders
WHERE COUNT(*) > 1
GROUP BY status;
