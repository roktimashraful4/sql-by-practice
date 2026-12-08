-- SBP-B01-C04-E013
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Known prices

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL;
