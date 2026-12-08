-- SBP-B02-C07-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E007 · Medium · The chain above a new hire
-- solution

WITH RECURSIVE chain AS (
    SELECT m.employee_id, m.full_name, m.title, m.manager_id, 1 AS level
    FROM employees AS z
    JOIN employees AS m ON m.employee_id = z.manager_id
    WHERE z.employee_id = 1026
    UNION ALL
    SELECT e.employee_id, e.full_name, e.title, e.manager_id, c.level + 1
    FROM employees AS e
    JOIN chain AS c ON e.employee_id = c.manager_id
)
SELECT level, employee_id, full_name, title
FROM chain
ORDER BY level;
