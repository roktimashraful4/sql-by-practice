-- SBP-B02-C03-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E002 · Easy · Where leads come from
-- solution

SELECT source, COUNT(*) AS leads
FROM leads
GROUP BY source
ORDER BY leads DESC, source;
