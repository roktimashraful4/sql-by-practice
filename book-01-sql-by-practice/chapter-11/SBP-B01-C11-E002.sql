-- SBP-B01-C11-E002
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Customers who have ordered

SELECT customer_id, name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders)
ORDER BY customer_id;
