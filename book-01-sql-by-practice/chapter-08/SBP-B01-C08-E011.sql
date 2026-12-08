-- SBP-B01-C08-E011
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: Premium products per category

SELECT category_id,
       SUM(CASE WHEN price > 100 THEN 1 ELSE 0 END) AS premium_products
FROM products
GROUP BY category_id
ORDER BY category_id;
