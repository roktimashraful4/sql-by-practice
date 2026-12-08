-- SBP-B02-C05-E007-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E007 · Easy · Gaps in the lead table
-- solution

SELECT COUNT(*) - COUNT(owner_id)   AS no_owner,
       COUNT(*) - COUNT(account_id) AS no_account,
       COUNT(*) - COUNT(score)      AS no_score,
       COUNT(*) - COUNT(est_value)  AS no_value
FROM leads;
