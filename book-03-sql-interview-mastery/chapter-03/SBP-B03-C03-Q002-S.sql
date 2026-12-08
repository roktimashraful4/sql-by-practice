-- SBP-B03-C03-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q002 · Easy · Code · Staff with their team names
-- model answer

SELECT s.staff_id, s.full_name, t.team_name
FROM staff AS s
LEFT JOIN teams AS t ON t.team_id = s.team_id
ORDER BY s.staff_id;
