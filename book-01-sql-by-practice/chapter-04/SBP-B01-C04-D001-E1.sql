-- SBP-B01-C04-D001-E1
-- SQL by Practice, Book 01 · Chapter 04
-- SQL Detective evidence: The missing unpriced products

SELECT product_id, name
FROM products
WHERE price = NULL;
