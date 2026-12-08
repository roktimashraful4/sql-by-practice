-- SBP-B02-C11-D017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D017 · Hard · Activities in June
-- solution

SELECT date_trunc('month', happened_at)::date AS month, COUNT(*) AS activities
FROM activities
GROUP BY 1
ORDER BY 1;
