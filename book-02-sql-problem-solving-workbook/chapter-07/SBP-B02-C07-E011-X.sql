-- SBP-B02-C07-E011-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 07
-- E011 · Medium · Salary on New Year's Day
-- verification query (not printed; produces a number quoted in the text)

SELECT salary AS salary_2025_01_01 FROM salary_history
WHERE employee_id = 1004 AND effective_from <= DATE '2025-01-01'
ORDER BY effective_from DESC LIMIT 1;
