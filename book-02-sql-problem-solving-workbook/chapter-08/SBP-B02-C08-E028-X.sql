-- SBP-B02-C08-E028-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 08
-- E028 · Expert · Rank the duplicates instead of hiding them
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(DISTINCT LOWER(TRIM(email))) AS survivors FROM import_leads
WHERE NULLIF(TRIM(email), '') IS NOT NULL;
