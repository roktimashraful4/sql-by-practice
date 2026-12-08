-- SBP-B03-C03-Q002-X
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q002 · Easy · Code · Staff with their team names
-- the wrong answer the text discusses

SELECT COUNT(*) AS staff_rows
FROM staff AS s
JOIN teams AS t ON t.team_id = s.team_id;
