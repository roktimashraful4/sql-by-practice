-- SBP-B02-C08-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E005 · Medium · Signed value to date
-- solution

SELECT deal_id, closed_on, amount,
       SUM(amount) OVER (ORDER BY closed_on, deal_id) AS signed_to_date
FROM deals
ORDER BY closed_on, deal_id;
