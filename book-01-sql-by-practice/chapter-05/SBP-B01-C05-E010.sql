-- SBP-B01-C05-E010
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: Unknown prices last

SELECT product_id, name, price
FROM products
ORDER BY price DESC NULLS LAST, product_id;
