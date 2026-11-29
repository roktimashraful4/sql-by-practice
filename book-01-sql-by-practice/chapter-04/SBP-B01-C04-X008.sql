-- SBP-B01-C04-X008
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: prices from 50 to 100, inclusive

SELECT product_id, name, price
FROM products
WHERE price BETWEEN 50 AND 100;
