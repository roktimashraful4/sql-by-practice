-- SBP-B02-C03-E008-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E008 · Easy · Activity mix and time spent
-- solution

SELECT kind,
       COUNT(*)          AS activities,
       SUM(duration_min) AS total_minutes
FROM activities
GROUP BY kind
ORDER BY kind;
