-- SBP-B02-C11-D027-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D027 · Expert · Payroll on New Year's Day, from the wrong end
-- solution

SELECT DISTINCT ON (s.employee_id) s.employee_id, s.effective_from, s.salary
FROM salary_history AS s
JOIN employees AS e ON e.employee_id = s.employee_id
WHERE s.effective_from <= DATE '2025-01-01'
  AND (e.terminated_on IS NULL OR e.terminated_on >= DATE '2025-01-01')
ORDER BY s.employee_id, s.effective_from DESC;
