-- SBP-B01-C11-K001-S1
-- SQL by Practice, Book 01 · Chapter 11
-- case solution: Repeat customers

SELECT c.customer_id,
       c.name,
       c.email,
       COUNT(*)                         AS completed,
       CAST(MIN(o.ordered_at) AS date)  AS first_date,
       CAST(MAX(o.ordered_at) AS date)  AS last_date
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status IN ('shipped', 'delivered')
  AND o.ordered_at < '2026-04-01 00:00:00+00'
  AND c.customer_id IN (SELECT customer_id
                        FROM orders
                        WHERE status IN ('shipped', 'delivered')
                          AND ordered_at < '2026-04-01 00:00:00+00'
                        GROUP BY customer_id
                        HAVING COUNT(*) >= 2)
GROUP BY c.customer_id, c.name, c.email
ORDER BY c.customer_id;
