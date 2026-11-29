-- SBP-B01-C04-X011
-- SQL by Practice, Book 01 · Chapter 04
-- worked example: comparing with NULL (wrong)

SELECT product_id, name, price
FROM products
WHERE price = NULL;
