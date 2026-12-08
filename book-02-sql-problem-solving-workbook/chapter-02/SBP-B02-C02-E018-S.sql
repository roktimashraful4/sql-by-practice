-- SBP-B02-C02-E018-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E018 · Medium · Pipeline order
-- solution

SELECT lead_id, status, created_at
FROM leads
ORDER BY CASE status
           WHEN 'new'       THEN 1
           WHEN 'working'   THEN 2
           WHEN 'qualified' THEN 3
           WHEN 'won'       THEN 4
           WHEN 'lost'      THEN 5
         END,
         created_at, lead_id;
