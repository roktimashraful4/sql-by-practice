-- SBP-B02-C04-E031-X
-- SQL Problem Solving Workbook (Book 02) · Chapter 04
-- E031 · Hard · Live time by industry
-- verification query (not printed; produces a number quoted in the text)

SELECT SUM(duration_min) AS total
FROM activities
WHERE kind IN ('call', 'meeting');
