-- SBP-B02-C09-E017-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E017 · Hard · Hiring cohorts and who stayed
-- solution

SELECT EXTRACT(YEAR FROM hired_on)::int AS hire_year,
       COUNT(*) AS hired,
       COUNT(*) FILTER (WHERE terminated_on IS NULL) AS still_here,
       ROUND(100.0 * COUNT(*) FILTER (WHERE terminated_on IS NULL) / COUNT(*))
           AS retention_pct,
       ROUND(AVG((COALESCE(terminated_on, DATE '2026-03-31')
                  - hired_on) / 365.25), 1)
           AS avg_tenure_years
FROM employees
GROUP BY EXTRACT(YEAR FROM hired_on)
ORDER BY hire_year;
