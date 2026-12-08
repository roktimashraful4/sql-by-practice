-- SBP-B01-C05-E003
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Most expensive first

SELECT product_id, name, price
FROM products
ORDER BY price DESC, product_id;
