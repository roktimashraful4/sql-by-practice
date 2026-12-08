-- SBP-B01-C05-E009
-- SQL by Practice, Book 01 · Chapter 05
-- exercise solution: By category, then price

SELECT category_id, product_id, name, price
FROM products
ORDER BY category_id, price DESC, product_id;
