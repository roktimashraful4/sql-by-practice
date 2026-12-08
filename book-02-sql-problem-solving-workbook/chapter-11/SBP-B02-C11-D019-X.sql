-- SBP-B02-C11-D019-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D019 · Hard · Two departments, all the payroll
-- the query as given in the problem

SELECT department_id,
       SUM(salary) AS payroll,
       ROUND(100.0 * SUM(salary) / SUM(SUM(salary)) OVER (),
             1) AS pct_of_company
FROM employees
WHERE terminated_on IS NULL
  AND department_id IN (3, 4)
GROUP BY department_id
ORDER BY department_id;
