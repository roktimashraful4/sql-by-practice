-- SBP-B02-C11-D014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D014 · Hard · Two current salaries
-- solution

SELECT DISTINCT ON (employee_id) employee_id, effective_from, salary
FROM salary_history
ORDER BY employee_id, effective_from DESC;
