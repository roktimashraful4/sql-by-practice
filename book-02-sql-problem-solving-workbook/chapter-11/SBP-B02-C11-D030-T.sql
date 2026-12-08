-- SBP-B02-C11-D030-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D030 · Expert · Quota attainment for half the team
-- verification query (not printed; produces a number quoted in the text)

SELECT SUM(d.amount) AS total
FROM deals AS d
JOIN leads AS l USING (lead_id)
WHERE d.closed_on >= DATE '2025-10-01'
  AND d.closed_on <  DATE '2026-01-01'
  AND l.owner_id IS NOT NULL;
