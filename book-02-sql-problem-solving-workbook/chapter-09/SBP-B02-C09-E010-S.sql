-- SBP-B02-C09-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E010 · Medium · Hour by hour
-- solution

SELECT EXTRACT(HOUR FROM happened_at)::int AS hour,
       COUNT(*) FILTER (WHERE kind = 'call')    AS calls,
       COUNT(*) FILTER (WHERE kind = 'email')   AS emails,
       COUNT(*) FILTER (WHERE kind = 'meeting') AS meetings
FROM activities
GROUP BY EXTRACT(HOUR FROM happened_at)
ORDER BY hour;
