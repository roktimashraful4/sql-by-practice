-- SBP-B02-C03-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E023 · Medium · The typical deal
-- solution

SELECT ROUND(AVG(amount), 2) AS mean_amount,
       percentile_cont(0.5) WITHIN GROUP (ORDER BY amount) AS median_amount
FROM deals;
