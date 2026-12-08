-- SBP-B02-C03-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E004 · Easy · Average lead score
-- solution

SELECT ROUND(AVG(score), 1) AS avg_score
FROM leads;
