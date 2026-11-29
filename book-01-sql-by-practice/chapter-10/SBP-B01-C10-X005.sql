-- SBP-B01-C10-X005
-- SQL by Practice, Book 01 · Chapter 10
-- worked example: line value per order

SELECT order_id,
       SUM(quantity * unit_price) AS line_value
FROM order_items
GROUP BY order_id
ORDER BY order_id;
