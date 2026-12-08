-- SBP-B01-C04-E007
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Two conditions

SELECT product_id, name, price
FROM products
WHERE category_id = 2
  AND price < 100;
