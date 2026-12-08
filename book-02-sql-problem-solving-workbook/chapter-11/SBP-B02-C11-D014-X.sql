-- SBP-B02-C11-D014-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D014 · Hard · Two current salaries
-- the query as given in the problem

SELECT employee_id, MAX(effective_from) AS effective_from, salary
FROM salary_history
GROUP BY employee_id, salary
ORDER BY employee_id, effective_from;
