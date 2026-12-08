-- SBP-B01-C04-E009
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Active and in range

SELECT product_id, name, category_id, price
FROM products
WHERE active
  AND category_id IN (1, 3)
  AND price < 100;
