-- SBP-B02-C08-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E002 · Easy · Salary next to the department average
-- solution

SELECT full_name, department_id, salary,
       ROUND(AVG(salary) OVER (PARTITION BY department_id), 0) AS dept_avg
FROM employees
WHERE terminated_on IS NULL
ORDER BY department_id, salary DESC, full_name;
