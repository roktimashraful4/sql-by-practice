-- SBP-B01-C04-E004
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: A closed range

SELECT product_id, name, price
FROM products
WHERE price BETWEEN 60 AND 120;
