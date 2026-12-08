-- SBP-B02-C07-E012-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E012 · Medium · The 2025 raise
-- verification query (not printed; produces a number quoted in the text)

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
)
SELECT COUNT(*) AS no_raise
FROM employees AS e
JOIN before AS b USING (employee_id)
JOIN after AS a USING (employee_id)
WHERE e.terminated_on IS NULL
  AND a.salary = b.salary;
