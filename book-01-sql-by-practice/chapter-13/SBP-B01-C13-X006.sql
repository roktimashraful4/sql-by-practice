-- SBP-B01-C13-X006
-- SQL by Practice, Book 01 · Chapter 13
-- worked example: three ways to number a tie

SELECT product_id,
       price,
       ROW_NUMBER() OVER (ORDER BY price DESC, product_id) AS row_number,
       RANK()       OVER (ORDER BY price DESC)             AS rank,
       DENSE_RANK() OVER (ORDER BY price DESC)             AS dense_rank
FROM products
WHERE price IS NOT NULL
ORDER BY price DESC, product_id;
