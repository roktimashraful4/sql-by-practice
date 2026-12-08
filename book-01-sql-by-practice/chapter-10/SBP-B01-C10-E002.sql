-- SBP-B01-C10-E002
-- SQL by Practice, Book 01 · Chapter 10
-- exercise solution: Lines with product and category

SELECT oi.item_id,
       p.name   AS product_name,
       cat.name AS category_name
FROM order_items AS oi
JOIN products AS p        ON p.product_id    = oi.product_id
LEFT JOIN categories AS cat ON cat.category_id = p.category_id
ORDER BY oi.item_id;
