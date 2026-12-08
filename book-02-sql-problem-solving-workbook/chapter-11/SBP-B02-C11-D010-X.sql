-- SBP-B02-C11-D010-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D010 · Hard · The accounts that vanished
-- the query as given in the problem

SELECT a.account_id, a.name, COALESCE(SUM(d.amount), 0) AS q4_signed
FROM accounts AS a
LEFT JOIN leads AS l ON l.account_id = a.account_id
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
WHERE d.closed_on >= DATE '2025-10-01'
GROUP BY a.account_id, a.name
ORDER BY a.account_id;
