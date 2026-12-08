-- SBP-B02-C02-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E011 · Easy · Deals by monthly value
-- solution

SELECT deal_id, amount, contract_months,
       ROUND(amount / contract_months, 2) AS monthly_value
FROM deals
ORDER BY monthly_value DESC, deal_id;
