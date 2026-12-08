-- SBP-B02-C11-D023-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D023 · Expert · Every won lead is worth the same
-- the query as given in the problem

UPDATE leads AS l
SET est_value = d.amount
FROM deals AS d
WHERE l.status = 'won'
RETURNING l.lead_id, l.est_value;
