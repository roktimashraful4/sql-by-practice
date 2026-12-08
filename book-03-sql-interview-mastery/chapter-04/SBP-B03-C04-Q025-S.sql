-- SBP-B03-C04-Q025-S
-- SQL Interview Mastery (Book 03) · Chapter 04
-- Q025 · Hard · Code · Subtotals and a grand total
-- model answer

SELECT CASE WHEN GROUPING(team_id) = 1 THEN 'all teams'
            ELSE COALESCE(team_id::text, 'no team') END AS team,
       SUM(salary) AS total_salary
FROM staff
WHERE left_on IS NULL
GROUP BY ROLLUP (team_id)
ORDER BY GROUPING(team_id), team_id;
