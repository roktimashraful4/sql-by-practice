-- SBP-B01-C05-X005
-- SQL by Practice, Book 01 · Chapter 05
-- worked example: NULL comes first in a descending sort

SELECT product_id, name, price
FROM products
ORDER BY price DESC, product_id;
