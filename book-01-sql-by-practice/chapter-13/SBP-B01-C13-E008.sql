-- SBP-B01-C13-E008
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: RANK versus DENSE_RANK

SELECT product_id, price,
       RANK()       OVER (ORDER BY price DESC) AS rank,
       DENSE_RANK() OVER (ORDER BY price DESC) AS dense_rank
FROM products
WHERE price IS NOT NULL
  AND category_id IN (1, 2)
ORDER BY price DESC, product_id;
