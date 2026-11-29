-- SBP-B01-C05-X004
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: the same order, every time

SELECT product_id, name, price
FROM products
WHERE category_id IN (1, 2)
  AND price < 100
ORDER BY price DESC, product_id;
