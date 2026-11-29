-- SBP-B01-C05-X002
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: most expensive first

SELECT product_id, name, price
FROM products
WHERE price > 100
ORDER BY price DESC;
