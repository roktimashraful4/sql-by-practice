-- SBP-B02-C03-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E007 · Easy · Salary range per department
-- solution

SELECT department_id,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM employees
GROUP BY department_id
ORDER BY department_id;
