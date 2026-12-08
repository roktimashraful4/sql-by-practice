-- SBP-B02-C11-D004-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D004 · Medium · A win rate of zero
-- the query as given in the problem

SELECT source,
       COUNT(*) FILTER (WHERE status = 'won')
       / COUNT(*) FILTER (WHERE status IN ('won', 'lost')) AS win_rate
FROM leads
GROUP BY source
ORDER BY source;
