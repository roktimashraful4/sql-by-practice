-- SBP-B01-C08-X003
-- SQL by Practice, Book 01 · Chapter 08
-- worked example: categories with three or more active products

SELECT category_id, COUNT(*) AS active_products
FROM products
WHERE active
GROUP BY category_id
HAVING COUNT(*) >= 3
ORDER BY category_id;
