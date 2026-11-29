-- SBP-B01-C04-X010
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: products priced at 100 or less

SELECT product_id, name, price
FROM products
WHERE price <= 100;
