-- SBP-B03-C06-Q007-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q007 · Medium · Debug · The report that changes its mind
-- model answer

WITH ranked AS (
  SELECT team_id, full_name, salary,
         RANK() OVER (PARTITION BY team_id ORDER BY salary) AS pay_rank
  FROM staff
  WHERE left_on IS NULL
    AND team_id IS NOT NULL
    AND salary IS NOT NULL
)
SELECT team_id, full_name, salary
FROM ranked
WHERE pay_rank = 1
ORDER BY team_id, full_name;
