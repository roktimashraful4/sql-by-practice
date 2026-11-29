-- SBP-B01-C05-X006
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: unknown prices moved to the end

SELECT product_id, name, price
FROM products
ORDER BY price DESC NULLS LAST, product_id;
