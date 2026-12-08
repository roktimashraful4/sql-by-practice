-- SBP-B02-C11-D022-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D022 · Expert · The average salary, twice wrong
-- additional step of the solution

SELECT 'average of department averages, everyone' AS version,
       ROUND(AVG(a)) AS avg_salary
FROM (SELECT AVG(salary) AS a FROM employees GROUP BY department_id) AS d
UNION ALL
SELECT 'average of department averages, current only',
       ROUND(AVG(a))
FROM (SELECT AVG(salary) AS a FROM employees WHERE terminated_on IS NULL
      GROUP BY department_id) AS d
UNION ALL
SELECT 'plain average, current only', ROUND(AVG(salary))
FROM employees WHERE terminated_on IS NULL;
