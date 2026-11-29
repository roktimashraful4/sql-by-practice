-- SBP-B01-C04-X013
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: everything not over 100, including unknown prices

SELECT product_id, name, price
FROM products
WHERE price <= 100
   OR price IS NULL;
