-- SBP-B02-C11-D003-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D003 · Medium · Open leads that are closed
-- the query as given in the problem

SELECT lead_id, source, status
FROM leads
WHERE status IN ('new', 'working', 'qualified')
  AND source = 'web' OR source = 'referral'
ORDER BY lead_id;
