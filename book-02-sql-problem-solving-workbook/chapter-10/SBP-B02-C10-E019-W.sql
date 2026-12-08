-- SBP-B02-C10-E019-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E019 · Expert · Undoing a bad script
-- the query as given in the problem

UPDATE leads SET status = 'working' WHERE source = 'web' AND status = 'new';
