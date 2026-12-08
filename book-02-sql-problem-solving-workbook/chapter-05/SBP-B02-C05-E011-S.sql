-- SBP-B02-C05-E011-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E011 · Medium · Real attendance per webinar
-- solution

SELECT webinar,
       COUNT(*)                     AS rows,
       COUNT(DISTINCT LOWER(email)) AS people
FROM webinar_attendees
GROUP BY webinar
ORDER BY webinar;
