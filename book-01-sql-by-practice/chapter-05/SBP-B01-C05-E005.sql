-- SBP-B01-C05-E005
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Top five

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL
ORDER BY price DESC, product_id
LIMIT 5;
