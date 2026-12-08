-- SBP-B03-C02-Q012-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q012 · Easy · Predict · COUNT(*) and COUNT(salary)
-- model answer

SELECT COUNT(*) AS all_rows,
       COUNT(salary) AS with_salary,
       COUNT(DISTINCT salary) AS distinct_salaries
FROM staff;
