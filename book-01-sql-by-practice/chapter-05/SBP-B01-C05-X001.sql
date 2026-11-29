-- SBP-B01-C05-X001
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: sorted by price, ascending

SELECT product_id, name, price
FROM products
WHERE category_id IN (2, 3)
  AND price < 100
ORDER BY price;
