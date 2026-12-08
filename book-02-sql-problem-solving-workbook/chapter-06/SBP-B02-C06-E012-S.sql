-- SBP-B02-C06-E012-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E012 · Medium · IN or EXISTS?
-- solution

SELECT a.account_id, a.name
FROM accounts AS a
WHERE a.account_id IN (SELECT l.account_id
                       FROM leads AS l
                       WHERE l.status = 'won')
ORDER BY a.account_id;
