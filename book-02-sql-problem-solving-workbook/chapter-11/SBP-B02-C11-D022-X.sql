-- SBP-B02-C11-D022-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D022 · Expert · The average salary, twice wrong
-- the query as given in the problem

SELECT ROUND(AVG(dept_avg)) AS avg_salary
FROM (SELECT department_id, AVG(salary) AS dept_avg
      FROM employees
      GROUP BY department_id) AS d;
