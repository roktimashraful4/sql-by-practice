-- SBP-B01-C07-E006
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Average catalog price

SELECT ROUND(AVG(price), 2) AS average_price
FROM products;
