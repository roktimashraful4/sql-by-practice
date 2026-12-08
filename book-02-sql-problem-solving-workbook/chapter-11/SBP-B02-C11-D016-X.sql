-- SBP-B02-C11-D016-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D016 · Hard · Where did the minutes go?
-- the query as given in the problem

SELECT SUM(duration_min) AS live_minutes
FROM (SELECT duration_min FROM activities WHERE kind = 'call'
      UNION
      SELECT duration_min FROM activities WHERE kind = 'meeting') AS live;
