-- SBP-B01-C08-D001-S1
-- SQL by Practice, Book 01 · Chapter 08
-- SQL Detective: The filter that wouldn't run

SELECT customer_id, COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY customer_id;
