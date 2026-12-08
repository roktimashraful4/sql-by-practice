-- SBP-B02-C04-E025-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E025 · Hard · Quota attainment
-- solution

SELECT q.quarter_start, q.owner_id, q.quota,
       COALESCE(c.closed_value, 0) AS closed_value,
       ROUND(100 * COALESCE(c.closed_value, 0) / q.quota, 1) AS attainment_pct
FROM owner_quotas AS q
LEFT JOIN (SELECT l.owner_id,
                  date_trunc('quarter', d.closed_on)::date AS quarter_start,
                  SUM(d.amount) AS closed_value
           FROM deals AS d
           JOIN leads AS l ON l.lead_id = d.lead_id
           GROUP BY l.owner_id, date_trunc('quarter', d.closed_on)) AS c
       ON c.owner_id = q.owner_id
      AND c.quarter_start = q.quarter_start
ORDER BY q.quarter_start, q.owner_id;
