-- SBP-B02-C01-E016-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 01
-- E016 · Easy · Multi-year contracts
-- solution

SELECT deal_id, lead_id, plan, contract_months
FROM deals
WHERE contract_months > 12
ORDER BY deal_id;
