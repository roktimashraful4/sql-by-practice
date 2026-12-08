-- SBP-B02-C11-D022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D022 · Expert · The average salary, twice wrong
-- solution

SELECT ROUND(AVG(salary)) AS avg_salary
FROM employees
WHERE terminated_on IS NULL;
