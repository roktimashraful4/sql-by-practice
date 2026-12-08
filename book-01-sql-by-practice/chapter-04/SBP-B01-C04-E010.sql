-- SBP-B01-C04-E010
-- SQL by Practice, Book 01 · Chapter 04
-- exercise solution: Outdoor SKUs

SELECT sku, name
FROM products
WHERE sku LIKE 'OUT-%';
