-- SBP-B02-C04-E022-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E022 · Medium · Individuals in the account column
-- solution

SELECT l.lead_id, l.full_name,
       COALESCE(a.name, '(individual)') AS company
FROM leads AS l
LEFT JOIN accounts AS a ON a.account_id = l.account_id
ORDER BY l.lead_id;
