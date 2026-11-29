-- SBP-B01-C11-X005
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: customers with two or more orders

SELECT customer_id, name
FROM customers
WHERE customer_id IN (SELECT customer_id
                      FROM orders
                      GROUP BY customer_id
                      HAVING COUNT(*) >= 2)
ORDER BY customer_id;
