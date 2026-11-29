-- SBP-B01-C07-D001-S1
-- SQL by Practice, Book 01 · Chapter 07
-- SQL Detective: Nine products or ten?

SELECT COUNT(*)     AS products_in_catalog,
       COUNT(price) AS products_with_a_price
FROM products;
