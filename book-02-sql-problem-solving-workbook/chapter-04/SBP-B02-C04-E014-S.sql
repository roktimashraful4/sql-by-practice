-- SBP-B02-C04-E014-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E014 · Medium · Leads and deals per account
-- solution

SELECT a.account_id, a.name,
       COUNT(l.lead_id) AS leads,
       COUNT(d.deal_id) AS deals
FROM accounts AS a
LEFT JOIN leads AS l ON l.account_id = a.account_id
LEFT JOIN deals AS d ON d.lead_id    = l.lead_id
GROUP BY a.account_id, a.name
ORDER BY a.account_id;
