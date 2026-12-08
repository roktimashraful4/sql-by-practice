-- SBP-B01-C10-E001
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Lines with customer names

SELECT o.order_id, c.name, oi.item_id, oi.product_id
FROM orders AS o
JOIN customers   AS c  ON c.customer_id = o.customer_id
JOIN order_items AS oi ON oi.order_id   = o.order_id
ORDER BY o.order_id, oi.item_id;
