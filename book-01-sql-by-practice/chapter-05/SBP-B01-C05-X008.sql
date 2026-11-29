-- SBP-B01-C05-X008
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: page 3 of the catalog

SELECT product_id, name
FROM products
ORDER BY product_id
LIMIT 4 OFFSET 8;
