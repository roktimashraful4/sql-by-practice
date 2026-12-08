-- SBP-B02-C12-E010-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E010 · Expert · Proposing Q1 quotas
-- verification query (not printed; produces a number quoted in the text)

WITH avg_closed AS (
    SELECT l.owner_id, COALESCE(SUM(d.amount), 0) / 2 AS value
    FROM leads AS l
    LEFT JOIN deals AS d ON d.lead_id = l.lead_id
    WHERE l.owner_id IS NOT NULL
    GROUP BY l.owner_id
)
SELECT COUNT(*) AS at_floor
FROM owner_quotas AS q
LEFT JOIN avg_closed AS c USING (owner_id)
WHERE q.quarter_start = DATE '2025-10-01'
  AND ROUND(COALESCE(c.value, 0) * 1.10, -3) < ROUND(q.quota * 0.80, -3);
