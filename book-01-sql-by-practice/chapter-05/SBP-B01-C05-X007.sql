-- SBP-B01-C05-X007
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: the three most expensive products

SELECT product_id, name, price
FROM products
WHERE price IS NOT NULL
ORDER BY price DESC, product_id
LIMIT 3;
