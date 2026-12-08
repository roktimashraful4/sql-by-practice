-- SBP-B01-C09-E004
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Products with category names

SELECT p.name AS product_name,
       cat.name AS category_name
FROM products AS p
JOIN categories AS cat
  ON cat.category_id = p.category_id
ORDER BY product_name;
