-- SBP-B01-C11-E001
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Above the average price

SELECT product_id, name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC, product_id;
