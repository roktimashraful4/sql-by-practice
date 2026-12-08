-- SBP-B02-C05-E005-S
-- SQL Problem Solving Workbook (Book 02) · Chapter 05
-- E005 · Easy · Exact duplicates in the webinar list
-- solution

SELECT email, COUNT(*) AS rows
FROM webinar_attendees
GROUP BY email
HAVING COUNT(*) > 1
ORDER BY email;
