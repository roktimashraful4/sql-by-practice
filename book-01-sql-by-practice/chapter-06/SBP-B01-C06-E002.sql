-- SBP-B01-C06-E002
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: A price label

SELECT product_id,
       '$' || CAST(price AS text) AS price_label
FROM products
WHERE price IS NOT NULL
ORDER BY product_id;
