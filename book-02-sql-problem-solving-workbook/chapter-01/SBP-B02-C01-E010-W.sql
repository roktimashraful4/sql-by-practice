-- SBP-B02-C01-E010-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E010 · Easy · A salary band, ends included
-- verification query (not printed; produces a number quoted in the text)

SELECT employee_id FROM employees WHERE salary > 84000 AND salary < 112000;
