-- SBP-B03-C03-Q003-S
-- SQL Interview Mastery (Book 03) · Chapter 03
-- Q003 · Easy · Predict · How many rows from a LEFT JOIN
-- model answer

SELECT COUNT(*) AS result_rows
FROM teams AS t
LEFT JOIN staff AS s ON s.team_id = t.team_id;
