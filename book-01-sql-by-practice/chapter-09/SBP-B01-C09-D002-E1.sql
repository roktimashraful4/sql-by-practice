-- SBP-B01-C09-D002-E1
-- SQL by Practice, Book 01 · Chapter 09
-- SQL Detective evidence: The disappearing customers

SELECT c.customer_id, c.name, o.order_id
FROM customers AS c
LEFT JOIN orders AS o
  ON o.customer_id = c.customer_id
WHERE o.ordered_at >= '2026-03-01 00:00:00+00'
  AND o.ordered_at <  '2026-04-01 00:00:00+00'
ORDER BY c.customer_id, o.order_id;
