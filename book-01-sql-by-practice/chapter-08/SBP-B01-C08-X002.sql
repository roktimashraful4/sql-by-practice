-- SBP-B01-C08-X002
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: statuses with more than one order

SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
HAVING COUNT(*) > 1
ORDER BY status;
