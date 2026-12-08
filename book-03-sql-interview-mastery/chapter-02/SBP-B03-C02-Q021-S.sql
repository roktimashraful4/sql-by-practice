-- SBP-B03-C02-Q021-S
-- SQL Interview Mastery (Book 03) · Chapter 02
-- Q021 · Hard · Predict · Grouping by a column with NULLs
-- model answer

SELECT team_id, COUNT(*) AS staff
FROM staff
GROUP BY team_id
ORDER BY team_id;
