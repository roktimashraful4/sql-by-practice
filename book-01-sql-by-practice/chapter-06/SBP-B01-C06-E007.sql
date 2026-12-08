-- SBP-B01-C06-E007
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: January's orders

SELECT order_id, ordered_at
FROM orders
WHERE ordered_at >= '2026-01-01 00:00:00+00'
  AND ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY ordered_at, order_id;
