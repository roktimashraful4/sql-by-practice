-- SBP-B01-C04-E008
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Either category

SELECT product_id, name, category_id
FROM products
WHERE category_id IN (1, 3);
