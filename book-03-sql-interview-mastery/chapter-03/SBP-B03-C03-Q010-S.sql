-- SBP-B03-C03-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q010 · Medium · Code · Current headcount for every team
-- model answer

SELECT t.team_name, COUNT(s.staff_id) AS current_staff
FROM teams AS t
LEFT JOIN staff AS s
       ON s.team_id = t.team_id
      AND s.left_on IS NULL
GROUP BY t.team_id, t.team_name
ORDER BY t.team_id;
