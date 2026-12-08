-- SBP-B02-C07-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E004 · Easy · Twelve months, recursively
-- solution

WITH RECURSIVE months AS (
    SELECT DATE '2025-01-01' AS month
    UNION ALL
    SELECT (month + INTERVAL '1 month')::date
    FROM months
    WHERE month < DATE '2025-12-01'
)
SELECT month
FROM months
ORDER BY month;
