-- SBP-B02-C11-D020-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D020 · Hard · Ben's team is his bosses
-- solution

WITH RECURSIVE team AS (
    SELECT employee_id, full_name FROM employees WHERE employee_id = 1002
    UNION ALL
    SELECT e.employee_id, e.full_name
    FROM employees AS e
    JOIN team AS t ON e.manager_id = t.employee_id
)
SELECT employee_id, full_name
FROM team
WHERE employee_id <> 1002
ORDER BY employee_id;
