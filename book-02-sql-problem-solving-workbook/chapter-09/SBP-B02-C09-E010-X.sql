-- SBP-B02-C09-E010-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E010 · Medium · Hour by hour
-- verification query (not printed; produces a number quoted in the text)

SELECT EXTRACT(HOUR FROM happened_at)::int AS hour
FROM activities
WHERE kind = 'email'
GROUP BY 1
ORDER BY COUNT(*) DESC, 1
LIMIT 1;
