-- SBP-B01-C13-D001-S1
-- SQL by Practice, Book 01 · Chapter 13
-- SQL Detective: The missing desk lamp

WITH ranked AS (
    SELECT product_id, name, price,
           RANK() OVER (ORDER BY price DESC) AS price_rank
    FROM products
    WHERE price IS NOT NULL
)
SELECT product_id, name, price, price_rank
FROM ranked
WHERE price_rank <= 5
ORDER BY price_rank, product_id;
