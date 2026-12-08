-- SBP-B02-C04-E021-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E021 · Medium · Latest lead per account
-- solution

SELECT a.name, MAX(l.created_at) AS latest_lead_at
FROM accounts AS a
LEFT JOIN leads AS l ON l.account_id = a.account_id
GROUP BY a.account_id, a.name
ORDER BY latest_lead_at DESC NULLS LAST, a.name;
