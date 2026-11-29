-- SBP-B01-C06-D003-S1
-- SQL by Practice, Book 01 · Chapter 06
-- SQL Detective: The order that fell off January

SELECT order_id, ordered_at
FROM orders
WHERE ordered_at >= '2026-01-01 00:00:00+00'
  AND ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY ordered_at, order_id;
