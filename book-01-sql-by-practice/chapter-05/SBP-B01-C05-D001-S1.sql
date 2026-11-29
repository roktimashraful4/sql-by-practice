-- SBP-B01-C05-D001-S1
-- SQL by Practice, Book 01 · Chapter 05
-- SQL Detective: The featured product that keeps changing

SELECT product_id, name, price
FROM products
WHERE price < 100
ORDER BY price DESC, product_id
LIMIT 1;
