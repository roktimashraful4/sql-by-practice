-- SBP-B01-C05-X009
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: page 1, before the new product

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL
ORDER BY price, product_id
LIMIT 4 OFFSET 0;
