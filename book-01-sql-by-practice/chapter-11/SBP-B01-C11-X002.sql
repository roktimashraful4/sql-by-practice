-- SBP-B01-C11-X002
-- SQL by Practice, Book 01 · Chapter 11
-- worked example: each price compared with the average

SELECT product_id,
       price,
       ROUND(price - (SELECT AVG(price) FROM products), 2) AS vs_average
FROM products
WHERE price IS NOT NULL
ORDER BY product_id;
