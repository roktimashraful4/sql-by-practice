-- SBP-B02-C11-D030-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D030 · Expert · Quota attainment for half the team
-- the query as given in the problem

SELECT q.owner_id, q.quota, SUM(d.amount) AS q4_closed,
       ROUND(100 * SUM(d.amount) / q.quota) AS pct
FROM owner_quotas AS q
JOIN leads AS l ON l.owner_id = q.owner_id
JOIN deals AS d ON d.lead_id = l.lead_id
WHERE d.closed_on >= DATE '2025-10-01'
GROUP BY q.owner_id, q.quota
ORDER BY q.owner_id, q.quota;
