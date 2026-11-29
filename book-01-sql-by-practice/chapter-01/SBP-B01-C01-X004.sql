-- SBP-B01-C01-X004
-- SQL by Practice, Book 01 · Chapter 01
-- worked example: Current catalog prices for the two products

SELECT product_id, name, price
FROM products
WHERE product_id IN (201, 205)
ORDER BY product_id;
