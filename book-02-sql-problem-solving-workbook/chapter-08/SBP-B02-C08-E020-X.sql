-- SBP-B02-C08-E020-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E020 · Hard · Gaps in the pay ladder
-- verification query (not printed; produces a number quoted in the text)

SELECT MAX(step) AS biggest
FROM (SELECT LAG(salary) OVER (PARTITION BY department_id
                               ORDER BY salary DESC, full_name)
             - salary AS step
      FROM employees
      WHERE terminated_on IS NULL) AS t;
