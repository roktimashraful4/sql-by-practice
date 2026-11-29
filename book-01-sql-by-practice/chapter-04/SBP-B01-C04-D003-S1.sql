-- SBP-B01-C04-D003-S1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective: The range that lost its ends

SELECT product_id, name, price
FROM products
WHERE price BETWEEN 50 AND 100;
