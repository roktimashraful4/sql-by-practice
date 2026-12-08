-- SBP-B01-C08-E003
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Large orders

SELECT order_id,
       SUM(quantity * unit_price) AS order_value
FROM order_items
GROUP BY order_id
HAVING SUM(quantity * unit_price) > 150
ORDER BY order_value DESC, order_id;
