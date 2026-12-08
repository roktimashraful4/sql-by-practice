-- SBP-B02-C11-D001-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D001 · Medium · Nobody is a manager?
-- the query as given in the problem

SELECT full_name
FROM employees
WHERE employee_id NOT IN (SELECT manager_id FROM employees);
