-- SBP-B02-C11-D017-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D017 · Hard · Activities in June
-- the query as given in the problem

WITH weekly AS (
    SELECT date_trunc('week', happened_at) AS week_start, COUNT(*) AS n
    FROM activities
    GROUP BY 1
)
SELECT date_trunc('month', week_start)::date AS month, SUM(n) AS activities
FROM weekly
GROUP BY 1
ORDER BY 1;
