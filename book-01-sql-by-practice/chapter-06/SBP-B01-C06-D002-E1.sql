-- SBP-B01-C06-D002-E1
-- SQL by Practice, Book 01 · Chapter 06
-- SQL Detective evidence: The inflated January value

SELECT oi.item_id, oi.quantity, oi.unit_price, p.price AS current_price
FROM order_items AS oi
JOIN orders AS o ON o.order_id = oi.order_id
JOIN products AS p ON p.product_id = oi.product_id
WHERE o.ordered_at >= '2026-01-01 00:00:00+00'
  AND o.ordered_at <  '2026-02-01 00:00:00+00'
ORDER BY oi.item_id;
