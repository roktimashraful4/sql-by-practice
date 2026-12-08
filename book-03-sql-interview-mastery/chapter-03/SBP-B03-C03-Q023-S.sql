-- SBP-B03-C03-Q023-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q023 · Medium · Code · Earns more than their manager
-- model answer

SELECT e.full_name,
       e.salary,
       m.full_name AS manager_name,
       m.salary AS manager_salary
FROM staff AS e
JOIN staff AS m ON m.staff_id = e.manager_id
WHERE e.salary > m.salary
ORDER BY e.staff_id;
