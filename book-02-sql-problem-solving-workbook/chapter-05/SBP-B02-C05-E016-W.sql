-- SBP-B02-C05-E016-W
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E016 · Medium · When NOT IN finds nobody
-- the query as given in the problem

SELECT owner_id, name FROM owners
WHERE owner_id NOT IN (SELECT owner_id FROM leads);
