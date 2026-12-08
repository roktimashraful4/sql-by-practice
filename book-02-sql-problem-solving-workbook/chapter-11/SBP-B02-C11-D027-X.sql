-- SBP-B02-C11-D027-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D027 · Expert · Payroll on New Year's Day, from the wrong end
-- the query as given in the problem

SELECT DISTINCT ON (employee_id) employee_id, effective_from, salary
FROM salary_history
WHERE effective_from <= DATE '2025-01-01'
ORDER BY employee_id, effective_from;
