-- SBP-B02-C10-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E004 · Easy · The status that doesn't exist
-- solution

UPDATE leads
SET status = 'lost'
WHERE lead_id = 2023
RETURNING lead_id, status;
