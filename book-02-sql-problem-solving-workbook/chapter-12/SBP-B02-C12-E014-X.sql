-- SBP-B02-C12-E014-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 12
-- E014 · Expert · What each customer is worth
-- verification query (not printed; produces a number quoted in the text)

SELECT (SELECT SUM(amount) FROM payments WHERE status = 'succeeded')
     - (SELECT SUM(amount) FROM refunds WHERE status = 'succeeded') AS net;
