-- SBP-B01-C13-E007
-- SQL by Practice, Book 01 · Chapter 13
-- exercise solution: Rank within category

SELECT category_id, product_id, price,
       RANK() OVER (PARTITION BY category_id
                    ORDER BY price DESC) AS rank_in_category
FROM products
WHERE price IS NOT NULL
ORDER BY category_id, rank_in_category, product_id;
