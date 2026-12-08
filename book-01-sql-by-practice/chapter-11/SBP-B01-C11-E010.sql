-- SBP-B01-C11-E010
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Orders with money in

SELECT o.order_id, o.status
FROM orders AS o
WHERE EXISTS (SELECT 1
              FROM payments AS p
              WHERE p.order_id = o.order_id
                AND p.status = 'succeeded')
ORDER BY o.order_id;
