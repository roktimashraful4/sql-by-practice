-- SBP-B02-C11-D004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D004 · Medium · A win rate of zero
-- solution

SELECT source,
       COUNT(*) FILTER (WHERE status = 'won') AS won,
       COUNT(*) FILTER (WHERE status IN ('won', 'lost')) AS decided,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'won')
             / NULLIF(COUNT(*) FILTER (WHERE status IN ('won', 'lost')), 0), 1)
           AS win_rate_pct
FROM leads
GROUP BY source
ORDER BY source;
