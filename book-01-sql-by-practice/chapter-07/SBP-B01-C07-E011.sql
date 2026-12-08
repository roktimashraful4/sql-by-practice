-- SBP-B01-C07-E011
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Orders per customer

SELECT customer_id,
       COUNT(*) AS order_count
FROM orders
GROUP BY customer_id
ORDER BY order_count DESC, customer_id;
