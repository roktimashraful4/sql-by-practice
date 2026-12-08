-- SBP-B02-C05-E002-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E002 · Easy · Accounts that never signed
-- solution

SELECT a.account_id, a.name
FROM accounts AS a
WHERE NOT EXISTS (SELECT 1
                  FROM deals AS d
                  JOIN leads AS l ON l.lead_id = d.lead_id
                  WHERE l.account_id = a.account_id)
ORDER BY a.account_id;
