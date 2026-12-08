-- SBP-B01-C08-E004
-- SQL by Practice, Book 01 · Chapter 08
-- exercise solution: WHERE and HAVING together

SELECT category_id,
       ROUND(AVG(price), 2) AS average_price
FROM products
WHERE price IS NOT NULL
GROUP BY category_id
HAVING AVG(price) > 70
ORDER BY category_id;
