-- SBP-B01-C02-X006
-- SQL by Practice, Book 01 · Chapter 02
-- worked example: products 208 to 210 and their categories

SELECT product_id, name, category_id
FROM products
WHERE product_id >= 208
ORDER BY product_id;
