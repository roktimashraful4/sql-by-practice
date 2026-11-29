-- SBP-B01-C16-D001-E1
-- SQL by Practice, Book 01 · Chapter 16
-- SQL Detective evidence: March cash, doubled in places

SELECT SUM(p.amount) AS collected
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
WHERE p.status = 'succeeded'
  AND p.paid_at >= '2026-03-01 00:00:00+00'
  AND p.paid_at <  '2026-04-01 00:00:00+00';
