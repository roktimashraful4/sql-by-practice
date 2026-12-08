-- SBP-B02-C08-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E004 · Medium · Share of the department's payroll
-- solution

SELECT department_id, full_name, salary,
       ROUND(100.0 * salary / SUM(salary) OVER (PARTITION BY department_id),
             1) AS pct_of_dept
FROM employees
WHERE terminated_on IS NULL
ORDER BY department_id, pct_of_dept DESC, full_name;
