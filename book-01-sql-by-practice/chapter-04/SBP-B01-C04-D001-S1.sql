-- SBP-B01-C04-D001-S1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective: The missing unpriced products

SELECT product_id, name
FROM products
WHERE price IS NULL;
