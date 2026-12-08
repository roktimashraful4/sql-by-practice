-- SBP-B02-C11-D019-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D019 · Hard · Two departments, all the payroll
-- verification query (not printed; produces a number quoted in the text)

SELECT ROUND(100.0 * SUM(salary) FILTER (WHERE department_id IN (3, 4))
             / SUM(salary), 1) AS combined
FROM employees
WHERE terminated_on IS NULL;
