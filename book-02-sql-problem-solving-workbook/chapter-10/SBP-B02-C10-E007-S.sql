-- SBP-B02-C10-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 10
-- E007 · Medium · Covering for Omar
-- solution

WITH moved AS (
    UPDATE leads
    SET owner_id = 3
    WHERE owner_id = 2 AND status IN ('new', 'working', 'qualified')
    RETURNING lead_id, owner_id
)
SELECT lead_id, owner_id
FROM moved
ORDER BY lead_id;
