-- SBP-B02-C03-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E013 · Medium · What customers really paid per unit
-- solution

SELECT product_id,
       SUM(quantity) AS units,
       ROUND(SUM(quantity * unit_price) / SUM(quantity), 2) AS avg_paid
FROM order_items
GROUP BY product_id
ORDER BY product_id;
