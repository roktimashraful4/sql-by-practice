-- SBP-B01-C01-D001-S1
-- SQL by Practice, Book 01 · Chapter 01
-- SQL Detective: The January order count

SELECT order_id, customer_id, ordered_at
FROM orders
WHERE ordered_at >= '2026-01-01 00:00:00+00'
  AND ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY order_id;
