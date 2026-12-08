-- SBP-B01-C06-E008
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: One day exactly

SELECT order_id, ordered_at
FROM orders
WHERE ordered_at >= '2026-03-01 00:00:00+00'
  AND ordered_at <  '2026-03-02 00:00:00+00'
ORDER BY ordered_at, order_id;
