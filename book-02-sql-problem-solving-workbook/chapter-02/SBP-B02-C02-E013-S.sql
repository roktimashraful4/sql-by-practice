-- SBP-B02-C02-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E013 · Easy · Lowest available stock
-- solution

SELECT product_id, warehouse_id, on_hand, reserved,
       on_hand - reserved AS available
FROM inventory
ORDER BY available, product_id, warehouse_id
LIMIT 5;
