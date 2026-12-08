-- SBP-B03-C03-Q020-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q020 · Medium · Code · Teammates on the same salary
-- model answer

SELECT a.team_id,
       a.full_name AS person_a,
       b.full_name AS person_b,
       a.salary
FROM staff AS a
JOIN staff AS b ON b.team_id = a.team_id
               AND b.salary = a.salary
               AND a.staff_id < b.staff_id
ORDER BY a.team_id, a.staff_id;
