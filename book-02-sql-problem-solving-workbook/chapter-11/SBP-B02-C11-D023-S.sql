-- SBP-B02-C11-D023-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D023 · Expert · Every won lead is worth the same
-- solution

-- Setup: earlier steps this one depends on. Run in a scratch database,
-- or reload the data afterward with setup.sql.
-- from SBP-B02-C11-D023-X
UPDATE leads AS l
SET est_value = d.amount
FROM deals AS d
WHERE l.status = 'won'
RETURNING l.lead_id, l.est_value;

-- This step
UPDATE leads AS l
SET est_value = d.amount
FROM deals AS d
WHERE d.lead_id = l.lead_id
  AND l.status = 'won';
