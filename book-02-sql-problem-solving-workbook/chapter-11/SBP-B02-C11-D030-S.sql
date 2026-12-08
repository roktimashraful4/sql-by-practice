-- SBP-B02-C11-D030-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D030 · Expert · Quota attainment for half the team
-- solution

SELECT q.owner_id, q.quota,
       COALESCE(SUM(d.amount), 0) AS q4_closed,
       ROUND(100 * COALESCE(SUM(d.amount), 0) / q.quota) AS pct
FROM owner_quotas AS q
LEFT JOIN leads AS l ON l.owner_id = q.owner_id
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
                    AND d.closed_on >= DATE '2025-10-01'
                    AND d.closed_on <  DATE '2026-01-01'
WHERE q.quarter_start = DATE '2025-10-01'
GROUP BY q.owner_id, q.quota
ORDER BY q.owner_id;
