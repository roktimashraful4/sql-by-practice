-- SBP-B03-C06-Q008-S
-- SQL Interview Mastery (Book 03) · Chapter 06
-- Q008 · Medium · Debug · A window function in WHERE
-- model answer

SELECT team_id, full_name, salary
FROM (SELECT team_id, full_name, salary,
             ROW_NUMBER() OVER (PARTITION BY team_id
                                ORDER BY salary DESC NULLS LAST, staff_id) AS rn
      FROM staff
      WHERE left_on IS NULL
        AND team_id IS NOT NULL) AS ranked
WHERE rn = 1
ORDER BY team_id;
