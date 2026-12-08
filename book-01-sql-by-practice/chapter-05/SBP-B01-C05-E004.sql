-- SBP-B01-C05-E004
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: A stable price list

SELECT product_id, name, price
FROM products
WHERE category_id IN (1, 2)
ORDER BY price, product_id;
