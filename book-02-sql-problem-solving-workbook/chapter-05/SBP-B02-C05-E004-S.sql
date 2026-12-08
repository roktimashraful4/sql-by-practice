-- SBP-B02-C05-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E004 · Easy · Employees with no skills on file
-- solution

SELECT e.employee_id, e.full_name
FROM employees AS e
WHERE e.terminated_on IS NULL
  AND NOT EXISTS (SELECT 1
                  FROM employee_skills AS es
                  WHERE es.employee_id = e.employee_id)
ORDER BY e.employee_id;
