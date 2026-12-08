-- SBP-B02-A-X001
-- SQL Problem Solving Workbook (Book 02) · Appendix A
-- A · a setup check
-- additional step of the solution

SELECT (SELECT COUNT(*) FROM leads)                      AS leads,
       (SELECT COUNT(*) FROM activities)                 AS activities,
       (SELECT SUM(amount) FROM deals)                   AS signed,
       (SELECT COUNT(*) FROM employees)                  AS employees,
       (SELECT SUM(salary) FROM employees
        WHERE terminated_on IS NULL)                     AS payroll,
       (SELECT COUNT(*) FROM orders)                     AS orders;
