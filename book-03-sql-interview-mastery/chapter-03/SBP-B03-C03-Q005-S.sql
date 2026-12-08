-- SBP-B03-C03-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q005 · Easy · Code · Each person and their manager
-- model answer

SELECT e.staff_id, e.full_name, m.full_name AS manager_name
FROM staff AS e
LEFT JOIN staff AS m ON m.staff_id = e.manager_id
ORDER BY e.staff_id;
