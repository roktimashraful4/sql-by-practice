-- SBP-B02-C03-E009-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 03
-- E009 · Easy · Accounts with at least one lead
-- solution

SELECT COUNT(DISTINCT account_id) AS accounts_with_leads
FROM leads;
