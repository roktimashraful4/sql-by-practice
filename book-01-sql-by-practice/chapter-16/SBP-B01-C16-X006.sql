-- SBP-B01-C16-X006
-- SQL by Practice, Book 01 · Chapter 16
-- worked example: the old report's February row

SELECT COUNT(DISTINCT o.order_id)         AS orders,
       SUM(oi.quantity * oi.unit_price)    AS gross_value,
       SUM(p.amount)                       AS collected
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
WHERE o.ordered_at BETWEEN '2026-02-01' AND '2026-02-28'
  AND p.status = 'succeeded';
