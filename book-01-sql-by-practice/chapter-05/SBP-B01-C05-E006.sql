-- SBP-B01-C05-E006
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Cheapest five

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL
ORDER BY price, product_id
LIMIT 5;
