-- SBP-B02-C08-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E018 · Hard · Q3 leaderboard
-- solution

WITH q3 AS (
    SELECT q.owner_id,
           COALESCE(SUM(d.amount), 0) AS closed
    FROM owner_quotas AS q
    LEFT JOIN leads AS l ON l.owner_id = q.owner_id
    LEFT JOIN deals AS d ON d.lead_id = l.lead_id
                        AND d.closed_on >= DATE '2025-07-01'
                        AND d.closed_on <  DATE '2025-10-01'
    WHERE q.quarter_start = DATE '2025-07-01'
    GROUP BY q.owner_id
)
SELECT owner_id, closed,
       RANK() OVER (ORDER BY closed DESC) AS rank,
       ROUND(PERCENT_RANK() OVER (ORDER BY closed DESC)::numeric,
             2) AS pct_rank
FROM q3
ORDER BY rank, owner_id;
