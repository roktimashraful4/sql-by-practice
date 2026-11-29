-- SBP-B01-C13-D001-E1
-- SQL by Practice, Book 01 · Chapter 13
-- SQL Detective evidence: The missing desk lamp

WITH ranked AS (
    SELECT product_id, name, price,
           ROW_NUMBER() OVER (ORDER BY price DESC, product_id) AS position
    FROM products
    WHERE price IS NOT NULL
)
SELECT product_id, name, price
FROM ranked
WHERE position <= 5
ORDER BY position;
