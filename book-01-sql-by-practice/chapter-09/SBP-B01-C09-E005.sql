-- SBP-B01-C09-E005
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Keep the uncategorized product

SELECT p.name AS product_name,
       cat.name AS category_name
FROM products AS p
LEFT JOIN categories AS cat
  ON cat.category_id = p.category_id
ORDER BY product_name;
