-- SBP-B02-C06-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E002 · Easy · Everyone in Engineering's teams
-- solution

SELECT employee_id, full_name, department_id
FROM employees
WHERE department_id IN (SELECT department_id
                        FROM departments
                        WHERE parent_department_id = 2)
ORDER BY employee_id;
