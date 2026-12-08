-- SBP-B02-C11-D023-T
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D023 · Expert · Every won lead is worth the same
-- additional step of the solution

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C11-D023-X
UPDATE leads AS l
SET est_value = d.amount
FROM deals AS d
WHERE l.status = 'won'
RETURNING l.lead_id, l.est_value;
-- from SBP-B02-C11-D023-S
UPDATE leads AS l
SET est_value = d.amount
FROM deals AS d
WHERE d.lead_id = l.lead_id
  AND l.status = 'won';

-- This step
SELECT COUNT(*) AS won_leads,
       COUNT(*) FILTER (WHERE l.est_value = d.amount) AS matching
FROM leads AS l
JOIN deals AS d ON d.lead_id = l.lead_id
WHERE l.status = 'won';
