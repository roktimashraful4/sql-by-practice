-- SBP-B01-C01-D001-E1
-- SQL by Practice, Book 01 · Chapter 01
-- SQL Detective evidence: The January order count

SELECT oi.order_id, oi.item_id, oi.product_id, oi.quantity
FROM order_items AS oi
JOIN orders AS o ON o.order_id = oi.order_id
WHERE o.ordered_at >= '2026-01-01 00:00:00+00'
  AND o.ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY oi.item_id;
