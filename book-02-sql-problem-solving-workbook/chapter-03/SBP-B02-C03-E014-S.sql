-- SBP-B02-C03-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E014 · Medium · Win rate by source
-- solution

SELECT source,
       COUNT(*)                               AS leads,
       COUNT(*) FILTER (WHERE status = 'won') AS won,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'won')
             / COUNT(*), 1)                   AS win_rate_pct
FROM leads
GROUP BY source
ORDER BY win_rate_pct DESC, source;
