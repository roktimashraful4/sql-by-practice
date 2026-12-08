-- SBP-B02-C03-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E018 · Medium · Share of each activity kind
-- solution

SELECT kind,
       COUNT(*) AS activities,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM activities),
             1) AS pct_of_all
FROM activities
GROUP BY kind
ORDER BY kind;
