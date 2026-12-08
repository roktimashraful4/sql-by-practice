-- SBP-B01-C11-E006
-- SQL by Practice, Book 01 · Chapter 11
-- exercise solution: Products that have sold

SELECT product_id, name
FROM products
WHERE product_id IN (SELECT product_id FROM order_items)
ORDER BY product_id;
