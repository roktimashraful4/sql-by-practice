-- SBP-B01-C06-X008
-- SQL by Practice, Book 01 · Chapter 06
-- worked example: || versus CONCAT with a NULL price

SELECT product_id,
       name || ': $' || CAST(price AS text)       AS with_pipes,
       CONCAT(name, ': $', CAST(price AS text))   AS with_concat
FROM products
WHERE product_id IN (208, 209)
ORDER BY product_id;
