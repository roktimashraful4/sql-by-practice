-- SBP-B02-C03-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E006 · Easy · Current headcount by department
-- solution

SELECT department_id, COUNT(*) AS headcount
FROM employees
WHERE terminated_on IS NULL
GROUP BY department_id
ORDER BY department_id;
