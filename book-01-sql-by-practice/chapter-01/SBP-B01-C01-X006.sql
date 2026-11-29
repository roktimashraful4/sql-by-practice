-- SBP-B01-C01-X006
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Two different customers with the same name

SELECT customer_id, name, email
FROM customers
WHERE name = 'Alice Chen'
ORDER BY customer_id;
