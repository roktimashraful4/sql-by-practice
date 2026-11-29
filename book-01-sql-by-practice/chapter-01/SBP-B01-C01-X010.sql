-- SBP-B01-C01-X010
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: An empty result set

SELECT item_id, product_id, quantity, unit_price
FROM order_items
WHERE order_id = 1013;
