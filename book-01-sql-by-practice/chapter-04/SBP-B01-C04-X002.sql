-- SBP-B01-C04-X002
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: products priced over 100

SELECT product_id, name, price
FROM products
WHERE price > 100;
