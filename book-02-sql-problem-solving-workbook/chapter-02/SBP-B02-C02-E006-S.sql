-- SBP-B02-C02-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E006 · Easy · Org chart order
-- solution

SELECT department_id, employee_id, full_name, salary
FROM employees
ORDER BY department_id, salary DESC, employee_id;
