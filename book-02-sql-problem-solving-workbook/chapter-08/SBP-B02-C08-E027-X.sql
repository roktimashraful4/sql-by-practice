-- SBP-B02-C08-E027-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E027 · Expert · The day they made quota
-- verification query (not printed; produces a number quoted in the text)

WITH q3 AS (
    SELECT l.owner_id, SUM(d.amount) AS closed
    FROM deals AS d
    JOIN leads AS l USING (lead_id)
    WHERE d.closed_on >= DATE '2025-07-01'
      AND d.closed_on <  DATE '2025-10-01'
    GROUP BY l.owner_id
)
SELECT COUNT(*) AS made
FROM owner_quotas AS q
JOIN q3 USING (owner_id)
WHERE q.quarter_start = DATE '2025-07-01'
  AND q3.closed >= q.quota;
