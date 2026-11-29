-- SBP-B01-C04-X009
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: SKUs that start with OFF-

SELECT sku, name
FROM products
WHERE sku LIKE 'OFF-%';
