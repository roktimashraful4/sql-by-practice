-- SBP-B02-C11-D005-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D005 · Medium · August is missing a day
-- the query as given in the problem

SELECT COUNT(*) AS august_leads
FROM leads
WHERE created_at BETWEEN '2025-08-01' AND '2025-08-31';
