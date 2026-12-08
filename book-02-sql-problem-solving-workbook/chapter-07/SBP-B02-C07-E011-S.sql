-- SBP-B02-C07-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E011 · Medium · Salary on New Year's Day
-- solution

WITH asof AS (
    SELECT DISTINCT ON (employee_id) employee_id, salary
    FROM salary_history
    WHERE effective_from <= DATE '2025-01-01'
    ORDER BY employee_id, effective_from DESC
)
SELECT e.employee_id, e.full_name, a.salary AS salary_2025_01_01
FROM employees AS e
JOIN asof AS a ON a.employee_id = e.employee_id
WHERE e.terminated_on IS NULL
ORDER BY e.employee_id;
