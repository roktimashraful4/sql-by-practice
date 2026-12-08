-- SBP-B03-C06-Q005-X
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q005 · Medium · Code · Second-highest salary in each team
-- the wrong answer the text discusses

SELECT full_name, salary,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM staff
WHERE team_id = 3 AND left_on IS NULL
ORDER BY salary_rank, full_name;
