-- SBP-B01-C07-X010
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: orders per customer and status

SELECT customer_id,
       status,
       COUNT(*) AS order_count
FROM orders
GROUP BY customer_id, status
ORDER BY customer_id, status;
