-- SBP-B02-C12-E023-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E023 · Expert · The cost of a pay floor
-- additional step of the solution

WITH staff AS (
    SELECT full_name, department_id, salary FROM employees
    WHERE terminated_on IS NULL AND employment_type = 'full_time'
),
medians AS (
    SELECT department_id,
           ROUND((0.9 * percentile_cont(0.5)
                        WITHIN GROUP (ORDER BY salary))::numeric) AS floor
    FROM staff GROUP BY department_id
)
SELECT s.department_id, COUNT(*) AS people_raised,
       SUM(m.floor - s.salary) AS annual_cost
FROM staff AS s JOIN medians AS m ON m.department_id = s.department_id
WHERE s.salary < m.floor
GROUP BY s.department_id
ORDER BY s.department_id;
