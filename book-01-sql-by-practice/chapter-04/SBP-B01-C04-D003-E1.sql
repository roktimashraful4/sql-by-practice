-- SBP-B01-C04-D003-E1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective evidence: The range that lost its ends

SELECT product_id, name, price
FROM products
WHERE price > 50 AND price < 100;
