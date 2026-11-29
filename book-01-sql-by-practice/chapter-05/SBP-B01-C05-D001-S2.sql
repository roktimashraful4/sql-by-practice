-- SBP-B01-C05-D001-S2
-- SQL by Practice, Book 01 · Chapter 05
-- SQL Detective: The featured product that keeps changing

SELECT product_id, name, price
FROM products
WHERE price = 60.00
ORDER BY product_id;
