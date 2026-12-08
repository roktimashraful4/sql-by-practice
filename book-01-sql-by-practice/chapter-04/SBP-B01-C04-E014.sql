-- SBP-B01-C04-E014
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Unknown or under 40

SELECT product_id, name, price
FROM products
WHERE price IS NULL
   OR price < 40;
