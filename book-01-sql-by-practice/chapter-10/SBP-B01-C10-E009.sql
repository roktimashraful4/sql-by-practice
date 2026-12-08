-- SBP-B01-C10-E009
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Find the fanned-out orders

SELECT o.order_id,
       COUNT(DISTINCT oi.item_id) AS lines,
       COUNT(*)                   AS joined_rows
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
GROUP BY o.order_id
HAVING COUNT(*) > COUNT(DISTINCT oi.item_id)
ORDER BY o.order_id;
