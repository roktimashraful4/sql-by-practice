-- SBP-B01-C06-E005
-- SQL by Practice, Book 01 · Chapter 06
-- exercise solution: Name and SKU

SELECT product_id,
       name || ' (' || sku || ')' AS label
FROM products
ORDER BY product_id;
