-- SBP-B01-C04-X001
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: four products with boundary prices

SELECT product_id, name, price
FROM products
WHERE product_id IN (201, 208, 209, 210)
ORDER BY product_id;
