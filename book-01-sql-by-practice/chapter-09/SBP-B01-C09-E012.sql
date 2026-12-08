-- SBP-B01-C09-E012
-- SQL by Practice, Book 01 · Chapter 09
-- exercise solution: Products per category, including empty ones

SELECT cat.category_id,
       cat.name AS category_name,
       COUNT(p.product_id) AS product_count
FROM categories AS cat
LEFT JOIN products AS p
  ON p.category_id = cat.category_id
GROUP BY cat.category_id, cat.name
ORDER BY cat.category_id;
