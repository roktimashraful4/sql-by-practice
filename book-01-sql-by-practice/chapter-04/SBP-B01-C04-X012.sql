-- SBP-B01-C04-X012
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: products with no price

SELECT product_id, name, price
FROM products
WHERE price IS NULL;
