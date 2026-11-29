-- SBP-B01-C07-X008
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: orders per status

SELECT status,
       COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY status;
