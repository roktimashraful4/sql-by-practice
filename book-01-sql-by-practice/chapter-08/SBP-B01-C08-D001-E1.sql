-- SBP-B01-C08-D001-E1
-- SQL by Practice, Book 01 · Chapter 08
-- SQL Detective evidence: The filter that wouldn't run
-- This statement is expected to FAIL; the book shows the error it raises.

SELECT customer_id, COUNT(*) AS order_count
FROM orders
WHERE COUNT(*) > 1
GROUP BY customer_id;
