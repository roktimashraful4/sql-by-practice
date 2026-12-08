-- SBP-B02-C03-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E001 · Easy · Leads per status
-- solution

SELECT status, COUNT(*) AS leads
FROM leads
GROUP BY status
ORDER BY status;
