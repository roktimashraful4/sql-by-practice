-- SBP-B02-C12-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E010 · Expert · Proposing Q1 quotas
-- solution

WITH closed AS (
    SELECT l.owner_id,
           COALESCE(SUM(d.amount) FILTER (
               WHERE d.closed_on >= DATE '2025-07-01'
                 AND d.closed_on <  DATE '2025-10-01'), 0) AS q3,
           COALESCE(SUM(d.amount) FILTER (
               WHERE d.closed_on >= DATE '2025-10-01'
                 AND d.closed_on <  DATE '2026-01-01'), 0) AS q4
    FROM leads AS l
    LEFT JOIN deals AS d ON d.lead_id = l.lead_id
    WHERE l.owner_id IS NOT NULL
    GROUP BY l.owner_id
),
base AS (
    SELECT q.owner_id, q.quota AS q4_quota,
           (COALESCE(c.q3, 0) + COALESCE(c.q4, 0)) / 2 AS avg_closed
    FROM owner_quotas AS q
    LEFT JOIN closed AS c ON c.owner_id = q.owner_id
    WHERE q.quarter_start = DATE '2025-10-01'
)
SELECT owner_id, q4_quota,
       ROUND(avg_closed, 2) AS avg_closed,
       ROUND(avg_closed * 1.10, -3) AS raw_proposal,
       LEAST(GREATEST(ROUND(avg_closed * 1.10, -3),
                      ROUND(q4_quota * 0.80, -3)),
             ROUND(q4_quota * 1.30, -3)) AS proposal,
       LEAST(GREATEST(ROUND(avg_closed * 1.10, -3),
                      ROUND(q4_quota * 0.80, -3)),
             ROUND(q4_quota * 1.30, -3)) - q4_quota AS change_vs_q4
FROM base
ORDER BY owner_id;
