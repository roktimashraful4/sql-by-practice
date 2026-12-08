-- SBP-B01-C13-E006
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Rank by price

SELECT product_id, name, price,
       RANK() OVER (ORDER BY price DESC) AS price_rank
FROM products
WHERE price IS NOT NULL
ORDER BY price_rank, product_id;
