-- SBP-B02-C06-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 06
-- E016 · Medium · Bigger than every growth deal
-- solution

SELECT deal_id, plan, amount
FROM deals
WHERE amount > ALL (SELECT amount FROM deals WHERE plan = 'growth')
ORDER BY amount DESC;
