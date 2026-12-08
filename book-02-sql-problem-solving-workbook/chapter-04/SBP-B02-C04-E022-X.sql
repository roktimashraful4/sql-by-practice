-- SBP-B02-C04-E022-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E022 · Medium · Individuals in the account column
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS individuals FROM leads WHERE account_id IS NULL;
