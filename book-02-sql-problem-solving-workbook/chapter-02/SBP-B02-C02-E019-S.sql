-- SBP-B02-C02-E019-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 02
-- E019 · Medium · Why lumen labs comes last
-- solution

SELECT account_id, name
FROM accounts
ORDER BY LOWER(name), account_id;
