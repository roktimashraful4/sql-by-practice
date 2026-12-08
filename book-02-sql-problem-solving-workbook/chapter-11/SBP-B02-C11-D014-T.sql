-- SBP-B02-C11-D014-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D014 · Hard · Two current salaries
-- verification query (not printed; produces a number quoted in the text)

SELECT SUM(s.salary) AS payroll
FROM (SELECT DISTINCT ON (employee_id) employee_id, salary
      FROM salary_history
      ORDER BY employee_id, effective_from DESC) AS s
JOIN employees AS e USING (employee_id)
WHERE e.terminated_on IS NULL;
