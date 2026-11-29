-- SBP-B01-C07-X005
-- SQL by Practice, Book 01 · Chapter 07
-- worked example: the average price of priced products

SELECT AVG(price)             AS exact_average,
       ROUND(AVG(price), 2)   AS average_price,
       SUM(price) / COUNT(*)  AS divided_by_all_rows
FROM products;
