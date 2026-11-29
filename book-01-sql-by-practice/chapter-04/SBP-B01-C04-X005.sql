-- SBP-B01-C04-X005
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: the first attempt (wrong)

SELECT product_id, name, category_id, price
FROM products
WHERE category_id = 1
   OR category_id = 3
  AND price < 100;
