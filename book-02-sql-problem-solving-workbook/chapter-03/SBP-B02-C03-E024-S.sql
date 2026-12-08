-- SBP-B02-C03-E024-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E024 · Medium · Payroll by department and type
-- solution

SELECT department_id, employment_type,
       COUNT(*)    AS people,
       SUM(salary) AS payroll
FROM employees
WHERE terminated_on IS NULL
GROUP BY department_id, employment_type
ORDER BY department_id, employment_type;
