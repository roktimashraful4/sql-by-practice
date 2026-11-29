-- SBP-B01-C10-X004
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: lines, payments and joined rows per order

SELECT o.order_id,
       COUNT(DISTINCT oi.item_id)    AS lines,
       COUNT(DISTINCT p.payment_id)  AS payments,
       COUNT(*)                      AS joined_rows
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id
GROUP BY o.order_id
ORDER BY o.order_id;
