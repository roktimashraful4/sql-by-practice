-- SBP-B02-C04-E025-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E025 · Hard · Quota attainment
-- verification query (not printed; produces a number quoted in the text)

WITH closed AS (
    SELECT l.owner_id,
           date_trunc('quarter', d.closed_on)::date AS quarter_start,
           SUM(d.amount) AS value
    FROM deals AS d
    JOIN leads AS l USING (lead_id)
    GROUP BY 1, 2
)
SELECT MAX(ROUND(100 * COALESCE(c.value, 0) / q.quota, 1)) AS best
FROM owner_quotas AS q
LEFT JOIN closed AS c
       ON c.owner_id = q.owner_id
      AND c.quarter_start = q.quarter_start;
