-- SBP-B01-C08-E001
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Busy statuses

SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
HAVING COUNT(*) >= 2
ORDER BY status;
