-- SBP-B02-C03-E006-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E006 · Easy · Current headcount by department
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS total FROM employees WHERE terminated_on IS NULL;
