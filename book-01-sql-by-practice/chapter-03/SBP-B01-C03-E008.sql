-- SBP-B01-C03-E008
-- SQL by Practice, Book 01 · Chapter 03
-- exercise solution: named line values

SELECT item_id AS line_id,
       quantity * unit_price AS line_value
FROM order_items;
