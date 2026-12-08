-- SBP-B01-C16-E001
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: March's ordering customers

SELECT c.customer_id, c.name
FROM customers AS c
WHERE EXISTS (SELECT 1
              FROM orders AS o
              WHERE o.customer_id = c.customer_id
                AND o.status <> 'canceled'
                AND o.ordered_at >= '2026-03-01 00:00:00+00'
                AND o.ordered_at <  '2026-04-01 00:00:00+00')
ORDER BY c.customer_id;
