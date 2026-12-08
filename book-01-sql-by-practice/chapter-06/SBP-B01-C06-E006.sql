-- SBP-B01-C06-E006
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Department codes

SELECT sku,
       LEFT(sku, 3) AS department
FROM products
ORDER BY sku;
