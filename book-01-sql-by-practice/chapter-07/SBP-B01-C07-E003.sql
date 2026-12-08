-- SBP-B01-C07-E003
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Customers who ordered

SELECT COUNT(DISTINCT customer_id) AS customer_count
FROM orders;
