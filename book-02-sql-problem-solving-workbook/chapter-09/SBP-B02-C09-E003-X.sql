-- SBP-B02-C09-E003-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E003 · Medium · Month over month
-- verification query (not printed; produces a number quoted in the text)

WITH monthly AS (
    SELECT date_trunc('month', created_at) AS month, COUNT(*) AS leads
    FROM leads
    GROUP BY 1
)
SELECT ROUND(MIN(100.0 * (leads - prev) / prev), 1) AS worst
FROM (SELECT leads, LAG(leads) OVER (ORDER BY month) AS prev
      FROM monthly) AS t;
