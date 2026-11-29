-- SBP-B01-C11-X004
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: customers whose id appears in orders

SELECT customer_id, name
FROM customers
WHERE customer_id IN (SELECT customer_id FROM orders)
ORDER BY customer_id;
