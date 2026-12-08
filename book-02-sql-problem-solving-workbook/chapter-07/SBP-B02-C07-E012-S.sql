-- SBP-B02-C07-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E012 · Medium · The 2025 raise
-- solution

WITH before AS (
    SELECT DISTINCT ON (employee_id) employee_id, salary
    FROM salary_history
    WHERE effective_from <= DATE '2025-03-31'
    ORDER BY employee_id, effective_from DESC
),
after AS (
    SELECT DISTINCT ON (employee_id) employee_id, salary
    FROM salary_history
    WHERE effective_from <= DATE '2025-04-01'
    ORDER BY employee_id, effective_from DESC
),
raises AS (
    SELECT e.department_id,
           100.0 * (a.salary - b.salary) / b.salary AS pct
    FROM employees AS e
    JOIN before AS b ON b.employee_id = e.employee_id
    JOIN after  AS a ON a.employee_id = e.employee_id
    WHERE e.terminated_on IS NULL
)
SELECT department_id,
       COUNT(*) AS people,
       ROUND(AVG(pct), 1) AS avg_raise_pct,
       COUNT(*) FILTER (WHERE pct = 0) AS no_raise
FROM raises
GROUP BY department_id
ORDER BY department_id;
