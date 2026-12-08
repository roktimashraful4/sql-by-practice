-- SBP-B01-C10-E008
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Predict the joined row count

SELECT COUNT(*) AS joined_rows
FROM orders AS o
JOIN order_items AS oi ON oi.order_id = o.order_id
JOIN payments    AS p  ON p.order_id  = o.order_id;
