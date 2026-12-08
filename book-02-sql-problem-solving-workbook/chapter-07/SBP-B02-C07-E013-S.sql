-- SBP-B02-C07-E013-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E013 · Hard · Span of control
-- solution

WITH RECURSIVE current_staff AS (
    SELECT * FROM employees WHERE terminated_on IS NULL
),
pairs AS (
    SELECT manager_id AS boss, employee_id, 1 AS depth
    FROM current_staff
    WHERE manager_id IS NOT NULL
    UNION ALL
    SELECT p.boss, e.employee_id, p.depth + 1
    FROM pairs AS p
    JOIN current_staff AS e ON e.manager_id = p.employee_id
)
SELECT p.boss AS manager_id, m.full_name,
       COUNT(*) FILTER (WHERE p.depth = 1) AS direct,
       COUNT(*) AS total
FROM pairs AS p
JOIN employees AS m ON m.employee_id = p.boss
GROUP BY p.boss, m.full_name
ORDER BY total DESC, manager_id;
