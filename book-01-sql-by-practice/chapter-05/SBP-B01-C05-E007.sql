-- SBP-B01-C05-E007
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Skip the first page

SELECT product_id, name
FROM products
ORDER BY product_id
LIMIT 4 OFFSET 4;
