-- SBP-B01-C05-X003
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: order lines by value, largest first

SELECT item_id,
       quantity * unit_price AS line_value
FROM order_items
ORDER BY line_value DESC, item_id;
