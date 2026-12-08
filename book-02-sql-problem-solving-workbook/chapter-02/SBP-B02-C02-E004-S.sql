-- SBP-B02-C02-E004-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E004 · Easy · Biggest deals
-- solution

SELECT deal_id, plan, amount
FROM deals
ORDER BY amount DESC, deal_id;
