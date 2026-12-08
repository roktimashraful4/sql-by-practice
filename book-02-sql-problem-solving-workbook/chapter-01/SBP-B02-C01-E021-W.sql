-- SBP-B02-C01-E021-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E021 · Medium · Everyone except Granite Bank
-- the query as given in the problem

SELECT (SELECT COUNT(*) FROM leads WHERE account_id IS DISTINCT FROM 108)
     - (SELECT COUNT(*) FROM leads WHERE account_id <> 108) AS missing;
