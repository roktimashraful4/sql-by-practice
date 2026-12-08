-- SBP-B02-C08-E001-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E001 · Easy · Numbering each lead's activities
-- solution

SELECT lead_id, activity_id, happened_at,
       ROW_NUMBER() OVER (PARTITION BY lead_id
                          ORDER BY happened_at, activity_id) AS touch_no
FROM activities
ORDER BY lead_id, touch_no;
