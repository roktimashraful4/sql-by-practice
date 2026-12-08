-- SBP-B02-C07-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E005 · Medium · Everyone under the VP of Engineering
-- solution

WITH RECURSIVE reports AS (
    SELECT employee_id, full_name, 1 AS depth
    FROM employees
    WHERE manager_id = 1002
    UNION ALL
    SELECT e.employee_id, e.full_name, r.depth + 1
    FROM employees AS e
    JOIN reports   AS r ON e.manager_id = r.employee_id
)
SELECT employee_id, full_name, depth
FROM reports
ORDER BY depth, employee_id;
