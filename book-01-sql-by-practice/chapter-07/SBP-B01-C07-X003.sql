-- SBP-B01-C07-X003
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: three ways to count products

SELECT COUNT(*)                    AS all_rows,
       COUNT(price)                AS rows_with_a_price,
       COUNT(DISTINCT category_id) AS distinct_categories
FROM products;
