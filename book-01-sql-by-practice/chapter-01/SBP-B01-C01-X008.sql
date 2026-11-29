-- SBP-B01-C01-X008
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Result set: the lines of order 1001

SELECT item_id, product_id, quantity, unit_price
FROM order_items
WHERE order_id = 1001
ORDER BY item_id;
