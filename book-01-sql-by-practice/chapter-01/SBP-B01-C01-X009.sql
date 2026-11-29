-- SBP-B01-C01-X009
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Result set with a calculated column

SELECT item_id, quantity, unit_price,
       quantity * unit_price AS line_value
FROM order_items
WHERE order_id = 1001
ORDER BY item_id;
