-- SBP-B03-C06-Q005-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q005 · Medium · Code · Second-highest salary in each team
-- model answer

WITH ranked AS (
  SELECT t.team_name, s.full_name, s.salary,
         DENSE_RANK() OVER (PARTITION BY s.team_id ORDER BY s.salary DESC) AS salary_rank
  FROM staff AS s
  JOIN teams AS t ON t.team_id = s.team_id
  WHERE s.left_on IS NULL
    AND s.salary IS NOT NULL
)
SELECT team_name, full_name, salary
FROM ranked
WHERE salary_rank = 2
ORDER BY team_name, full_name;
