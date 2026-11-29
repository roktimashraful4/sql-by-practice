-- SBP-B01-C04-D004-S1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective: The not-premium page

SELECT product_id, name, price
FROM products
WHERE price <= 100
   OR price IS NULL;
