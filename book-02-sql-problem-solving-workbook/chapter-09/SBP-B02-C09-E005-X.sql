-- SBP-B02-C09-E005-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E005 · Medium · The shape of a week
-- verification query (not printed; produces a number quoted in the text)

SELECT COUNT(*) AS weekend
FROM activities
WHERE EXTRACT(ISODOW FROM happened_at) >= 6;
