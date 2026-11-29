-- SBP-B01-C10-D004-S1
-- SQL by Practice, Book 01 · Chapter 10
-- SQL Detective: Customers with five orders

SELECT customer_id, COUNT(*) AS orders
FROM orders
GROUP BY customer_id
ORDER BY customer_id;
