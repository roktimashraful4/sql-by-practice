-- SBP-B03-C05-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q002 · Easy · Code · Paid above the company average
-- model answer

SELECT staff_id, full_name, salary
FROM staff
WHERE left_on IS NULL
  AND salary > (SELECT AVG(salary)
                FROM staff
                WHERE left_on IS NULL)
ORDER BY salary DESC, staff_id;
