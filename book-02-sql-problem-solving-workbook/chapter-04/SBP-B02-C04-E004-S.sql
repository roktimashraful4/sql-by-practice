-- SBP-B02-C04-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E004 · Easy · Which company signed?
-- solution

SELECT d.deal_id, d.amount, a.name AS account_name
FROM deals AS d
JOIN leads    AS l ON l.lead_id    = d.lead_id
JOIN accounts AS a ON a.account_id = l.account_id
ORDER BY d.deal_id;
