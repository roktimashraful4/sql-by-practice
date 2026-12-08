-- SBP-B01-C08-E002
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Counting without the canceled

SELECT status, COUNT(*) AS order_count
FROM orders
WHERE status <> 'canceled'
GROUP BY status
ORDER BY status;
