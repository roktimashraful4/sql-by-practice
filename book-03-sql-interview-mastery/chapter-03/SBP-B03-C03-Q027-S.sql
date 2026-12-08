-- SBP-B03-C03-Q027-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q027 · Hard · Code · Your manager's manager
-- model answer

SELECT e.full_name,
       m.full_name AS manager_name,
       mm.full_name AS skip_level_name
FROM staff AS e
LEFT JOIN staff AS m ON m.staff_id = e.manager_id
LEFT JOIN staff AS mm ON mm.staff_id = m.manager_id
ORDER BY e.staff_id;
