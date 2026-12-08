-- SBP-B02-C09-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E001 · Easy · Leads per month, labeled
-- solution

SELECT to_char(created_at, 'YYYY-MM') AS month,
       COUNT(*) AS leads
FROM leads
GROUP BY to_char(created_at, 'YYYY-MM')
ORDER BY month;
