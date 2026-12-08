-- SBP-B01-C11-E011
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Customers with two or more orders

SELECT customer_id, name, email
FROM customers
WHERE customer_id IN (SELECT customer_id
                      FROM orders
                      GROUP BY customer_id
                      HAVING COUNT(*) >= 2)
ORDER BY customer_id;
