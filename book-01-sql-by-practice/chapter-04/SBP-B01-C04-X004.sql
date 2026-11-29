-- SBP-B01-C04-X004
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: kitchen products over 100

SELECT product_id, name, category_id, price
FROM products
WHERE category_id = 1
  AND price > 100;
