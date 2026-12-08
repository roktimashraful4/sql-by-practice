-- SBP-B02-C10-E004-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E004 · Easy · The status that doesn't exist
-- the query as given in the problem
-- This statement is expected to FAIL; the book prints the error it raises.

UPDATE leads SET status = 'disqualified' WHERE lead_id = 2023;
