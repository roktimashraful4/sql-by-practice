-- SBP-B02-C08-E017-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E017 · Hard · Every raise, and the biggest
-- verification query (not printed; produces a number quoted in the text)

SELECT ROUND(MAX(pct), 1) AS top
FROM (SELECT 100.0 * (salary - LAG(salary) OVER w) / LAG(salary) OVER w
             AS pct
      FROM salary_history
      WINDOW w AS (PARTITION BY employee_id ORDER BY effective_from)) AS t;
