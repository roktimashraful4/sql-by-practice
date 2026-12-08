-- SBP-B02-C07-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E003 · Easy · Bigger than the typical department
-- solution

WITH counts AS (
    SELECT department_id, COUNT(*) AS headcount
    FROM employees
    WHERE terminated_on IS NULL
    GROUP BY department_id
)
SELECT department_id, headcount,
       ROUND((SELECT AVG(headcount) FROM counts), 1) AS avg_headcount
FROM counts
WHERE headcount > (SELECT AVG(headcount) FROM counts)
ORDER BY department_id;
