-- SBP-B02-C03-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E010 · Easy · Average deal by plan
-- solution

SELECT plan,
       COUNT(*)              AS deals,
       ROUND(AVG(amount), 0) AS avg_amount
FROM deals
GROUP BY plan
ORDER BY avg_amount DESC;
