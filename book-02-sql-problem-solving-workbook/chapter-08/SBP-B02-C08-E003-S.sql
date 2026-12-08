-- SBP-B02-C08-E003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E003 · Medium · Three ways to rank
-- solution

SELECT full_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC, full_name) AS row_number,
       RANK()       OVER (ORDER BY salary DESC)            AS rank,
       DENSE_RANK() OVER (ORDER BY salary DESC)            AS dense_rank
FROM employees
WHERE terminated_on IS NULL
ORDER BY salary DESC, full_name
LIMIT 12;
