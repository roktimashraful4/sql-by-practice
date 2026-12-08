-- SBP-B01-C16-E002
-- SQL by Practice, Book 01 · Chapter 16
-- exercise solution: March order values

SELECT o.order_id,
       o.ordered_at,
       SUM(oi.quantity * oi.unit_price) AS line_value
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
WHERE o.status <> 'canceled'
  AND o.ordered_at >= '2026-03-01 00:00:00+00'
  AND o.ordered_at <  '2026-04-01 00:00:00+00'
GROUP BY o.order_id, o.ordered_at
ORDER BY o.ordered_at, o.order_id;
