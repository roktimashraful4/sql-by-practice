-- SBP-B02-C11-D020-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D020 · Hard · Ben's team is his bosses
-- the query as given in the problem

WITH RECURSIVE team AS (
    SELECT employee_id, full_name, manager_id FROM employees
    WHERE employee_id = 1002
    UNION ALL
    SELECT e.employee_id, e.full_name, e.manager_id
    FROM employees AS e
    JOIN team AS t ON e.employee_id = t.manager_id
)
SELECT employee_id, full_name FROM team ORDER BY employee_id;
