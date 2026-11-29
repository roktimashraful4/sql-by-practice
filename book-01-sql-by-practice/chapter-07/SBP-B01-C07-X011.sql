-- SBP-B01-C07-X011
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: products per category

SELECT category_id,
       COUNT(*) AS product_count
FROM products
GROUP BY category_id
ORDER BY category_id;
