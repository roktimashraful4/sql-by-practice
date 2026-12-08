-- SBP-B02-C03-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E017 · Medium · New leads per month
-- solution

SELECT date_trunc('month', created_at)::date AS month,
       COUNT(*) AS leads
FROM leads
GROUP BY date_trunc('month', created_at)
ORDER BY month;
