-- SBP-B02-C05-E006-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E006 · Easy · Missing Q3 quotas
-- solution

SELECT o.owner_id, o.name
FROM owners AS o
WHERE NOT EXISTS (SELECT 1
                  FROM owner_quotas AS q
                  WHERE q.owner_id = o.owner_id
                    AND q.quarter_start = DATE '2025-07-01')
ORDER BY o.owner_id;
