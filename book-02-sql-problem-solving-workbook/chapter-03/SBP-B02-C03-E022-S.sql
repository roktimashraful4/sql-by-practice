-- SBP-B02-C03-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E022 · Medium · Sources worth a dashboard tile
-- solution

SELECT source, COUNT(*) AS leads
FROM leads
GROUP BY source
HAVING COUNT(*) >= 6
ORDER BY leads DESC;
