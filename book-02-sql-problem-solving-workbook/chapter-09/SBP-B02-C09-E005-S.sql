-- SBP-B02-C09-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 09
-- E005 · Medium · The shape of a week
-- solution

SELECT EXTRACT(ISODOW FROM happened_at)::int AS day_no,
       MIN(to_char(happened_at, 'Dy')) AS day_name,
       COUNT(*) AS activities
FROM activities
GROUP BY EXTRACT(ISODOW FROM happened_at)
ORDER BY day_no;
