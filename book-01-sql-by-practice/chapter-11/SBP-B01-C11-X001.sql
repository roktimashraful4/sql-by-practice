-- SBP-B01-C11-X001
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: products priced above average

SELECT product_id, name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC, product_id;
