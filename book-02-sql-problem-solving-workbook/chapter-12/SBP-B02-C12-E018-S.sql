-- SBP-B02-C12-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E018 · Expert · Commission with a threshold
-- solution

WITH q3 AS (
    SELECT l.owner_id, d.deal_id, d.closed_on, d.amount, q.quota,
           SUM(d.amount) OVER (PARTITION BY l.owner_id
                               ORDER BY d.closed_on, d.deal_id) AS after
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    JOIN owner_quotas AS q ON q.owner_id = l.owner_id
        AND q.quarter_start = DATE '2025-07-01'
    WHERE d.closed_on >= DATE '2025-07-01' AND d.closed_on < DATE '2025-10-01'
),
split AS (
    SELECT owner_id, deal_id, closed_on, amount, quota,
           GREATEST(0, LEAST(after, quota) - (after - amount)) AS below_quota
    FROM q3
)
SELECT owner_id, deal_id, closed_on, amount,
       below_quota,
       amount - below_quota AS above_quota,
       ROUND(below_quota * 0.05 + (amount - below_quota) * 0.08,
             2) AS commission
FROM split
ORDER BY owner_id, closed_on;
