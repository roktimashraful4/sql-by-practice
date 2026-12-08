-- SBP-B02-C07-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E018 · Hard · The closest common manager
-- solution

WITH RECURSIVE up AS (
    SELECT e.employee_id AS start, e.manager_id AS boss, 1 AS level
    FROM employees AS e
    WHERE e.employee_id IN (1026, 1011)
    UNION ALL
    SELECT u.start, m.manager_id, u.level + 1
    FROM up AS u
    JOIN employees AS m ON m.employee_id = u.boss
    WHERE m.manager_id IS NOT NULL
),
shared AS (
    SELECT boss, MAX(level) AS worst_level
    FROM up
    GROUP BY boss
    HAVING COUNT(DISTINCT start) = 2
)
SELECT e.employee_id, e.full_name, e.title
FROM shared AS s
JOIN employees AS e ON e.employee_id = s.boss
ORDER BY s.worst_level, e.employee_id
LIMIT 1;
