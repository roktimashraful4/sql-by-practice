-- SBP-B02-C03-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E021 · Medium · Win rate per account, safely
-- solution

SELECT account_id,
       COUNT(*) FILTER (WHERE status = 'won')            AS won,
       COUNT(*) FILTER (WHERE status IN ('won', 'lost')) AS closed,
       ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'won')
             / NULLIF(COUNT(*) FILTER (WHERE status IN ('won', 'lost')), 0),
             1) AS win_rate_pct
FROM leads
WHERE account_id IS NOT NULL
GROUP BY account_id
ORDER BY account_id;
