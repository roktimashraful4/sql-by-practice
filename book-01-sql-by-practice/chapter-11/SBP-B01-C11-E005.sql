-- SBP-B01-C11-E005
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Distance from the average

SELECT product_id,
       price,
       ROUND(price - (SELECT AVG(price) FROM products), 2) AS vs_average
FROM products
WHERE price IS NOT NULL
ORDER BY vs_average DESC, product_id;
