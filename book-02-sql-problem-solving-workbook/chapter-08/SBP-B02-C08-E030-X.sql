-- SBP-B02-C08-E030-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E030 · Expert · Hours this week versus last
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS unknown_weeks
FROM (SELECT employee_id, date_trunc('week', work_date) AS week_start
      FROM attendance
      GROUP BY 1, 2
      HAVING COUNT(*) <> COUNT(check_out)) AS t;
