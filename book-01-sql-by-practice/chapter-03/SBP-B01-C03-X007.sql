-- SBP-B01-C03-X007
-- SQL by Practice, Book 01 · Chapter 03
-- worked example: the same calculation, named

SELECT item_id,
       quantity * unit_price AS line_value
FROM order_items;
