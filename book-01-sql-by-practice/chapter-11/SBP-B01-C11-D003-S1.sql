-- SBP-B01-C11-D003-S1
-- SQL by Practice, Book 01 · Chapter 11
-- SQL Detective: Everyone canceled

SELECT c.customer_id, c.name
FROM customers AS c
WHERE EXISTS (SELECT 1
              FROM orders AS o
              WHERE o.customer_id = c.customer_id
                AND o.status = 'canceled')
ORDER BY c.customer_id;
