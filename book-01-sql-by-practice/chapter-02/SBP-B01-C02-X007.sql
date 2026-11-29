-- SBP-B01-C02-X007
-- SQL by Practice, Book 01 · Chapter 02
-- worked example: inventory rows for the Chef Knife

SELECT product_id, warehouse_id, on_hand, reserved
FROM inventory
WHERE product_id = 201
ORDER BY warehouse_id;
