-- SBP-B02-C11-D001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D001 · Medium · Nobody is a manager?
-- solution

SELECT e.full_name
FROM employees AS e
WHERE NOT EXISTS (SELECT 1 FROM employees AS r
                  WHERE r.manager_id = e.employee_id)
ORDER BY e.full_name;
