-- SBP-B02-C08-E016-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E016 · Hard · Perfect-attendance streaks
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS perfect
FROM (SELECT employee_id
      FROM attendance
      GROUP BY employee_id
      HAVING COUNT(*) = 10) AS t;
