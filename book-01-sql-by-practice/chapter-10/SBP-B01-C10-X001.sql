-- SBP-B01-C10-X001
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: lines with product and category names

SELECT oi.item_id,
       oi.order_id,
       p.name   AS product_name,
       cat.name AS category_name
FROM order_items AS oi
JOIN products AS p
  ON p.product_id = oi.product_id
LEFT JOIN categories AS cat
  ON cat.category_id = p.category_id
ORDER BY oi.item_id;
