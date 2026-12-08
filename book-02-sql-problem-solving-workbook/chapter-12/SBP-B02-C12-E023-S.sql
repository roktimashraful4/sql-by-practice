-- SBP-B02-C12-E023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E023 · Expert · The cost of a pay floor
-- solution

WITH staff AS (
    SELECT employee_id, full_name, department_id, salary
    FROM employees
    WHERE terminated_on IS NULL AND employment_type = 'full_time'
),
medians AS (
    SELECT department_id,
           ROUND((0.9 * percentile_cont(0.5)
                        WITHIN GROUP (ORDER BY salary))::numeric) AS floor
    FROM staff
    GROUP BY department_id
)
SELECT s.department_id, s.full_name, s.salary, m.floor,
       m.floor - s.salary AS raise
FROM staff AS s
JOIN medians AS m ON m.department_id = s.department_id
WHERE s.salary < m.floor
ORDER BY s.department_id, s.full_name;
