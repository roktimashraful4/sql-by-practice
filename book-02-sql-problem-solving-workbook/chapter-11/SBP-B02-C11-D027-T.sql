-- SBP-B02-C11-D027-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D027 · Expert · Payroll on New Year's Day, from the wrong end
-- verification query (not printed; produces a number quoted in the text)

SELECT SUM(salary) AS payroll
FROM (SELECT DISTINCT ON (s.employee_id) s.salary
      FROM salary_history AS s
      JOIN employees AS e USING (employee_id)
      WHERE s.effective_from <= DATE '2025-01-01'
        AND (e.terminated_on IS NULL OR e.terminated_on >= DATE '2025-01-01')
      ORDER BY s.employee_id, s.effective_from DESC) AS t;
