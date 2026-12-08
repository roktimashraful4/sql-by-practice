-- SBP-B02-C06-E012-S2
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E012 · Medium · IN or EXISTS?
-- additional step of the solution

SELECT COUNT(*) AS same_answer
FROM accounts AS a
WHERE EXISTS (SELECT 1 FROM leads AS l
              WHERE l.account_id = a.account_id AND l.status = 'won');
