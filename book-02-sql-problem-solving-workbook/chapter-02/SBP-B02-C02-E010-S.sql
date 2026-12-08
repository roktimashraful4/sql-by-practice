-- SBP-B02-C02-E010-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E010 · Easy · Quotas by quarter
-- solution

SELECT quarter_start, owner_id, quota
FROM owner_quotas
ORDER BY quarter_start, quota DESC, owner_id;
