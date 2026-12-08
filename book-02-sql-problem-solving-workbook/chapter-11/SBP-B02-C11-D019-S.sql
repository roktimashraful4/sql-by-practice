-- SBP-B02-C11-D019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D019 · Hard · Two departments, all the payroll
-- solution

SELECT department_id,
       SUM(salary) AS payroll,
       ROUND(100.0 * SUM(salary)
             / (SELECT SUM(salary) FROM employees WHERE terminated_on IS NULL),
             1) AS pct_of_company
FROM employees
WHERE terminated_on IS NULL
  AND department_id IN (3, 4)
GROUP BY department_id
ORDER BY department_id;
