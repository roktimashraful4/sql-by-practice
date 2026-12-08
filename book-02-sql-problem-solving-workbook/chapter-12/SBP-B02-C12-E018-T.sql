-- SBP-B02-C12-E018-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E018 · Expert · Commission with a threshold
-- additional step of the solution

WITH q3 AS (
    SELECT l.owner_id, d.amount, q.quota,
           SUM(d.amount) OVER (PARTITION BY l.owner_id
                               ORDER BY d.closed_on, d.deal_id) AS after
    FROM deals AS d
    JOIN leads AS l ON l.lead_id = d.lead_id
    JOIN owner_quotas AS q ON q.owner_id = l.owner_id
        AND q.quarter_start = DATE '2025-07-01'
    WHERE d.closed_on >= DATE '2025-07-01' AND d.closed_on < DATE '2025-10-01'
)
SELECT owner_id, quota, SUM(amount) AS closed,
       ROUND(SUM(below * 0.05 + (amount - below) * 0.08), 2) AS commission
FROM (SELECT owner_id, quota, amount,
             GREATEST(0, LEAST(after, quota) - (after - amount)) AS below
      FROM q3) AS split
GROUP BY owner_id, quota
ORDER BY owner_id;
