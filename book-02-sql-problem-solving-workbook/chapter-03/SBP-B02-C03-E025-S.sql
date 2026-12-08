-- SBP-B02-C03-E025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E025 · Hard · Subtotals and a grand total
-- solution

SELECT department_id,
       CASE WHEN GROUPING(employment_type) = 1 THEN 'All types'
            ELSE employment_type END AS employment_type,
       SUM(salary) AS payroll
FROM employees
WHERE terminated_on IS NULL
GROUP BY ROLLUP (department_id, employment_type)
ORDER BY GROUPING(department_id), department_id,
         GROUPING(employment_type), employment_type;
