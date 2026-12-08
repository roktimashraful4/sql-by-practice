-- SBP-B03-C06-Q002-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q002 · Easy · Predict · Three ranking functions, one tie
-- model answer

SELECT staff_id, full_name, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC, staff_id) AS row_number,
       RANK()       OVER (ORDER BY salary DESC) AS rank,
       DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank
FROM staff
WHERE team_id = 1 AND left_on IS NULL
ORDER BY salary DESC, staff_id;
