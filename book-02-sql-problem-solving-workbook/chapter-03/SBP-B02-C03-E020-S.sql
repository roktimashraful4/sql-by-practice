-- SBP-B02-C03-E020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E020 · Medium · Averages that count the blanks
-- solution

SELECT ROUND(AVG(score), 1)              AS avg_scored_only,
       ROUND(AVG(COALESCE(score, 0)), 1) AS avg_blanks_as_zero
FROM leads;
