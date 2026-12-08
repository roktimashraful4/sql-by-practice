-- SBP-B02-C11-D003-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D003 · Medium · Open leads that are closed
-- solution

SELECT lead_id, source, status
FROM leads
WHERE status IN ('new', 'working', 'qualified')
  AND source IN ('web', 'referral')
ORDER BY lead_id;
