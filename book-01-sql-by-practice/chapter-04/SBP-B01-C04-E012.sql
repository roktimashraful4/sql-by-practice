-- SBP-B01-C04-E012
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Unknown prices

SELECT product_id, name
FROM products
WHERE price IS NULL;
