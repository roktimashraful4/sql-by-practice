-- SBP-B02-C10-E007-P
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E007 · Medium · Covering for Omar
-- additional step of the solution

SELECT lead_id, status
FROM leads
WHERE owner_id = 2 AND status IN ('new', 'working', 'qualified')
ORDER BY lead_id;
