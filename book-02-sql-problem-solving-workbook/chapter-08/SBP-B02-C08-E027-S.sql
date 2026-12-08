-- SBP-B02-C08-E027-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E027 · Expert · The day they made quota
-- solution

WITH q3_deals AS (
    SELECT l.owner_id, d.deal_id, d.closed_on, d.amount,
           SUM(d.amount) OVER (PARTITION BY l.owner_id
                               ORDER BY d.closed_on, d.deal_id) AS running
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    WHERE d.closed_on >= DATE '2025-07-01' AND d.closed_on < DATE '2025-10-01'
)
SELECT q.owner_id, q.quota,
       COALESCE(SUM(x.amount), 0) AS q3_closed,
       MIN(x.closed_on) FILTER (WHERE x.running >= q.quota) AS made_quota_on
FROM owner_quotas AS q
LEFT JOIN q3_deals AS x ON x.owner_id = q.owner_id
WHERE q.quarter_start = DATE '2025-07-01'
GROUP BY q.owner_id, q.quota
ORDER BY q.owner_id;
