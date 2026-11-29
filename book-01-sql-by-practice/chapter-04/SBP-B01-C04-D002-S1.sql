-- SBP-B01-C04-D002-S1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective: The expensive kettle on the budget page

SELECT product_id, name, category_id, price
FROM products
WHERE (category_id = 1 OR category_id = 3)
  AND price < 100;
