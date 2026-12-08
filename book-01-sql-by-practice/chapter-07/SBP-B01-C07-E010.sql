-- SBP-B01-C07-E010
-- SQL by Practice, Book 01 · Chapter 07
-- exercise solution: Price range per category

SELECT category_id,
       COUNT(*)   AS product_count,
       MIN(price) AS lowest_price,
       MAX(price) AS highest_price
FROM products
GROUP BY category_id
ORDER BY category_id;
