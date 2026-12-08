-- SBP-B02-C11-D011-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 11
-- D011 · Hard · More money than was signed
-- the query as given in the problem

SELECT a.account_id,
       SUM(d.amount) AS signed,
       COUNT(act.activity_id) AS activities
FROM accounts AS a
JOIN leads AS l ON l.account_id = a.account_id
LEFT JOIN deals AS d ON d.lead_id = l.lead_id
LEFT JOIN activities AS act ON act.lead_id = l.lead_id
GROUP BY a.account_id
ORDER BY a.account_id;
