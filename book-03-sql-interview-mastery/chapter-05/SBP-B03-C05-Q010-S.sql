-- SBP-B03-C05-Q010-S
-- SQL Interview Mastery (Book 03) · Chapter 05
-- Q010 · Medium · Code · Paid above their team's average
-- model answer

SELECT s.full_name, s.team_id, s.salary
FROM staff AS s
WHERE s.left_on IS NULL
  AND s.salary > (SELECT AVG(t.salary)
                  FROM staff AS t
                  WHERE t.team_id = s.team_id
                    AND t.left_on IS NULL)
ORDER BY s.team_id, s.salary DESC;
